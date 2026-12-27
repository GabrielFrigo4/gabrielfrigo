#!/usr/bin/env python3
"""Deploy estatico portavel via tarfile e SSH nativo (Windows, Linux e FreeBSD).

Empacota o diretorio de build em formato tar.gz usando apenas a stdlib do
Python 3.11+ e realiza publicacao atomica no servidor Alpine Linux + Caddy
com staging temporario e rollback automatico em caso de falha na troca.
"""

from __future__ import annotations

import argparse
import os
import shlex
import shutil
import sys
import tarfile
import tempfile
from pathlib import Path
import subprocess

DEFAULT_SERVER_USER = "alpine"
DEFAULT_BUILD_DIR = "build"
KEY_FILENAME = "ssh-key-personal-server.key"


def find_ssh_key(explicit_key: str | None) -> Path | None:
    """Resolve o caminho da chave SSH a partir do argumento, ambiente ou Vault."""
    candidates: list[Path] = []
    if explicit_key:
        candidates.append(Path(explicit_key).expanduser())

    env_key = os.environ.get("PERSONAL_SERVER_KEY", "").strip()
    if env_key:
        candidates.append(Path(env_key).expanduser())

    vault_dir = os.environ.get("VAULT_DIR", "").strip()
    if vault_dir:
        candidates.append(Path(vault_dir).expanduser() / "keys" / KEY_FILENAME)

    home = Path.home()
    candidates.append(home / ".local" / "share" / "vault" / "keys" / KEY_FILENAME)
    candidates.append(home / ".vault" / "keys" / KEY_FILENAME)

    for candidate in candidates:
        if candidate.is_file():
            return candidate
    return None


def tighten_key_permissions(key_path: Path) -> None:
    """Aplica permissao 0600 na chave privada em sistemas POSIX."""
    if os.name == "nt":
        return
    try:
        os.chmod(key_path, 0o600)
    except OSError:
        pass


def count_build_stats(build_dir: Path) -> tuple[int, int]:
    """Retorna (quantidade_arquivos, total_bytes) dentro do diretorio de build."""
    file_count = 0
    total_bytes = 0
    for entry in build_dir.rglob("*"):
        if entry.is_file():
            file_count += 1
            total_bytes += entry.stat().st_size
    return file_count, total_bytes


def build_remote_script(base_dir: str, pid: int) -> str:
    """Gera o script shell POSIX para extracao em staging, troca atomica e rollback."""
    q_base = shlex.quote(base_dir)
    q_target = shlex.quote(f"{base_dir}/build")
    q_staging = shlex.quote(f"{base_dir}/.build-staging-{pid}")
    q_prev = shlex.quote(f"{base_dir}/.build-prev-{pid}")

    return (
        "set -eu\n"
        f"cleanup_staging() {{ rm -rf {q_staging}; }}\n"
        "trap cleanup_staging EXIT\n"
        f"mkdir -p {q_base} {q_staging}\n"
        f"tar -C {q_staging} -xzf -\n"
        f"rm -rf {q_prev}\n"
        f"if [ -d {q_target} ]; then mv {q_target} {q_prev}; fi\n"
        f"if ! mv {q_staging} {q_target}; then\n"
        f"  if [ -d {q_prev} ]; then mv {q_prev} {q_target}; fi\n"
        "  exit 1\n"
        "fi\n"
        "trap - EXIT\n"
        f"rm -rf {q_prev}\n"
    )


def create_tar_gz(build_dir: Path, output_file: object) -> None:
    """Empacota o conteudo de build_dir como tar.gz na raiz do arquivo."""
    with tarfile.open(fileobj=output_file, mode="w:gz", format=tarfile.PAX_FORMAT) as tar:
        for child in sorted(build_dir.iterdir(), key=lambda p: p.name):
            tar.add(child, arcname=child.name)


def build_ssh_command(user_host: str, key_path: Path | None, remote_script: str) -> list[str]:
    """Monta a invocacao do cliente ssh nativo do sistema operacional."""
    ssh_bin = shutil.which("ssh") or "ssh"
    cmd = [ssh_bin]
    if key_path is not None:
        cmd.extend(["-i", str(key_path)])
    cmd.extend([user_host, remote_script])
    return cmd


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    """Configura e analisa os argumentos de linha de comando."""
    parser = argparse.ArgumentParser(
        description="Deploy atomico e portavel do Portfolio SvelteKit (Alpine Linux + Caddy)."
    )
    parser.add_argument(
        "build_dir",
        nargs="?",
        default=DEFAULT_BUILD_DIR,
        help=f"Diretorio de artefatos estaticos a enviar (padrao: {DEFAULT_BUILD_DIR}).",
    )
    parser.add_argument(
        "--host",
        default=os.environ.get("PERSONAL_SERVER_IP", "").strip(),
        help="Endereco IP ou hostname do servidor (padrao: $PERSONAL_SERVER_IP).",
    )
    parser.add_argument(
        "--user",
        default=os.environ.get("PERSONAL_SERVER_USER", DEFAULT_SERVER_USER).strip()
        or DEFAULT_SERVER_USER,
        help=f"Usuario SSH remoto (padrao: $PERSONAL_SERVER_USER ou {DEFAULT_SERVER_USER}).",
    )
    parser.add_argument(
        "--key",
        default=None,
        help="Caminho explicito para a chave privada SSH.",
    )
    parser.add_argument(
        "--remote-base",
        default=None,
        help="Diretorio base remoto (padrao: /home/<user>/gabrielfrigo).",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Valida parametros e exibe o plano de deploy sem conectar ao servidor.",
    )
    return parser.parse_args(argv)


def main(argv: list[str] | None = None) -> int:
    """Executa o fluxo de validacao, empacotamento e publicacao atomica."""
    args = parse_args(argv)
    build_dir = Path(args.build_dir)
    server_user = args.user
    server_ip = args.host
    remote_base = args.remote_base or f"/home/{server_user}/gabrielfrigo"
    key_path = find_ssh_key(args.key)

    if not server_ip and not args.dry_run:
        print("ERRO: PERSONAL_SERVER_IP nao configurado no ambiente.", file=sys.stderr)
        return 1

    if not build_dir.is_dir():
        if args.dry_run:
            print(
                f"AVISO: Diretorio '{build_dir}' ainda nao existe. Execute 'make build' antes.",
                file=sys.stderr,
            )
            file_count, total_bytes = 0, 0
        else:
            print(
                f"ERRO: Diretorio '{build_dir}' nao encontrado. Execute 'make build' antes.",
                file=sys.stderr,
            )
            return 1
    else:
        file_count, total_bytes = count_build_stats(build_dir)

    host_display = server_ip or "<PERSONAL_SERVER_IP>"
    user_host = f"{server_user}@{host_display}"
    remote_script = build_remote_script(remote_base, os.getpid())

    if args.dry_run:
        key_display = str(key_path) if key_path else "(agente SSH / padrao do sistema)"
        ssh_bin = shutil.which("ssh") or "ssh (nao encontrado no PATH)"
        print(f"[DRY-RUN] Origem: {build_dir} ({file_count} arquivos, {total_bytes} bytes)")
        print(f"[DRY-RUN] Destino: {user_host}:{remote_base}/build")
        print(f"[DRY-RUN] Chave SSH: {key_display}")
        print(f"[DRY-RUN] Cliente SSH: {ssh_bin}")
        print("[DRY-RUN] Estrategia: tarfile (PAX/gzip) -> staging atomico -> rollback em falha")
        return 0

    if shutil.which("ssh") is None:
        print("ERRO: Cliente 'ssh' nativo nao encontrado no PATH.", file=sys.stderr)
        return 1

    if key_path is not None:
        tighten_key_permissions(key_path)

    print(
        f"Enviando {build_dir} ({file_count} arquivos, {total_bytes} bytes) "
        f"de forma atomica para {user_host}:{remote_base}/build..."
    )

    ssh_cmd = build_ssh_command(user_host, key_path, remote_script)
    with tempfile.SpooledTemporaryFile(max_size=16 * 1024 * 1024) as archive:
        create_tar_gz(build_dir, archive)
        archive.seek(0)
        result = subprocess.run(ssh_cmd, stdin=archive, check=False)

    if result.returncode != 0:
        print(f"ERRO: Deploy falhou com codigo de saida {result.returncode}.", file=sys.stderr)
        return result.returncode

    print("Deploy atomico concluido com sucesso!")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

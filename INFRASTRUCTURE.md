# 🌐 Infraestrutura, Roteamento & Arquitetura Static-First

> Documentação técnica da arquitetura **Static-First**: os **9 sites estáticos** do ecossistema (incluindo o Portfólio em [home.gabrielfrigo.dev.br](https://home.gabrielfrigo.dev.br)) rodam no **GitHub Pages**, enquanto as duas VPSs **Alpine Linux + OpenRC + Caddy** ficam reservadas exclusivamente para aplicações com runtime/backend.

## 🏛️ 1. Visão Geral da Topologia

- **GitHub Pages (9 sites estáticos via Actions + `CNAME` → `gabrielfrigo4.github.io`):** `home.`, `hub.`, `fnd.`, `lab.`, `edu.`, `vnt.`, `flow.`, `env.` e `ctf.gabrielfrigo.dev.br`.
- **VPS 1 (`Personal`, Alpine Linux + OpenRC + Caddy):** dedicada exclusivamente a backends pessoais (`Personal/Systems/Posix Socket` em C23 em `game.gabrielfrigo.dev.br` → `127.0.0.1:35441`).
- **VPS 2 (`Venture`, Alpine Linux + OpenRC + Caddy):** dedicada a `Venture/OptiLaser` (Go + PocketBase) e futuro `Orbs` (Rust).
- **Apex (`gabrielfrigo.dev.br`) e `www.gabrielfrigo.dev.br`:** permanecem **pausados / em aberto** até decisão explícita (sem vínculo no GitHub Pages nem redirecionamento automático).

## 🧭 2. Mapeamento Atual (Portfolio & Backend Pessoal)

| Domínio                        | Papel Arquitetural                     | Hospedagem Primária                           | Protocolos                       |
| :----------------------------- | :------------------------------------- | :-------------------------------------------- | :------------------------------- |
| **`home.gabrielfrigo.dev.br`** | Portfólio oficial e WebGPU Chat        | GitHub Pages (`.github/workflows/pages.yml`)  | HTTP/2, TLS automático, CDN      |
| **`game.gabrielfrigo.dev.br`** | Laboratório de Sistemas (posix-socket) | VPS 1 Caddy → `127.0.0.1:35441` (Binário C23) | HTTP/2, HTTP/3, Berkeley Sockets |

## 📜 3. Caddyfile de Referência (VPS 1 / Backends)

Localizado em `/etc/caddy/Caddyfile` na VPS 1 (Alpine Linux + OpenRC, `Environment/Setup/linux/server/alpine.sh`):

```caddy
game.gabrielfrigo.dev.br {
	reverse_proxy 127.0.0.1:35441
}
```

> Os arquivos `Environment/site/Caddyfile.snippet` e `Training/PolyCTF/site/Caddyfile.snippet` seguem preservados nos respectivos repositórios apenas como referência opcional de self-hosting com RFC 9110.

## 🛠️ 4. Comandos Operacionais & Manutenção (Alpine / OpenRC)

Conectado ao servidor via SSH (`ssh -i "${PERSONAL_SERVER_KEY}" "${PERSONAL_SERVER_USER}@${PERSONAL_SERVER_IP}"`):

```sh
caddy validate --config /etc/caddy/Caddyfile
doas rc-service caddy reload
doas rc-service caddy status
tail -n 50 /var/log/caddy/access.log
```

> Nota: após qualquer `apk upgrade caddy`, reaplique `doas setcap cap_net_bind_service=+ep "$(command -v caddy)"` antes de reiniciar o serviço.

## 🚀 5. Publicação (`pages.yml` & `make deploy` opcional)

- **Primário (GitHub Pages):** `.github/workflows/pages.yml` executa `npm ci && npm run build`, grava `build/.nojekyll` e `build/CNAME` (`home.gabrielfrigo.dev.br`) e publica `build/` via `actions/deploy-pages@v4`.
- **Opcional (self-hosting VPS):** [`.scripts/deploy.py`](.scripts/deploy.py) (Python 3.11+ stdlib puro) continua disponível via `make deploy` para staging atômico e rollback em Alpine Linux + Caddy.

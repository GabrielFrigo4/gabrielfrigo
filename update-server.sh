#!/usr/bin/env sh
set -eu

DIR_TO_COPY="${1:-build}"
SERVER_IP="${PERSONAL_SERVER_IP:-}"
SERVER_USER="${PERSONAL_SERVER_USER:-alpine}"
SERVER_KEY="${PERSONAL_SERVER_KEY:-}"

if [ -z "${SERVER_IP}" ]; then
	echo "ERRO: PERSONAL_SERVER_IP não configurado no ambiente." >&2
	exit 1
fi

if [ ! -d "${DIR_TO_COPY}" ]; then
	echo "ERRO: Diretório '${DIR_TO_COPY}' não encontrado. Execute 'make build' antes." >&2
	exit 1
fi

if [ -z "${SERVER_KEY}" ] || [ ! -f "${SERVER_KEY}" ]; then
	for _cand in \
		"${VAULT_DIR:-}/keys/ssh-key-personal-server.key" \
		"${HOME}/.local/share/vault/keys/ssh-key-personal-server.key" \
		"${HOME}/.vault/keys/ssh-key-personal-server.key"; do
		if [ -f "${_cand}" ]; then
			SERVER_KEY="${_cand}"
			break
		fi
	done
fi

USER_HOST="${SERVER_USER}@${SERVER_IP}"
BASE_DIR="/home/${SERVER_USER}/gabrielfrigo"
TARGET_PATH="${BASE_DIR}/build"
STAGING_PATH="${BASE_DIR}/.build-staging-$$"
PREV_PATH="${BASE_DIR}/.build-prev-$$"

_ssh() {
	if [ -n "${SERVER_KEY}" ] && [ -f "${SERVER_KEY}" ]; then
		chmod 0600 "${SERVER_KEY}" 2>"/dev/null" || true
		ssh -i "${SERVER_KEY}" "${USER_HOST}" "$@"
	else
		ssh "${USER_HOST}" "$@"
	fi
}

echo "Enviando ${DIR_TO_COPY} de forma atômica para ${USER_HOST}:${TARGET_PATH}..."

tar -C "${DIR_TO_COPY}" -czf - . | _ssh "set -eu
mkdir -p '${BASE_DIR}' '${STAGING_PATH}'
tar -C '${STAGING_PATH}' -xzf -
rm -rf '${PREV_PATH}'
if [ -d '${TARGET_PATH}' ]; then
	mv '${TARGET_PATH}' '${PREV_PATH}'
fi
mv '${STAGING_PATH}' '${TARGET_PATH}'
rm -rf '${PREV_PATH}'"

echo "Deploy atômico concluído com sucesso!"

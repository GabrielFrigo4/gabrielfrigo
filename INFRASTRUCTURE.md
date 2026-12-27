# 🌐 Infraestrutura, Roteamento & Edge Gateway (Caddy)

> Documentação técnica da infraestrutura de hospedagem em **Alpine Linux + OpenRC**, terminação TLS, políticas de cache HTTP e proxy reverso do website oficial e laboratórios de Gabriel Frigo ([gabrielfrigo.dev.br](https://gabrielfrigo.dev.br)).

## 🏛️ 1. Visão Geral da Topologia Soberana

O ecossistema opera em uma instância **Alpine Linux** (OpenRC) gerenciada via `Environment/Setup/linux/server/alpine.sh`, utilizando o **Caddy** como servidor web de borda (com `cap_net_bind_service=+ep`), gerenciador automático de certificados TLS e reverse proxy para backends perto do metal.

## 🧭 2. Mapeamento de Domínios & Serviços

| Domínio                          | Papel Arquitetural                  | Destino / Backend                                      | Protocolos                       |
| :------------------------------- | :---------------------------------- | :----------------------------------------------------- | :------------------------------- |
| **`gabrielfrigo.dev.br`**        | Portfólio oficial e WebGPU Chat     | Arquivos estáticos (`/home/alpine/gabrielfrigo/build`) | HTTP/2, HTTP/3 (QUIC), TLS 1.3   |
| **`www.gabrielfrigo.dev.br`**    | Alias canônico para a raiz          | Arquivos estáticos (`/home/alpine/gabrielfrigo/build`) | HTTP/2, HTTP/3 (QUIC), TLS 1.3   |
| **`resume.gabrielfrigo.dev.br`** | Acesso direto ao acervo curricular  | Arquivos estáticos (`/home/alpine/gabrielfrigo/build`) | HTTP/2, HTTP/3 (QUIC), TLS 1.3   |
| **`game.gabrielfrigo.dev.br`**   | Laboratório de Sistemas (unix-sock) | Reverse proxy para `127.0.0.1:35441` (Binário C23)     | HTTP/2, HTTP/3, Berkeley Sockets |

## 📜 3. O Caddyfile Canônico de Produção

Localizado em `/etc/caddy/Caddyfile` no servidor:

```caddy
gabrielfrigo.dev.br, www.gabrielfrigo.dev.br, resume.gabrielfrigo.dev.br {
	root * /home/alpine/gabrielfrigo/build
	encode zstd gzip

	@html {
		path *.html / /chat/
	}
	header @html Cache-Control "no-cache, no-store, must-revalidate"

	@immutable {
		path /_app/immutable/*
	}
	header @immutable Cache-Control "public, max-age=31536000, immutable"

	header {
		X-Content-Type-Options "nosniff"
		X-Frame-Options "SAMEORIGIN"
		Referrer-Policy "strict-origin-when-cross-origin"
		-Server
	}

	file_server
	try_files {path} {path}/ /404.html
}

game.gabrielfrigo.dev.br {
	reverse_proxy 127.0.0.1:35441
}
```

## 🛠️ 4. Comandos Operacionais & Manutenção (Alpine / OpenRC)

Conectado ao servidor via SSH (`ssh -i "${PERSONAL_SERVER_KEY}" "${PERSONAL_SERVER_USER}@${PERSONAL_SERVER_IP}"`):

```sh
caddy validate --config /etc/caddy/Caddyfile
doas rc-service caddy reload
doas rc-service caddy status
tail -n 50 /var/log/caddy/access.log
```

> Nota: após qualquer `apk upgrade caddy`, reaplique `doas setcap cap_net_bind_service=+ep "$(command -v caddy)"` antes de reiniciar o serviço.

## 🚀 5. Fluxo de Publicação Atômica (`make deploy`)

O script [`.scripts/deploy.py`](.scripts/deploy.py) (Python 3.11+ stdlib puro, compatível com Windows, Linux e FreeBSD sem MSYS2) empacota `build/` via `tarfile` (PAX/gzip), envia pelo cliente `ssh` nativo, extrai em um diretório temporário `.build-staging-<pid>` no servidor **Alpine Linux + Caddy** e realiza troca atômica via `mv` com rollback automático em caso de falha.

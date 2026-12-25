.POSIX:
.SILENT:

MAKEFLAGS += --no-print-directory -s

# ----------------------------------------------------------------
# Makefile: Static Portfolio (SvelteKit)
# ----------------------------------------------------------------

NPM        ?= npm
NODE       ?= node
GIT        ?= git
TARGET_DIR ?= build

.PHONY: actions actions-audit actions-logs actions-logs-all actions-rerun actions-cancel ci all help dev build preview format prettier lint check hooks test ci clean deploy

all: help

ACTIONS_REPOS = .
UI            = sh .scripts/ui.sh

### ================================
### HELP & DOCUMENTATION
### ================================
help:
	. ./.scripts/ui.sh; \
	printf "\n  Gabriel Frigo — Static Portfolio (SvelteKit)\n"; \
	_ui_help_sec "Desenvolvimento & Build:"; \
	_ui_help_cmd "dev"            "Inicia servidor de desenvolvimento local (Vite)"; \
	_ui_help_cmd "build"          "Compila o site estático via @sveltejs/adapter-static"; \
	_ui_help_cmd "preview"        "Pré-visualiza os arquivos estáticos de build/"; \
	_ui_help_cmd "deploy"         "Executa build e envia os artefatos para o servidor"; \
	_ui_help_sec "Qualidade & Governança:"; \
	_ui_help_cmd "format"         "Formata arquivos com Prettier"; \
	_ui_help_cmd "prettier"       "Formata arquivos com Prettier"; \
	_ui_help_cmd "lint"           "Valida formatação com Prettier"; \
	_ui_help_cmd "check"          "Executa validações estáticas e linter"; \
	_ui_help_cmd "hooks"          "Configura e ativa os quality gates locais (.githooks)"; \
	_ui_help_cmd "test"           "Executa o ciclo completo de validação e compilação"; \
	_ui_help_cmd "ci"             "Target de integração contínua (Quality Gate)"; \
	_ui_help_sec "Manutenção:"; \
	_ui_help_cmd "clean"          "Remove diretórios de build e cache (.svelte-kit)"; \
	_ui_help_sec "CI/CD & GitHub Actions:"; \
	_ui_help_cmd "actions"          "Resumo enxuto dos últimos runs de CI/CD (via gh)"; \
	_ui_help_cmd "actions-audit"    "Auditoria estruturada de CI/CD (jobs, falhas e sinais)"; \
	_ui_help_cmd "actions-logs"     "Exibe logs de falha dos últimos runs (via gh)"; \
	_ui_help_cmd "actions-logs-all" "Exibe log completo de todos os últimos runs (via gh)"; \
	_ui_help_cmd "actions-rerun"    "Re-executa apenas jobs falhos/cancelados"; \
	_ui_help_cmd "actions-cancel"   "Cancela todos os runs ativos/travados"; \
	printf '\n'

### ================================
### DEVELOPMENT & BUILD
### ================================
dev:
	$(UI) step "Iniciando servidor de desenvolvimento SvelteKit..."
	$(NPM) run dev

build:
	$(UI) step "Compilando site estático com SvelteKit..."
	$(NPM) run build
	$(UI) ok "Build estático gerado com sucesso em build/"
preview: build
	printf "👀 Iniciando pré-visualização de build/...\n"
	$(NPM) run preview

deploy: build
	if [ -f "./update-server.sh" ]; then \
		./update-server.sh $(TARGET_DIR); \
	fi

### ================================
### CODE QUALITY & FORMATTING
### ================================
format:
	$(UI) step "Formatando arquivos com Prettier..."
	$(NPM) run format

prettier: format

lint check:
	$(UI) step "Verificando formatação com Prettier..."
	$(NPM) run lint

### ================================
### GIT HOOKS & PERMISSIONS
### ================================
hooks:
	printf "⚓ Configurando Git Hooks em .githooks/...\n"
	chmod 0755 .githooks/* 2> "/dev/null" || true
	$(GIT) config core.hooksPath .githooks
	$(UI) ok "Quality gates locais ativados!"
audit:
	$(UI) step "Executando auditoria estática (shell, JS e ativos SEO)..."
	sh -n update-server.sh
	$(NODE) --check src/lib/chat/markdown.js src/lib/chat/webllm.js src/lib/data/phrases.js src/lib/data/projects.js src/lib/data/hubs.js src/lib/data/stack.js src/lib/data/aphorisms.js src/lib/data/discoveries.js
	test -f static/assets/og-image.png
	test -f static/robots.txt
	test -f static/sitemap.xml
	$(UI) ok "Auditoria estática aprovada!"

test ci: lint audit build
	$(UI) ok "Pipeline de validação concluído com sucesso!"
### ================================
### CLEANUP
### ================================
clean:
	$(UI) step "Limpando artefatos de compilação, caches e .venv..."
	rm -rf build .svelte-kit .venv
	find . -type d -name "__pycache__" -exec rm -rf {} + 2> "/dev/null" || true
	$(UI) ok "Workspace limpo!"


### ================================
### GITHUB ACTIONS CLI
### ================================
actions:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py summary $(ACTIONS_REPOS)

actions-audit:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py audit $(ACTIONS_REPOS)

actions-logs:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py logs-failed $(ACTIONS_REPOS)

actions-logs-all:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py logs-all $(ACTIONS_REPOS)

actions-rerun:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py rerun $(ACTIONS_REPOS)

actions-cancel:
	PYTHONDONTWRITEBYTECODE=1 python3 .scripts/actions.py cancel $(ACTIONS_REPOS)

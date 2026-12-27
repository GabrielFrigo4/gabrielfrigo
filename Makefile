.POSIX:
.SILENT:

MAKEFLAGS += --no-print-directory -s

# ----------------------------------------------------------------
# Makefile: Static Portfolio (SvelteKit)
# ----------------------------------------------------------------

_PY_           = python3
_PY_Windows_NT = python
PYTHON        ?= $(_PY_$(OS))

NPM        ?= npm
NODE       ?= node
GIT        ?= git
TARGET_DIR ?= build

PY            = $(PYTHON) -B -X utf8
UI            = $(PY) .scripts/_ui.py
TASKS         = $(PY) .scripts/tasks
ACTIONS_REPOS = .

.PHONY: all help dev build preview format prettier lint check hooks audit test ci clean deploy actions actions-audit actions-logs actions-logs-all actions-rerun actions-cancel

all: help

### ================================
### HELP & DOCUMENTATION
### ================================
help:
	$(UI) help-header "Gabriel Frigo - Static Portfolio (SvelteKit)"
	$(UI) help-sec "Desenvolvimento & Build:"
	$(UI) help-cmd "dev"              "Inicia servidor de desenvolvimento local (Vite)"
	$(UI) help-cmd "build"            "Compila o site estático via @sveltejs/adapter-static"
	$(UI) help-cmd "preview"          "Pré-visualiza os arquivos estáticos de build/"
	$(UI) help-cmd "deploy"           "Executa build e envia os artefatos para o servidor"
	$(UI) help-sec "Qualidade & Governança:"
	$(UI) help-cmd "format"           "Formata arquivos com Prettier"
	$(UI) help-cmd "prettier"         "Formata arquivos com Prettier"
	$(UI) help-cmd "lint"             "Valida formatação com Prettier"
	$(UI) help-cmd "check"            "Executa validações estáticas e linter"
	$(UI) help-cmd "audit"            "Executa auditoria estática (Python, JS e ativos SEO)"
	$(UI) help-cmd "hooks"            "Configura e ativa os quality gates locais (.githooks)"
	$(UI) help-cmd "test"             "Executa o ciclo completo de validação e compilação"
	$(UI) help-cmd "ci"               "Target de integração contínua (Quality Gate)"
	$(UI) help-sec "Manutenção:"
	$(UI) help-cmd "clean"            "Remove diretórios de build e cache (.svelte-kit)"
	$(UI) help-sec "CI/CD & GitHub Actions:"
	$(UI) help-cmd "actions"          "Resumo enxuto dos últimos runs de CI/CD (via gh)"
	$(UI) help-cmd "actions-audit"    "Auditoria estruturada de CI/CD (jobs, falhas e sinais)"
	$(UI) help-cmd "actions-logs"     "Exibe logs de falha dos últimos runs (via gh)"
	$(UI) help-cmd "actions-logs-all" "Exibe log completo de todos os últimos runs (via gh)"
	$(UI) help-cmd "actions-rerun"    "Re-executa apenas jobs falhos/cancelados"
	$(UI) help-cmd "actions-cancel"   "Cancela todos os runs ativos/travados"
	$(UI) blank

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
	$(UI) info "Iniciando pré-visualização de build/..."
	$(NPM) run preview

deploy: build
	$(PY) .scripts/deploy.py $(TARGET_DIR)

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
	$(UI) step "Configurando Git Hooks em .githooks/..."
	$(TASKS) hooks
	$(UI) ok "Quality gates locais ativados!"

audit:
	$(UI) step "Executando auditoria estática (Python, JS e ativos SEO)..."
	$(PY) -m py_compile .scripts/deploy.py
	$(NODE) --check src/lib/chat/markdown.js src/lib/chat/webllm.js src/lib/data/phrases.js src/lib/data/projects.js src/lib/data/hubs.js src/lib/data/stack.js src/lib/data/aphorisms.js src/lib/data/discoveries.js
	$(PY) -c "import pathlib, sys; req = ('static/assets/og-image.png', 'static/robots.txt', 'static/sitemap.xml'); miss = [p for p in req if not pathlib.Path(p).is_file()]; sys.exit('Ativos ausentes: ' + ', '.join(miss) if miss else 0)"
	$(UI) ok "Auditoria estática aprovada!"

test ci: lint audit build
	$(UI) ok "Pipeline de validação concluído com sucesso!"

### ================================
### CLEANUP
### ================================
clean:
	$(UI) step "Limpando artefatos de compilação, caches e .venv..."
	$(PY) -c "import shutil; [shutil.rmtree(p, ignore_errors=True) for p in ('build', '.svelte-kit', '.venv')]"
	$(TASKS) clean
	$(UI) ok "Workspace limpo!"

### ================================
### GITHUB ACTIONS CLI
### ================================
actions:
	$(PY) .scripts/actions.py summary $(ACTIONS_REPOS)

actions-audit:
	$(PY) .scripts/actions.py audit $(ACTIONS_REPOS)

actions-logs:
	$(PY) .scripts/actions.py logs-failed $(ACTIONS_REPOS)

actions-logs-all:
	$(PY) .scripts/actions.py logs-all $(ACTIONS_REPOS)

actions-rerun:
	$(PY) .scripts/actions.py rerun $(ACTIONS_REPOS)

actions-cancel:
	$(PY) .scripts/actions.py cancel $(ACTIONS_REPOS)

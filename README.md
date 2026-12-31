<div align="center">

# 🌐 Gabriel Frigo — Website & Portfólio Pessoal

[![Svelte](https://img.shields.io/badge/Svelte-5-FF3E00?style=for-the-badge&logo=svelte&logoColor=white)](https://svelte.dev/)
[![SvelteKit](https://img.shields.io/badge/SvelteKit-Static-FF3E00?style=for-the-badge&logo=svelte&logoColor=white)](https://kit.svelte.dev/)
[![Vite](https://img.shields.io/badge/Vite-5.x-646CFF?style=for-the-badge&logo=vite&logoColor=white)](https://vitejs.dev/)
[![Prettier](https://img.shields.io/badge/Prettier-Checked-F7B93E?style=for-the-badge&logo=prettier&logoColor=black)](https://prettier.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

<p align="center">
  <strong>Website oficial e portfólio de engenharia de sistemas, fundamentos de UNIX, computação gráfica e otimização combinatória de Gabriel Frigo.</strong>
</p>

[**🌐 Acessar Website (home.gabrielfrigo.dev.br)**](https://home.gabrielfrigo.dev.br) •
[**📚 AGENTS.md**](AGENTS.md) •
[**📜 PRINCIPLES.md**](PRINCIPLES.md) •
[**📋 TODO.md**](TODO.md) •
[**🌐 INFRASTRUCTURE.md**](INFRASTRUCTURE.md)

</div>

---

## 🏛️ Visão Geral & Filosofia

Este repositório contém o código-fonte do website oficial de **Gabriel Frigo**. Projetado do zero sob a **Filosofia Anti-Inchaço (Zero Runtime Bloat)**, o site utiliza **SvelteKit** com o adaptador estático (`@sveltejs/adapter-static`), transformando os componentes em HTML, CSS e JavaScript puros em tempo de compilação.

### Pilares Fundamentais:

1. **Fundamentos de UNIX:** Primitivas elementares de File Descriptors (FD) e Identifiers (ID), Open Sound System (OSS) via `/dev/dsp`, Privilege Separation (`pledge`/`unveil`, Capsicum).
2. **Perto do Metal:** Mínimo denominador comum com `POSIX.1` e `SDL3` (SDL_GPU, SDL_Audio, WebGPU), sem camadas intermediárias inchadas.
3. **Compilador Determinístico:** Garantias matemáticas formais em C23, C++23, Rust, Zig, Go e Svelte superam qualquer dependência dinâmica em tempo de execução.
4. **O Método Socrático com IA:** Tutoria ativa via suíte Antigravity (CLI, IDE, 2.0 e SDK) orientada por questionamento contínuo (100% de certeza).

---

## 📐 Arquitetura

```mermaid
flowchart TD
    subgraph SRC ["Código-Fonte (src/)"]
        A["app.html (Layout Base & Fonts)"]
        B["routes/+layout.svelte (Design System & Theme)"]
        C["routes/+page.svelte (Tríade, Sexteto, Stack & Projetos)"]
    end

    subgraph ENGINE ["Pipeline de Compilação"]
        D["Vite Compiler"]
        E["@sveltejs/adapter-static"]
    end

    subgraph OUT ["Artefatos de Produção (build/)"]
        F["index.html (100% Pre-rendered)"]
        G["404.html (Fallback Estático)"]
        H["_app/ (CSS & JS Mínimos)"]
    end

    SRC --> D
    D --> E
    E --> OUT
```

---

## 🚀 Como Executar Localmente

### Pré-requisitos

- Node.js (v20+ recomendado)
- npm (v10+)
- `make` (POSIX compatível)

### Comandos Rápidos

```sh
npm install
make hooks
make dev
make build
make preview
make deploy
```

A publicação oficial em arquitetura **Static-First** (`https://home.gabrielfrigo.dev.br`) é executada automaticamente via **GitHub Pages** (`.github/workflows/pages.yml` a partir do build estático em `build/`). O script opcional `make deploy` (`.scripts/deploy.py`, Python 3.11+ stdlib puro) permanece disponível para self-hosting em **Alpine Linux + Caddy**; veja detalhes em [`INFRASTRUCTURE.md`](INFRASTRUCTURE.md).

---

## 🧭 O Ecossistema Federado

| Repositório       | Subdomínio / Hub           | Papel                                                         | Link                                                                        |
| :---------------- | :------------------------- | :------------------------------------------------------------ | :-------------------------------------------------------------------------- |
| **`portfolio`**   | `home.gabrielfrigo.dev.br` | Portfólio oficial SvelteKit (GitHub Pages)                    | [GabrielFrigo4/gabrielfrigo](https://github.com/GabrielFrigo4/gabrielfrigo) |
| **`environment`** | `env.gabrielfrigo.dev.br`  | Orquestrador de estações de trabalho e instaladores estáticos | [GabrielFrigo4/environment](https://github.com/GabrielFrigo4/environment)   |
| **`foundation`**  | `fnd.gabrielfrigo.dev.br`  | Utilitários de sistema C23/POSIX.1 e preservação digital      | [GabrielFrigo4/foundation](https://github.com/GabrielFrigo4/foundation)     |
| **`personal`**    | `hub.gabrielfrigo.dev.br`  | Portal do ecossistema, computação gráfica e SBL (C23)         | [GabrielFrigo4/personal](https://github.com/GabrielFrigo4/personal)         |
| **`research`**    | `lab.gabrielfrigo.dev.br`  | Pesquisa acadêmica PIBIC/UFABC (`flow.` para Network Flow)    | [GabrielFrigo4/research](https://github.com/GabrielFrigo4/research)         |
| **`training`**    | `edu.gabrielfrigo.dev.br`  | Maratonas de programação (ICPC) e PolyCTF (`ctf.`)            | [GabrielFrigo4/training](https://github.com/GabrielFrigo4/training)         |
| **`venture`**     | `vnt.gabrielfrigo.dev.br`  | Produtos digitais, OptiLaser e Orbs                           | [GabrielFrigo4/venture](https://github.com/GabrielFrigo4/venture)           |

---

## 📜 Licença

Distribuído sob a licença **MIT**. Veja [`LICENSE`](LICENSE) para mais detalhes.

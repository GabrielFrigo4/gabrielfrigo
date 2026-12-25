export const stackCategories = [
	{
		title: "Sistemas Operacionais & Kernel",
		items: [
			{
				name: "FreeBSD & CheriBSD",
				desc: "Jails, ZFS datasets nativos, pf firewall, flua (Lua no base system), áudio OSS e pesquisa CHERI",
			},
			{
				name: "Alpine Linux & Devuan (OpenRC)",
				desc: "Servidores minimalistas musl/OpenRC em nuvem, containers leves e sistemas Linux sem inchaço",
			},
			{
				name: "OpenBSD & NetBSD",
				desc: "Soberania de segurança (pf, pledge & unveil no OpenBSD) e portabilidade extrema (pkgsrc no NetBSD)",
			},
			{
				name: "illumos",
				desc: "Linhagem clássica Solaris/SunOS, Solaris Zones nativas, Crossbow e DTrace",
			},
			{
				name: "Linux & Windows / MSYS2",
				desc: "KVM/QEMU, QEMU+WHPX, observabilidade eBPF e terminal defensivo POSIX com Clink e Clang",
			},
		],
	},
	{
		title: "Conteinerização & Sandboxing Soberano",
		items: [
			{
				name: "Podman (Linux & FreeBSD)",
				desc: "Daemonless e rootless no Linux, e execução nativa OCI no FreeBSD com runj",
			},
			{
				name: "FreeBSD Jails & Bastille",
				desc: "Isolamento clássico e leve integrado ao ZFS e orquestração BastilleBSD",
			},
			{
				name: "Incus & LXC",
				desc: "Contêineres de sistema completos de alta densidade no Linux sem peso de VMs",
			},
			{
				name: "Solaris Zones (illumos)",
				desc: "Particionamento nativo de sistema e zonas lx-brand com contenção estrita",
			},
			{
				name: "bhyve, QEMU & OCI",
				desc: "Hipervisores bhyve e QEMU (KVM/WHPX) sobre OpenZFS e empacotamento OCI reproduzível",
			},
		],
	},
	{
		title: "Linguagens Perto do Metal & Compiladores",
		items: [
			{
				name: "C23 (ISO/IEC 9899:2024)",
				desc: "Padrão moderno, nullptr, [[nodiscard]], aritmética segura <stdckdint.h>",
			},
			{
				name: "C++23 / C++20",
				desc: "Concepts, ranges, tratamento monádico std::expected, std::print, RAII",
			},
			{
				name: "Rust & Zig",
				desc: "Borrow checker estrito, alocadores explícitos, comp-time e abstrações sem custo oculto",
			},
			{
				name: "Go & FreeBSD flua",
				desc: "Binários estáticos com goroutines em Go e automação nativa de sistema via flua",
			},
			{
				name: "Assembly & Hardware",
				desc: "Instruções x86_64 e AArch64, registradores, ABI e fundamentos de VHDL / FPGA",
			},
		],
	},
	{
		title: "Bancos de Dados & Armazenamento",
		items: [
			{
				name: "SQLite (WAL Mode)",
				desc: "Monólito pragmático: ultra-rápido, zero latência de rede e backup trivial",
			},
			{
				name: "PostgreSQL & MariaDB",
				desc: "Robustez relacional ACID estrita, índices complexos e concorrência MVCC",
			},
			{
				name: "PocketBase & Let's Encrypt",
				desc: "Backend embarcado em Go com SQLite WAL e provisionamento TLS automático",
			},
			{
				name: "OpenZFS",
				desc: "Snapshots atômicos, datasets criptografados e proteção contra corrupção silenciosa",
			},
		],
	},
	{
		title: "Computação Gráfica, GPU & Áudio",
		items: [
			{
				name: "SDL3 (SDL_GPU & SDL_Audio)",
				desc: "Fundação de baixo nível, pipelines modernos de GPU e streams de áudio consistentes",
			},
			{
				name: "NVIDIA CUDA & WebGPU",
				desc: "Computação paralela GPGPU, compute shaders e inferência client-side no navegador",
			},
			{
				name: "OSS vs ALSA & Audio",
				desc: "Filosofia UNIX pura (/dev/dsp sem overhead no OSS) vs ALSA e SDL_Audio",
			},
			{
				name: "Dear ImGui, OpenGL & OpenAL",
				desc: "Interfaces imediatas para instrumentação, GLFW3/GLAD e bases gráficas 3D",
			},
		],
	},
	{
		title: "Frontend Compilado & Edge Web",
		items: [
			{
				name: "Svelte 5 & SvelteKit Estático",
				desc: "Reatividade por runes ($state, $derived) compilada Ahead-of-Time sem Virtual DOM",
			},
			{
				name: "Vite",
				desc: "Pipeline de build ultra-rápido e hermético para desenvolvimento e produção",
			},
			{
				name: "Caddy Web Server (OpenRC)",
				desc: "Edge gateway em Go com HTTP/2, HTTP/3 (QUIC), zstd e TLS automático",
			},
		],
	},
	{
		title: "Editores Soberanos & Shells",
		items: [
			{
				name: "Suíte de Editores",
				desc: "Helix, Neovim, Vim, GNU Emacs 30+ (Elpaca/Tree-sitter) e VS Code",
			},
			{
				name: "Shells UNIX & Windows",
				desc: "FreeBSD sh (POSIX.1), zsh, bash, ksh, PowerShell (pwsh), NuShell e cmd/clink",
			},
		],
	},
	{
		title: "IA Assistiva, Método Socrático & Governança",
		items: [
			{
				name: "Antigravity Suite & Skills",
				desc: "Antigravity CLI (agy), runbooks portáteis em .agents/skills/ e AGENTS.md/PRINCIPLES.md",
			},
			{
				name: "Método Socrático com IA",
				desc: "Questionamento perpétuo e verificação determinística antes de aceitar qualquer afirmação",
			},
		],
	},
];

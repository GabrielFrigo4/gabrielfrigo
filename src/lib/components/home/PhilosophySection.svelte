<script>
	let { currentAphorism, onShuffleAphorism } = $props();
	function shuffleAphorism() {
		onShuffleAphorism?.();
	}
</script>

<section id="filosofia" class="section">
	<div class="section-container">
		<div class="section-header">
			<span class="section-label">Fundamentos Inegociáveis</span>
			<h2 class="section-title">A Tríade Canônica & Filosofia de Engenharia</h2>
			<p class="section-desc">
				Práticas moldadas por décadas de evolução da computação: desde a elegância
				minimalista do UNIX até as garantias matemáticas formais dos compiladores
				modernos.
			</p>
		</div>

		<div class="cards-grid triad-grid">
			<div class="feature-card">
				<div class="card-icon" style="color: var(--accent-blue);">
					<svg
						width="24"
						height="24"
						viewBox="0 0 24 24"
						fill="none"
						stroke="currentColor"
						stroke-width="2"
						stroke-linecap="round"
						stroke-linejoin="round"
						aria-hidden="true"
					>
						<path
							d="M4 20h16a2 2 0 0 0 2-2V8a2 2 0 0 0-2-2h-7.93a2 2 0 0 1-1.66-.9l-.82-1.2A2 2 0 0 0 7.93 3H4a2 2 0 0 0-2 2v13c0 1.1.9 2 2 2Z"
						/>
					</svg>
				</div>
				<h3 class="card-title">1. Fundamentos de UNIX: File Descriptors & IDs</h3>
				<p class="card-text">
					No cerne dos sistemas UNIX verdadeiros, toda abstração de I/O colapsa em
					duas entidades elementares: <strong>File Descriptors (FD)</strong> e
					<strong>Identifiers (ID)</strong>.
				</p>
				<ul class="card-list">
					<li>
						<strong>OSS vs ALSA:</strong> No Open Sound System, áudio é manipulado
						via <code>/dev/dsp</code>
						com simplicidade límpida (<code>cat /dev/dsp &gt; /dev/dsp</code>), sem
						as camadas bizantinas e convolutas do ALSA.
					</li>
					<li>
						<strong>Separação de Privilégios:</strong> Defesa em profundidade usando
						<code>pledge</code>
						e
						<code>unveil</code> (OpenBSD) e Capsicum (FreeBSD) para restringir processos
						estritamente aos FDs necessários.
					</li>
					<li>
						<strong>Drivers & CUSE:</strong> Dispositivos em Userspace e sandboxing hermético
						para isolamento de falhas.
					</li>
				</ul>
			</div>

			<div class="feature-card">
				<div class="card-icon" style="color: var(--accent-coral);">
					<svg
						width="24"
						height="24"
						viewBox="0 0 24 24"
						fill="none"
						stroke="currentColor"
						stroke-width="2"
						stroke-linecap="round"
						stroke-linejoin="round"
						aria-hidden="true"
					>
						<rect x="4" y="4" width="16" height="16" rx="2" />
						<rect x="9" y="9" width="6" height="6" />
						<line x1="9" y1="1" x2="9" y2="4" />
						<line x1="15" y1="1" x2="15" y2="4" />
						<line x1="9" y1="20" x2="9" y2="23" />
						<line x1="15" y1="20" x2="15" y2="23" />
						<line x1="20" y1="9" x2="23" y2="9" />
						<line x1="20" y1="14" x2="23" y2="14" />
						<line x1="1" y1="9" x2="4" y2="9" />
						<line x1="1" y1="14" x2="4" y2="14" />
					</svg>
				</div>
				<h3 class="card-title">2. Perto do Metal: O Mínimo Denominador Comum</h3>
				<p class="card-text">
					Eliminação de camadas desnecessárias de abstração. O código deve compreender
					o hardware subjacente: registradores, hierarquia de cache e escalonador do
					kernel.
				</p>
				<ul class="card-list">
					<li>
						<strong>Fundação Canônica & GPU:</strong> <code>POSIX.1</code> para
						primitivas de sistema operacional, <code>SDL3</code> (SDL_GPU,
						SDL_Audio, WebGPU, QRhi) e <code>NVIDIA CUDA</code> para computação paralela
						massiva perto do metal.
					</li>
					<li>
						<strong>Standard BSD Library (SBL):</strong> Implementação autoral de bibliotecas
						de sistema BSD em C23 moderno, com compilação hermética via bmake e zero dependências
						ocultas.
					</li>
					<li>
						<strong>Herança Gráfica & Áudio:</strong> Preservação de
						<code>OpenGL</code>,
						<code>OpenCL</code> e <code>OpenAL</code> como marcos clássicos formativos
						e legados históricos da computação gráfica 3D, GPGPU e áudio espacial, distinguindo-os
						das APIs modernas baseadas em pipelines explícitos de GPU.
					</li>
					<li>
						<strong>Alta Fidelidade:</strong> Código escrito para explorar o paralelismo
						e a vazão máxima do processador sem intermediários opacos.
					</li>
				</ul>
			</div>

			<div class="feature-card">
				<div class="card-icon" style="color: var(--accent-green);">
					<svg
						width="24"
						height="24"
						viewBox="0 0 24 24"
						fill="currentColor"
						aria-hidden="true"
					>
						<polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
					</svg>
				</div>
				<h3 class="card-title">3. Compilador Determinístico & Anti-Inchaço</h3>
				<p class="card-text">
					A preferência inabalável por garantias matemáticas estáticas comprovadas em
					tempo de compilação (Ahead-of-Time) sobre sobrecargas dinâmicas em tempo de
					execução.
				</p>
				<ul class="card-list">
					<li>
						<strong>Garantias Formais:</strong> Rust, Zig, C23, C++23 e Go entregam provas
						de integridade, segurança de tipos e otimizações vetoriais superiores a qualquer
						suposição dinâmica.
					</li>
					<li>
						<strong>SvelteKit Estático:</strong> Zero virtual DOM, zero inchaço de runtime.
						O compilador transforma componentes em HTML, CSS e JavaScript estáticos puros,
						ultra-leves e instantâneos.
					</li>
					<li>
						<strong>SQLite WAL & Monólitos:</strong> Sem preconceito contra o SQLite.
						Ele entrega milhões de operações por segundo em WAL mode em um monólito coeso,
						eliminando latências desperdiçadas de rede.
					</li>
				</ul>
			</div>

			<div class="feature-card full-width-card">
				<div class="card-icon" style="color: var(--accent-purple);">
					<svg
						width="24"
						height="24"
						viewBox="0 0 24 24"
						fill="none"
						stroke="currentColor"
						stroke-width="2"
						stroke-linecap="round"
						stroke-linejoin="round"
						aria-hidden="true"
					>
						<circle cx="12" cy="12" r="3" />
						<circle cx="19" cy="5" r="2" />
						<circle cx="5" cy="5" r="2" />
						<circle cx="5" cy="19" r="2" />
						<circle cx="19" cy="19" r="2" />
						<line x1="7" y1="6" x2="10" y2="10" />
						<line x1="17" y1="6" x2="14" y2="10" />
						<line x1="7" y1="18" x2="10" y2="14" />
						<line x1="17" y1="18" x2="14" y2="14" />
					</svg>
				</div>
				<h3 class="card-title">O Método Socrático com Inteligência Artificial</h3>
				<p class="card-text">
					Inteligências Artificiais generativas são instrumentos de alavancagem
					cognitiva, tutoras e parceiras de pair-programming — <strong
						>jamais árbitros da verdade</strong
					>. A única postura intelectualmente honesta do engenheiro diante de uma IA é
					o
					<strong>questionamento socrático perpétuo</strong>: perguntar o porquê de
					cada linha gerada, desafiar premissas, exigir provas formais e nunca aceitar
					qualquer resposta sem 100% de verificação empírica e compilação rigorosa (<em
						>99% de certeza não basta</em
					>). Utilizo a suíte <strong>Antigravity</strong> (CLI <code>agy</code>, IDE,
					Antigravity 2.0 e Python SDK) governada por
					<strong>Portable AI Skills</strong>
					e arquivos <code>AGENTS.md</code> canônicos para manter a máquina estritamente
					a serviço da precisão.
				</p>
			</div>
		</div>
	</div>
</section>

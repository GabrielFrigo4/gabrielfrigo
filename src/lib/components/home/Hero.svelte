<script>
	let {
		typewriterText = "",
		isBlinking = true,
		currentDiscovery,
		onRerollDiscovery,
		onFocusProject,
		onFocusHub,
	} = $props();
	function rerollDiscovery() {
		onRerollDiscovery?.();
	}
	function focusProject(id) {
		onFocusProject?.(id);
	}
	function focusHub(name) {
		onFocusHub?.(name);
	}
</script>

<header class="hero">
	<div class="hero-container">
		<div class="hero-badge">
			<span class="badge-dot"></span>
			<span>UFABC · Ciência da Computação · Finalista Nacional ICPC 2026</span>
		</div>

		<h1 class="hero-title">
			Engenharia de Sistemas,<br />
			<span class="gradient-text">Perto do Metal</span> & Teoria
		</h1>

		<p class="hero-lead">
			Pesquisador de Otimização Combinatória, maratonista de programação algorítmica e
			desenvolvedor de software de sistemas. Foco intransigente em fundamentos de UNIX,
			compiladores determinísticos, soberania de infraestrutura e arquitetura
			anti-inchaço.
		</p>

		<div class="terminal-card">
			<div class="terminal-header">
				<div class="terminal-dots">
					<span class="dot red"></span>
					<span class="dot yellow"></span>
					<span class="dot green"></span>
				</div>
				<span class="terminal-title">gabrielf@sanctuary:~ (posix-sh)</span>
				<div class="terminal-spacer"></div>
			</div>
			<div class="terminal-body">
				<span class="terminal-prompt">$</span>
				<span class="terminal-command">cat /dev/dsp &gt; /dev/dsp # echo ethos</span>
				<div class="terminal-output">
					<span class="typewriter-text">{typewriterText}</span>
					<span class="cursor" class:blinking={isBlinking}>_</span>
				</div>
			</div>
		</div>

		<div class="hero-discovery-bar">
			<div class="discovery-header">
				<div class="discovery-badge-group">
					<span class="discovery-tag">
						<svg
							class="ui-icon icon-dice"
							width="12"
							height="12"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="2"
							stroke-linecap="round"
							stroke-linejoin="round"
							aria-hidden="true"
						>
							<rect x="3" y="3" width="18" height="18" rx="3" />
							<circle cx="8" cy="8" r="1.2" fill="currentColor" />
							<circle cx="16" cy="8" r="1.2" fill="currentColor" />
							<circle cx="12" cy="12" r="1.2" fill="currentColor" />
							<circle cx="8" cy="16" r="1.2" fill="currentColor" />
							<circle cx="16" cy="16" r="1.2" fill="currentColor" />
						</svg>
						<span>DICA DE EXPLORAÇÃO</span>
					</span>
					<span class="discovery-pill">{currentDiscovery.badge}</span>
				</div>
				<button
					type="button"
					class="discovery-reroll-btn"
					onclick={rerollDiscovery}
					title="Sortear outro destino"
					aria-label="Sortear outro destino"
				>
					<span class="reroll-icon">
						<svg
							class="ui-icon"
							width="12"
							height="12"
							viewBox="0 0 24 24"
							fill="none"
							stroke="currentColor"
							stroke-width="2.3"
							stroke-linecap="round"
							stroke-linejoin="round"
							aria-hidden="true"
						>
							<path
								d="M21.5 2v6h-6M2.5 22v-6h6M2 11.5a10 10 0 0 1 18.8-4.3M22 12.5a10 10 0 0 1-18.8 4.2"
							/>
						</svg>
					</span>
					<span class="reroll-text">Outra dica</span>
				</button>
			</div>
			<div class="discovery-body">
				<div class="discovery-text-content">
					<span class="discovery-title">{currentDiscovery.title}:</span>
					<span class="discovery-teaser">{currentDiscovery.teaser}</span>
				</div>
				<div class="discovery-action-wrap">
					{#if currentDiscovery.type === "project"}
						<button
							type="button"
							class="discovery-cta"
							onclick={() => focusProject(currentDiscovery.id)}
						>
							<span>{currentDiscovery.action}</span>
							<svg
								class="ui-icon"
								width="12"
								height="12"
								viewBox="0 0 24 24"
								fill="none"
								stroke="currentColor"
								stroke-width="2.3"
								stroke-linecap="round"
								stroke-linejoin="round"
								aria-hidden="true"
							>
								<line x1="12" y1="5" x2="12" y2="19" />
								<polyline points="19 12 12 19 5 12" />
							</svg>
						</button>
					{:else if currentDiscovery.type === "hub"}
						<button
							type="button"
							class="discovery-cta"
							onclick={() => focusHub(currentDiscovery.id)}
						>
							<span>{currentDiscovery.action}</span>
							<svg
								class="ui-icon"
								width="12"
								height="12"
								viewBox="0 0 24 24"
								fill="none"
								stroke="currentColor"
								stroke-width="2.3"
								stroke-linecap="round"
								stroke-linejoin="round"
								aria-hidden="true"
							>
								<line x1="12" y1="5" x2="12" y2="19" />
								<polyline points="19 12 12 19 5 12" />
							</svg>
						</button>
					{:else}
						<a
							href={currentDiscovery.link}
							target={currentDiscovery.link?.startsWith("http")
								? "_blank"
								: undefined}
							rel={currentDiscovery.link?.startsWith("http")
								? "noopener noreferrer"
								: undefined}
							class="discovery-cta"
						>
							<span>{currentDiscovery.action}</span>
						</a>
					{/if}
				</div>
			</div>
		</div>

		<div class="hero-actions">
			<a href="#projetos" class="btn btn-primary">Explorar Projetos</a>
			<a href="#hubs" class="btn btn-secondary">O Sexteto Federado</a>
			<button
				type="button"
				class="btn btn-random"
				onclick={randomTeleport}
				title="Descobrir um local aleatório do ecossistema"
			>
				<svg
					class="ui-icon icon-dice"
					width="13"
					height="13"
					viewBox="0 0 24 24"
					fill="none"
					stroke="currentColor"
					stroke-width="2"
					stroke-linecap="round"
					stroke-linejoin="round"
					aria-hidden="true"
				>
					<rect x="3" y="3" width="18" height="18" rx="3" />
					<circle cx="8" cy="8" r="1.2" fill="currentColor" />
					<circle cx="16" cy="8" r="1.2" fill="currentColor" />
					<circle cx="12" cy="12" r="1.2" fill="currentColor" />
					<circle cx="8" cy="16" r="1.2" fill="currentColor" />
					<circle cx="16" cy="16" r="1.2" fill="currentColor" />
				</svg>
				<span>Descobrir Aleatório</span>
			</button>
			<a
				href="https://github.com/GabrielFrigo4/resumes"
				target="_blank"
				rel="noopener noreferrer"
				class="btn btn-outline"
			>
				<span>Currículo (LaTeX)</span>
				<svg
					class="ui-icon icon-external"
					width="12"
					height="12"
					viewBox="0 0 24 24"
					fill="none"
					stroke="currentColor"
					stroke-width="2.3"
					stroke-linecap="round"
					stroke-linejoin="round"
					aria-hidden="true"
				>
					<path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6" />
					<polyline points="15 3 21 3 21 9" />
					<line x1="10" y1="14" x2="21" y2="3" />
				</svg>
			</a>
		</div>
	</div>
</header>

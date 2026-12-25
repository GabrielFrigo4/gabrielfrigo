<script>
	let { mobileMenuOpen = $bindable(false), onRandomTeleport } = $props();
	function randomTeleport() {
		onRandomTeleport?.();
	}
</script>

<nav class="nav">
	<div class="nav-container">
		<a href="/" class="nav-brand">
			<span class="brand-symbol">λ</span>
			<span class="brand-text">gabriel<strong>frigo</strong></span>
		</a>

		<div class="nav-mobile-actions mobile-only">
			<a href="/chat/" class="mobile-chat-btn">
				<span>WebGPU</span>
				<svg
					class="ui-icon icon-bolt"
					width="12"
					height="12"
					viewBox="0 0 24 24"
					fill="currentColor"
					aria-hidden="true"
				>
					<polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
				</svg>
			</a>
			<button
				class="mobile-menu-btn"
				onclick={() => (mobileMenuOpen = !mobileMenuOpen)}
				aria-label="Abrir Menu de Navegação"
				aria-expanded={mobileMenuOpen}
			>
				{#if mobileMenuOpen}
					<svg
						width="18"
						height="18"
						viewBox="0 0 24 24"
						fill="none"
						stroke="currentColor"
						stroke-width="2.2"
						stroke-linecap="round"
						stroke-linejoin="round"
						aria-hidden="true"
					>
						<line x1="18" y1="6" x2="6" y2="18" />
						<line x1="6" y1="6" x2="18" y2="18" />
					</svg>
				{:else}
					<svg
						width="18"
						height="18"
						viewBox="0 0 24 24"
						fill="none"
						stroke="currentColor"
						stroke-width="2.2"
						stroke-linecap="round"
						stroke-linejoin="round"
						aria-hidden="true"
					>
						<line x1="4" y1="6" x2="20" y2="6" />
						<line x1="4" y1="12" x2="20" y2="12" />
						<line x1="4" y1="18" x2="20" y2="18" />
					</svg>
				{/if}
			</button>
		</div>

		<div class="nav-links desktop-only">
			<a href="#filosofia" class="nav-link">Filosofia</a>
			<a href="#hubs" class="nav-link">Sexteto Federado</a>
			<a href="#stack" class="nav-link">Stack</a>
			<a href="#projetos" class="nav-link">Projetos</a>
			<button
				type="button"
				class="nav-link nav-link-dice"
				onclick={randomTeleport}
				title="Descobrir um local aleatório do ecossistema"
				aria-label="Descobrir local aleatório"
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
				<span>Descobrir</span>
			</button>
			<a href="/chat/" class="nav-link nav-link-highlight">
				<span>WebGPU Chat</span>
				<svg
					class="ui-icon icon-bolt"
					width="12"
					height="12"
					viewBox="0 0 24 24"
					fill="currentColor"
					aria-hidden="true"
				>
					<polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
				</svg>
			</a>
			<a
				href="https://github.com/GabrielFrigo4"
				target="_blank"
				rel="noopener noreferrer"
				class="nav-link-btn"
			>
				<span>GitHub</span>
				<svg
					class="ui-icon icon-external"
					width="11"
					height="11"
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

	{#if mobileMenuOpen}
		<div class="mobile-drawer">
			<a href="#filosofia" class="mobile-link" onclick={() => (mobileMenuOpen = false)}>
				Filosofia
			</a>
			<a href="#hubs" class="mobile-link" onclick={() => (mobileMenuOpen = false)}>
				Sexteto Federado
			</a>
			<a href="#stack" class="mobile-link" onclick={() => (mobileMenuOpen = false)}>
				Stack Tecnológica
			</a>
			<a href="#projetos" class="mobile-link" onclick={() => (mobileMenuOpen = false)}>
				Projetos em Destaque
			</a>
			<button
				type="button"
				class="mobile-link mobile-link-dice"
				onclick={() => {
					mobileMenuOpen = false;
					randomTeleport();
				}}
			>
				<svg
					class="ui-icon icon-dice"
					width="14"
					height="14"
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
				href="/chat/"
				class="mobile-link mobile-link-chat"
				onclick={() => (mobileMenuOpen = false)}
			>
				<span>WebGPU Chat (IA Local)</span>
				<svg
					class="ui-icon icon-bolt"
					width="12"
					height="12"
					viewBox="0 0 24 24"
					fill="currentColor"
					aria-hidden="true"
				>
					<polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
				</svg>
			</a>
			<a
				href="https://github.com/GabrielFrigo4"
				target="_blank"
				rel="noopener noreferrer"
				class="mobile-link mobile-link-gh"
				onclick={() => (mobileMenuOpen = false)}
			>
				<span>GitHub Institucional</span>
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
	{/if}
</nav>

<script>
	let { currentAphorism, onShuffleAphorism } = $props();
	function shuffleAphorism() {
		onShuffleAphorism?.();
	}
</script>

<footer class="footer">
	<div class="footer-container">
		<div class="footer-aphorism-card">
			<div class="aphorism-header">
				<span class="aphorism-tag">λ Aforismo UNIX & Engenharia de Sistemas</span>
				<button
					type="button"
					class="aphorism-shuffle-btn"
					onclick={shuffleAphorism}
					title="Sortear outro aforismo"
					aria-label="Sortear outro aforismo"
				>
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
					<span>sortear</span>
				</button>
			</div>
			<blockquote class="aphorism-quote">
				"{currentAphorism.quote}"
			</blockquote>
			{#if currentAphorism.author}
				<cite class="aphorism-author">— {currentAphorism.author}</cite>
			{/if}
		</div>

		<div class="footer-manifesto">
			<p class="manifesto-title">
				<svg
					class="ui-icon icon-bolt"
					width="14"
					height="14"
					viewBox="0 0 24 24"
					fill="currentColor"
					aria-hidden="true"
				>
					<polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
				</svg>
				<span>Manifesto de Leveza & Soberania Digital</span>
			</p>
			<p class="manifesto-text">
				Construído estaticamente com <strong>SvelteKit</strong> (<code
					>@sveltejs/adapter-static</code
				>) e <strong>Vite</strong>. Zero virtual DOM em runtime, zero rastreadores
				corporativos, 100% renderizado para HTML/CSS/JS puro e distribuído de forma
				soberana.
			</p>
		</div>

		<div class="footer-bottom">
			<span class="footer-copy">© 2026 Gabriel Frigo. Código sob licença MIT.</span>
			<div class="footer-socials">
				<a
					href="https://github.com/GabrielFrigo4"
					target="_blank"
					rel="noopener noreferrer">GitHub</a
				>
				<span class="sep">·</span>
				<a
					href="https://linkedin.com/in/gabrielfrigo4"
					target="_blank"
					rel="noopener noreferrer">LinkedIn</a
				>
				<span class="sep">·</span>
				<a href="mailto:contato@gabrielfrigo.dev.br">Email</a>
			</div>
		</div>
	</div>
</footer>

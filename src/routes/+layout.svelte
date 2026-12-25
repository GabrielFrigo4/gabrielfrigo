<script>
	let { children } = $props();
</script>

<div class="app-root">
	{@render children()}
</div>

<style>
	:global(:root) {
		--bg-base: #090d13;
		--bg-surface: #0d1117;
		--bg-card: #161b22;
		--bg-card-hover: #1c2128;
		--border-default: #30363d;
		--border-muted: #21262d;
		--border-subtle: #21262d;
		--border-hover: #58a6ff;

		--text-main: #f0f6fc;
		--text-muted: #8b949e;
		--text-dim: #6e7681;

		--accent-coral: #ff7b72;
		--accent-green: #7ee787;
		--accent-blue: #58a6ff;
		--accent-purple: #d2a8ff;
		--accent-orange: #ffa657;
		--accent-cyan: #39c5bb;

		--font-sans: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
		--font-mono:
			"Fira Code", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
	}

	:global(*) {
		box-sizing: border-box;
		margin: 0;
		padding: 0;
	}

	:global(body) {
		background-color: var(--bg-base);
		color: var(--text-main);
		font-family: var(--font-sans);
		line-height: 1.6;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		text-rendering: optimizeLegibility;
		overflow-x: hidden;
	}

	:global(:focus-visible) {
		outline: 2px solid var(--accent-blue);
		outline-offset: 2px;
	}

	:global(::selection) {
		background: rgba(88, 166, 255, 0.25);
		color: #ffffff;
	}

	:global(a) {
		color: inherit;
		text-decoration: none;
	}

	@media (prefers-reduced-motion: reduce) {
		:global(*),
		:global(*::before),
		:global(*::after) {
			animation-duration: 0.01ms !important;
			animation-iteration-count: 1 !important;
			transition-duration: 0.01ms !important;
			scroll-behavior: auto !important;
		}
	}

	@media (prefers-contrast: more) {
		:global(:root) {
			--border-default: #6e7681;
			--border-muted: #484f58;
			--border-subtle: #484f58;
			--text-muted: #c9d1d9;
		}
	}

	.app-root {
		min-height: 100vh;
		display: flex;
		flex-direction: column;
	}
</style>

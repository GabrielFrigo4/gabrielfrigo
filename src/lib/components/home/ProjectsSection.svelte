<script>
	let {
		categories = [],
		selectedCategory = $bindable("all"),
		filteredProjects = [],
		highlightedProjectId = null,
		onShuffleProject,
	} = $props();
	function shuffleProject() {
		onShuffleProject?.();
	}
</script>

<section id="projetos" class="section bg-alt">
	<div class="section-container">
		<div class="section-header">
			<span class="section-label">Laboratório & Entregas</span>
			<h2 class="section-title">Projetos em Destaque</h2>
			<p class="section-desc">
				Projetos autorais, pesquisa acadêmica e utilitários de alta performance.
			</p>
		</div>

		<div class="filter-bar">
			{#each categories as c}
				<button
					class="filter-btn"
					class:active={selectedCategory === c.id}
					onclick={() => (selectedCategory = c.id)}
				>
					{c.label}
				</button>
			{/each}
			<button
				type="button"
				class="filter-btn filter-btn-shuffle"
				onclick={shuffleProject}
				title="Sortear um projeto aleatório"
				aria-label="Sortear um projeto aleatório"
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
				<span>Sorteador λ</span>
			</button>
		</div>

		<div class="cards-grid projects-grid">
			{#each filteredProjects as p (p.id)}
				<div
					id="project-{p.id}"
					class="project-card"
					class:highlighted={highlightedProjectId === p.id}
				>
					<div class="project-header">
						<h3 class="project-title">{p.title}</h3>
						<div class="project-badges">
							{#if highlightedProjectId === p.id}
								<span class="project-status-badge highlighted-badge">
									<svg
										class="ui-icon"
										width="11"
										height="11"
										viewBox="0 0 24 24"
										fill="none"
										stroke="currentColor"
										stroke-width="2.2"
										stroke-linecap="round"
										stroke-linejoin="round"
										aria-hidden="true"
									>
										<polygon
											points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"
										/>
									</svg>
									<span>Sorteado</span>
								</span>
							{/if}
							{#if p.badge}
								<span class="project-status-badge">{p.badge}</span>
							{/if}
						</div>
					</div>

					<p class="project-desc">{p.desc}</p>

					<div class="project-tags">
						{#each p.tags as tag}
							<span class="tag">{tag}</span>
						{/each}
					</div>

					<div class="project-links">
						{#if p.link}
							<a
								href={p.link}
								target={p.link.startsWith("http") ? "_blank" : undefined}
								rel={p.link.startsWith("http")
									? "noopener noreferrer"
									: undefined}
								class="btn-sm btn-primary-sm"
							>
								{#if p.link === "/chat/"}
									<span>Abrir Chat</span>
									<svg
										class="ui-icon icon-bolt"
										width="11"
										height="11"
										viewBox="0 0 24 24"
										fill="currentColor"
										aria-hidden="true"
									>
										<polygon
											points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"
										/>
									</svg>
								{:else}
									<span>Demo / Live</span>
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
										<path
											d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"
										/>
										<polyline points="15 3 21 3 21 9" />
										<line x1="10" y1="14" x2="21" y2="3" />
									</svg>
								{/if}
							</a>
						{/if}
						<a
							href={p.repo}
							target="_blank"
							rel="noopener noreferrer"
							class="btn-sm btn-secondary-sm"
						>
							<span>Repositório</span>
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
								<path
									d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"
								/>
								<polyline points="15 3 21 3 21 9" />
								<line x1="10" y1="14" x2="21" y2="3" />
							</svg>
						</a>
					</div>
				</div>
			{/each}
		</div>
	</div>
</section>

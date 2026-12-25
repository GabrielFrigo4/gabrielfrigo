<script>
	let { hubs = [], highlightedHubId = null } = $props();
</script>

<section id="hubs" class="section bg-alt">
	<div class="section-container">
		<div class="section-header">
			<span class="section-label">Arquitetura de Repositórios</span>
			<h2 class="section-title">O Sexteto de Engenharia Federado</h2>
			<p class="section-desc">
				O ecossistema de código é particionado em 6 grandes repositórios canônicos
				independentes, cada um cobrindo um domínio de responsabilidade estrita com
				governança e CI/CD soberanos.
			</p>
		</div>

		<div class="cards-grid hubs-grid">
			{#each hubs as hub}
				<a
					id="hub-{hub.name}"
					href={hub.url}
					target="_blank"
					rel="noopener noreferrer"
					class="hub-card"
					class:highlighted={highlightedHubId === hub.name}
					style="--hub-color: {hub.color};"
				>
					<div class="hub-header">
						<span class="hub-name">{hub.name}/</span>
						<div class="hub-badges">
							{#if highlightedHubId === hub.name}
								<span class="hub-badge highlighted-badge">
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
							<span class="hub-badge">{hub.badge}</span>
						</div>
					</div>
					<h3 class="hub-title">{hub.title}</h3>
					<p class="hub-desc">{hub.desc}</p>
					<div class="hub-footer">
						<span class="hub-link-text">
							<span>Ver no GitHub</span>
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
								<path
									d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"
								/>
								<polyline points="15 3 21 3 21 9" />
								<line x1="10" y1="14" x2="21" y2="3" />
							</svg>
						</span>
					</div>
				</a>
			{/each}
		</div>
	</div>
</section>

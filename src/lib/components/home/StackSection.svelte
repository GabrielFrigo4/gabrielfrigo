<script>
	let { stackCategories = [] } = $props();
</script>

<section id="stack" class="section">
	<div class="section-container">
		<div class="section-header">
			<span class="section-label">Arsenal Técnico</span>
			<h2 class="section-title">Stack Tecnológico & Domínios</h2>
			<p class="section-desc">
				Tecnologias adotadas por mérito técnico, interoperabilidade POSIX, ausência de
				inchaço e compromisso com padrões abertos.
			</p>
		</div>

		<div class="stack-grid">
			{#each stackCategories as cat}
				<div class="stack-card">
					<h3 class="stack-cat-title">{cat.title}</h3>
					<div class="stack-items">
						{#each cat.items as item}
							<div class="stack-item">
								<span class="stack-item-name">{item.name}</span>
								<span class="stack-item-desc">{item.desc}</span>
							</div>
						{/each}
					</div>
				</div>
			{/each}
		</div>
	</div>
</section>

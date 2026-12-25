<script>
	import { onMount } from "svelte";
	import "$lib/styles/home.css";
	import { phrases } from "$lib/data/phrases.js";
	import { categories, projects } from "$lib/data/projects.js";
	import { hubs } from "$lib/data/hubs.js";
	import { stackCategories } from "$lib/data/stack.js";
	import { aphorisms } from "$lib/data/aphorisms.js";
	import { discoveries } from "$lib/data/discoveries.js";
	import Navbar from "$lib/components/home/Navbar.svelte";
	import Hero from "$lib/components/home/Hero.svelte";
	import PhilosophySection from "$lib/components/home/PhilosophySection.svelte";
	import HubsSection from "$lib/components/home/HubsSection.svelte";
	import StackSection from "$lib/components/home/StackSection.svelte";
	import ProjectsSection from "$lib/components/home/ProjectsSection.svelte";
	import Footer from "$lib/components/home/Footer.svelte";

	let typewriterText = $state("");
	let isBlinking = $state(true);
	let selectedCategory = $state("all");
	let aphorismIdx = $state(0);
	let discoveryIdx = $state(0);
	let highlightedProjectId = $state(null);
	let highlightedHubId = $state(null);
	let mobileMenuOpen = $state(false);

	let highlightTimer;
	let hubHighlightTimer;

	const currentAphorism = $derived(aphorisms[aphorismIdx]);
	const currentDiscovery = $derived(discoveries[discoveryIdx]);
	const filteredProjects = $derived(
		selectedCategory === "all"
			? projects
			: projects.filter((p) => p.cat === selectedCategory),
	);

	onMount(() => {
		aphorismIdx = Math.floor(Math.random() * aphorisms.length);
		discoveryIdx = Math.floor(Math.random() * discoveries.length);

		const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
		if (reducedMotion) {
			typewriterText = phrases[0];
			isBlinking = false;
			return () => {
				clearTimeout(highlightTimer);
				clearTimeout(hubHighlightTimer);
			};
		}

		let phraseIdx = 0;
		let charIdx = 0;
		let isDeleting = false;
		let timer;

		const tick = () => {
			const current = phrases[phraseIdx];
			charIdx = isDeleting ? charIdx - 1 : charIdx + 1;
			typewriterText = current.substring(0, charIdx);

			let delay = isDeleting ? 25 : 55 + Math.random() * 30;
			if (!isDeleting && charIdx === current.length) {
				isBlinking = true;
				delay = 2400;
				isDeleting = true;
			} else if (isDeleting && charIdx === 0) {
				isBlinking = false;
				isDeleting = false;
				phraseIdx = (phraseIdx + 1) % phrases.length;
				delay = 400;
			} else {
				isBlinking = false;
			}
			timer = setTimeout(tick, delay);
		};

		timer = setTimeout(tick, 500);
		return () => {
			clearTimeout(timer);
			clearTimeout(highlightTimer);
			clearTimeout(hubHighlightTimer);
		};
	});

	function shuffleAphorism() {
		aphorismIdx =
			(aphorismIdx + 1 + Math.floor(Math.random() * (aphorisms.length - 1))) %
			aphorisms.length;
	}

	function rerollDiscovery() {
		discoveryIdx =
			(discoveryIdx + 1 + Math.floor(Math.random() * (discoveries.length - 1))) %
			discoveries.length;
	}

	function focusProject(id) {
		selectedCategory = "all";
		highlightedProjectId = id;
		setTimeout(() => {
			document
				.getElementById(`project-${id}`)
				?.scrollIntoView({ behavior: "smooth", block: "center" });
		}, 60);
		clearTimeout(highlightTimer);
		highlightTimer = setTimeout(() => {
			highlightedProjectId = null;
		}, 4000);
	}

	function focusHub(name) {
		highlightedHubId = name;
		setTimeout(() => {
			document
				.getElementById(`hub-${name}`)
				?.scrollIntoView({ behavior: "smooth", block: "center" });
		}, 60);
		clearTimeout(hubHighlightTimer);
		hubHighlightTimer = setTimeout(() => {
			highlightedHubId = null;
		}, 4000);
	}

	function shuffleProject() {
		const pool = projects.filter((p) => p.id !== highlightedProjectId);
		const pick = pool[Math.floor(Math.random() * pool.length)] || projects[0];
		focusProject(pick.id);
	}

	function randomTeleport() {
		rerollDiscovery();
		const current = discoveries[discoveryIdx];
		if (current.type === "project") {
			focusProject(current.id);
		} else if (current.type === "hub") {
			focusHub(current.id);
		} else if (current.link) {
			if (current.link.startsWith("#")) {
				document.querySelector(current.link)?.scrollIntoView({ behavior: "smooth" });
			} else {
				window.location.assign(current.link);
			}
		}
	}
</script>

<svelte:head>
	<title>Gabriel Frigo | Engenharia de Sistemas & Low-Level</title>
</svelte:head>

<Navbar bind:mobileMenuOpen onRandomTeleport={randomTeleport} />

<Hero
	{typewriterText}
	{isBlinking}
	{currentDiscovery}
	onRerollDiscovery={rerollDiscovery}
	onFocusProject={focusProject}
	onFocusHub={focusHub}
/>

<PhilosophySection {currentAphorism} onShuffleAphorism={shuffleAphorism} />

<HubsSection {hubs} {highlightedHubId} />

<StackSection {stackCategories} />

<ProjectsSection
	{categories}
	bind:selectedCategory
	{filteredProjects}
	{highlightedProjectId}
	onShuffleProject={shuffleProject}
/>

<Footer {currentAphorism} onShuffleAphorism={shuffleAphorism} />

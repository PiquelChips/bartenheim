<script lang="ts">
	const photos = [
		{
			src: '/images/rental-house-exterior.svg',
			alt: 'Placeholder for the exterior of the rental house'
		},
		{
			src: '/images/rental-house-living-room.svg',
			alt: 'Placeholder for the rental house living room'
		},
		{
			src: '/images/rental-house-bedroom.svg',
			alt: 'Placeholder for a bedroom in the rental house'
		},
		{ src: '/images/rental-house-garden.svg', alt: 'Placeholder for the rental house garden' }
	];

	let currentPhoto = $state(0);

	function showPhoto(index: number) {
		currentPhoto = (index + photos.length) % photos.length;
	}
</script>

<svelte:head>
	<title>Maison à louer | Bartenheim</title>
	<meta
		name="description"
		content="Découvrez cette maison à louer à Bartenheim : un lieu confortable pour votre prochain séjour en Alsace."
	/>
	<meta name="robots" content="index, follow" />
	<link rel="canonical" href="https://maison-rose.eu/" />
	<meta property="og:type" content="website" />
	<meta property="og:title" content="Maison à louer | Bartenheim" />
	<meta
		property="og:description"
		content="Une maison confortable à louer à Bartenheim, au cœur de l'Alsace."
	/>
	<meta property="og:image" content="/images/rental-house-exterior.svg" />
	<meta name="twitter:card" content="summary_large_image" />
	<meta name="theme-color" content="#26433f" />
</svelte:head>

<header>
	<a class="brand" href="/" aria-label="Accueil Maison Bartenheim">
		<span class="brand-mark">M</span>
		<span>Maison Bartenheim</span>
	</a>
	<nav aria-label="Navigation principale">
		<a href="#la-maison">La maison</a>
		<a href="#photos">Photos</a>
		<a href="#contact">Contact</a>
	</nav>
</header>

<main>
	<section class="hero" aria-labelledby="hero-title">
		<div class="hero-copy">
			<p class="eyebrow">Bartenheim · Alsace</p>
			<h1 id="hero-title">Votre parenthèse<br />à la maison.</h1>
			<p class="intro">
				Une maison douce et accueillante, pensée pour ralentir, se retrouver et découvrir l’Alsace à
				votre rythme.
			</p>
			<a class="button" href="#contact">Réserver votre séjour <span aria-hidden="true">↗</span></a>
		</div>
		<div class="hero-image">
			<img
				src="/images/rental-house-exterior.svg"
				alt="Placeholder for the exterior of the rental house"
			/>
			<div class="image-note">Votre photo extérieure ici</div>
		</div>
	</section>

	<section id="la-maison" class="details" aria-labelledby="details-title">
		<div>
			<p class="eyebrow">Un séjour en toute simplicité</p>
			<h2 id="details-title">Tout ce qu’il faut pour se sentir chez soi.</h2>
		</div>
		<p>
			Ajoutez ici quelques mots sur votre maison, son atmosphère et ce qui rend le séjour unique.
			Cette section est prête à accueillir vos informations pratiques.
		</p>
		<div class="facts" aria-label="Informations clés">
			<div><strong>—</strong><span>voyageurs</span></div>
			<div><strong>—</strong><span>chambres</span></div>
			<div><strong>—</strong><span>salles de bain</span></div>
		</div>
	</section>

	<section id="photos" class="gallery" aria-labelledby="gallery-title">
		<div class="section-heading">
			<div>
				<p class="eyebrow">En images</p>
				<h2 id="gallery-title">Découvrez les lieux.</h2>
			</div>
			<p>
				{String(currentPhoto + 1).padStart(2, '0')}
				<span>/ {String(photos.length).padStart(2, '0')}</span>
			</p>
		</div>
		<div class="carousel">
			<button
				class="arrow previous"
				type="button"
				aria-label="Photo précédente"
				onclick={() => showPhoto(currentPhoto - 1)}>←</button
			>
			<img src={photos[currentPhoto].src} alt={photos[currentPhoto].alt} />
			<div class="image-note">Remplacez ce fichier par votre photo</div>
			<button
				class="arrow next"
				type="button"
				aria-label="Photo suivante"
				onclick={() => showPhoto(currentPhoto + 1)}>→</button
			>
		</div>
		<div class="dots" aria-label="Choisir une photo">
			{#each photos as photo, index (photo.src)}
				<button
					class:active={currentPhoto === index}
					type="button"
					aria-label={`Afficher la photo ${index + 1}`}
					onclick={() => showPhoto(index)}
				></button>
			{/each}
		</div>
	</section>

	<section id="contact" class="contact" aria-labelledby="contact-title">
		<p class="eyebrow">Envie de venir ?</p>
		<h2 id="contact-title">Faisons connaissance.</h2>
		<p>Pour les disponibilités et tarifs, écrivez-nous directement.</p>
		<a class="button light" href="mailto:bonjour@votre-domaine.fr"
			>bonjour@votre-domaine.fr <span aria-hidden="true">↗</span></a
		>
	</section>
</main>

<footer>
	<span>© {new Date().getFullYear()} Maison Bartenheim</span>
	<span>Maison de location · Bartenheim, France</span>
</footer>

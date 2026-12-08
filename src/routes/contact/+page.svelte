<script lang="ts">
    const links = [
        {
            name: "GitHub",
            url: "https://github.com/PokumeKachi",
        },
        {
            name: "Discord",
            url: "https://discord.com/users/1401468404367491135",
        },
        {
            name: "Instagram",
            url: "https://www.instagram.com/kachiyes",
        },
    ] as const;
</script>

<header>
    <h1>Contact.</h1>
</header>

<section aria-label="Social links">
    <div class="grid">
        {#each links as { name, url }}
            <a href={url}>
                <article>
                    <strong>{name}</strong>
                </article>
            </a>
        {/each}
    </div>
</section>

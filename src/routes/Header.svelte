<script lang="ts">
    import { fade } from "svelte/transition";
    import { page } from "$app/state";
    import { NAVBAR_LINKS, ROUTE_BRAND_HEADER } from "$lib/content/sitemap";

    let brandHeader = $derived(ROUTE_BRAND_HEADER[page.url.pathname] ?? "");
</script>

<header class="container">
    <nav aria-label="Primary navigation">
        <ul>
            {#each NAVBAR_LINKS as [label, href]}
                <li>
                    <a
                        {href}
                        aria-current={page.url.pathname === href ||
                        (href !== "/" &&
                            page.url.pathname.startsWith(`${href}/`))
                            ? "page"
                            : undefined}
                    >
                        {#if href === page.url.pathname}
                            <strong>{label}</strong>
                        {:else}
                            {label}
                        {/if}
                    </a>
                </li>
            {/each}
        </ul>
    </nav>

    <h1>
        {brandHeader}
    </h1>
</header>

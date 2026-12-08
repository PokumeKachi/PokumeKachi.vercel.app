<script lang="ts">
    import { fade } from "svelte/transition";
    import { page } from "$app/state";
    import {
        NAVBAR_LINKS,
        ROUTE_BRAND_HEADER,
    } from "$lib/content/sitemap";

    let brandHeader = $derived(
        ROUTE_BRAND_HEADER[page.url.pathname] ?? ROUTE_BRAND_HEADER["/"],
    );
</script>

<header class="container">
    <nav aria-label="Primary">
        <ul>
            |{#each NAVBAR_LINKS as [label, href]}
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
                </li>|
            {/each}
        </ul>
    </nav>

    <h1 class="brand-header">
        <span class="sizer" aria-hidden="true">
            The optimally distributed knowledge system
        </span>

        {#key brandHeader}
            <span in:fade={{ duration: 200 }} out:fade={{ duration: 150 }}>
                {brandHeader}
            </span>
        {/key}
    </h1>
</header>

<style>
    .brand-header {
        display: grid;
    }

    .brand-header > span {
        grid-area: 1 / 1;
    }

    .sizer {
        visibility: hidden;
    }
</style>

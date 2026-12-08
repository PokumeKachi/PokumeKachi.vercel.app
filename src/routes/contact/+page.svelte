<script lang="ts">
    import { contacts } from "$lib/content/contact";
</script>

<section class="grid" aria-label="Social links">
    {#each contacts as { name, url }}
        <a href={url}>
            <article>
                <strong>{name}</strong>
            </article>
        </a>
    {/each}
</section>

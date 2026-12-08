<script lang="ts">
    import { projects } from "$lib/content/projects";
</script>

<section aria-label="Project list">
    {#each projects as project (project.slug)}
        <a href={`/projects/${project.slug}`}>
            <article>
                {project.name}
            </article>
        </a>
    {/each}
</section>

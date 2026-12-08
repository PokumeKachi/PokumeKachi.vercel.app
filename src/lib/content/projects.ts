export const projects = [
    {
        slug: "ybiau",
        name: "ybiau",
        url: "https://ybiau.vercel.app",
    },
    {
        slug: "loimon",
        name: "Lối Mòn",
        url: "https://loimon.vercel.app",
    },
];

export function getProject(slug: string) {
    return projects.find((project) => project.slug === slug);
}

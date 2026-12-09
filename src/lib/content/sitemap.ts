export const NAVBAR_LINKS = [
    ["Home", "/"],
    ["Projects", "/projects"],
    ["Blog", "/blog"],
    ["Contact", "/contact"],
] as const;

export const ROUTE_BRAND_HEADER: Record<string, string> = {
    "/": "Student and programmer. Based in Vietnam.",
    "/projects": "Products, delivered.",
    "/blog": "Personal life, updated.",
    "/contact": "Communication, simplified.",
    "/projects/loimon": "The optimally distributed knowledge system.",
    "/projects/ybiau": "Your Brain In ASCII / UTF-8.",
};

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

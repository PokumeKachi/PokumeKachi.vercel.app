import { posts } from "./blogs";

import type { PageServerLoad } from "./$types";

export const load: PageServerLoad = () => ({ posts });

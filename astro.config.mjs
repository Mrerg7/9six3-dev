// @ts-check
import { defineConfig } from 'astro/config';
import cloudflare from '@astrojs/cloudflare';
import mdx from '@astrojs/mdx';

const isProd = process.env.CF_PAGES === '1' || process.env.NODE_ENV === 'production';

// https://astro.build/config
export default defineConfig({
  // Use Cloudflare adapter only for production builds.
  // In local dev (npm run dev), Astro runs without the Workers runtime
  // so the inspector port conflict is avoided entirely.
  ...(isProd ? {
    output: 'server',
    adapter: cloudflare({
      imageService: 'passthrough',  // Sharp is not available in Workers runtime
    }),
  } : {
    output: 'static',              // Static mode for fast local preview
  }),
  integrations: [mdx()],
});

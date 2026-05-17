// @ts-check
import { defineConfig } from 'astro/config';
import cloudflare from '@astrojs/cloudflare';
import mdx from '@astrojs/mdx';

const isProd = process.env.CF_PAGES === '1' || process.env.NODE_ENV === 'production';

export default defineConfig({
  site: 'https://9six3.dev',
  ...(isProd ? {
    output: 'server',
    adapter: cloudflare({
      platformProxy: { enabled: true },
    }),
  } : {
    output: 'static',
  }),
  integrations: [mdx()],
});

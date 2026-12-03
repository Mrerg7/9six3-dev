// @ts-check
import { defineConfig, sessionDrivers } from 'astro/config';
import cloudflare from '@astrojs/cloudflare';
import mdx from '@astrojs/mdx';

const isProd = process.env.CF_PAGES === '1' || process.env.NODE_ENV === 'production';

export default defineConfig({
  site: 'https://9six3.dev',
  // This site does not use Astro sessions. Without an explicit driver the
  // Cloudflare adapter injects a SESSION KV binding and leaves namespace_id
  // empty. `wrangler preview` (Cloudflare Workers Builds) rejects that.
  session: {
    driver: sessionDrivers.lruCache(),
  },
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

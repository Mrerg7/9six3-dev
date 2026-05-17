---
title: "Astro + Cloudflare Workers: disable Sharp image service or builds fail"
pubDate: 2026-05-17
tags: ["astro", "cloudflare", "dx"]
draft: false
---

Astro's default image service uses Sharp, which depends on Node.js built-ins (`child_process`, `fs`) unavailable in the Cloudflare Workers runtime.

Fix in `astro.config.mjs`:

```js
export default defineConfig({
  output: 'server',
  adapter: cloudflare(),
  image: {
    service: { entrypoint: 'astro/assets/services/noop' }
  },
});
```

This uses a passthrough service instead. Images still render — you just lose built-in optimization transforms. Pair with Cloudflare Images or R2 + a transform worker if you need resizing.

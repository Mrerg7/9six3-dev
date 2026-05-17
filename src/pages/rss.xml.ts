import rss from '@astrojs/rss';
import { getCollection } from 'astro:content';
import type { APIContext } from 'astro';

export async function GET(context: APIContext) {
  const essays = await getCollection('essays', ({ data }) => !data.draft);
  const notes = await getCollection('notes', ({ data }) => !data.draft);

  // Merge and sort all content by date descending
  const items = [
    ...essays.map((e) => ({
      title: e.data.title,
      pubDate: e.data.pubDate,
      description: e.data.tagline,
      link: `/essays/${e.id}/`,
      categories: e.data.tags,
    })),
    ...notes.map((n) => ({
      title: n.data.title,
      pubDate: n.data.pubDate,
      description: n.data.title,
      link: `/notes/${n.id}/`,
      categories: n.data.tags,
    })),
  ].sort((a, b) => b.pubDate.valueOf() - a.pubDate.valueOf());

  return rss({
    title: '9six3.dev',
    description: 'Technology, code, and AI — written by a self-taught developer from Phoenix, AZ.',
    site: context.site ?? 'https://9six3.dev',
    items,
    customData: `
      <language>en-us</language>
      <copyright>Eric R. Gutierrez</copyright>
      <managingEditor>@ERG963</managingEditor>
      <webMaster>9six3.dev</webMaster>
    `.trim(),
    stylesheet: '/rss-styles.xsl',
  });
}

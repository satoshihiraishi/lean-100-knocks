import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import { chapters, pad, base } from './scripts/course.mjs';

export default defineConfig({
  site: 'https://satoshihiraishi.github.io',
  base,
  trailingSlash: 'always',
  integrations: [
    starlight({
      title: 'Lean 4 — 100 Knocks',
      description: '100 hands-on exercises in Lean 4 and software verification / Lean 4と形式検証を学ぶ100問',
      defaultLocale: 'en',
      locales: {
        en: { label: 'English', lang: 'en' },
        ja: { label: '日本語', lang: 'ja' },
      },
      favicon: '/favicon.svg',
      social: [
        { icon: 'github', label: 'GitHub', href: 'https://github.com/satoshihiraishi/lean-100-knocks' },
      ],
      customCss: ['./src/styles/custom.css'],
      sidebar: [
        { slug: 'index', label: 'Course overview', translations: { ja: 'コース概要' } },
        { slug: 'getting-started', label: 'Getting started', translations: { ja: '環境構築・学習方法' } },
        ...chapters.map((c, i) => ({
          label: `${pad(i+1)} · ${c.en}`,
          translations: { ja: `${pad(i+1)} · ${c.ja}` },
          collapsed: true,
          items: [{ autogenerate: { directory: `chapter-${pad(i+1)}` } }],
        })),
      ],
    }),
  ],
});

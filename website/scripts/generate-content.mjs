import { readFile, mkdir, rm, writeFile } from 'node:fs/promises';
import { join, resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { chapters, levelLabel, pad, base } from './course.mjs';

const website = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const content = process.env.KNOCKS_CONTENT_DIR ? resolve(process.env.KNOCKS_CONTENT_DIR) : resolve(website, '..', 'content');
const destination = join(website, 'src/content/docs');
const locales = ['en', 'ja'];
const requiredLocalized = ['title','description','hint','explanation'];

const data = (await Promise.all(
  ['knocks-001-050.json', 'knocks-051-100.json'].map(async (file) =>
    JSON.parse(await readFile(join(content,file),'utf8'))
  )
)).flat().sort((a,b)=>a.id-b.id);
if (data.length !== 100) throw new Error(`Expected 100 exercises; found ${data.length}`);
for (const [index, knock] of data.entries()) {
  if (knock.id !== index+1 || knock.chapter !== Math.ceil(knock.id / 10)) {
    throw new Error(`Invalid id or chapter for exercise ${knock.id}`);
  }
  for (const field of requiredLocalized) {
    for (const locale of locales) {
      if (typeof knock[field]?.[locale] !== 'string' || !knock[field][locale].trim()) {
        throw new Error(`Missing ${field}.${locale} for exercise ${knock.id}`);
      }
    }
  }
  for (const field of ['exercise','solution']) {
    if (typeof knock[field] !== 'string' || !knock[field].trim()) throw new Error(`Missing ${field} for exercise ${knock.id}`);
  }
}

// Prevent raw exercise text from being interpreted as JSX or MDX expressions.
const literal = (text) => '{' + JSON.stringify(text) + '}';
const paragraph = (s) => `<p>${literal(s)}</p>`;
const frontmatter = (title, description, order = undefined) => [
  '---',
  'title: ' + JSON.stringify(title),
  'description: ' + JSON.stringify(description),
  ...(order === undefined ? [] : ['sidebar:', '  order: ' + order]),
  '---',
  '',
].join('\n');
const fence = (code, language='lean') => {
  const ticks = Math.max(3,...[...code.matchAll(/`+/g)].map((match) => match[0].length+1));
  const delimiter = '`'.repeat(ticks);
  return `${delimiter}${language}\n${code.trimEnd()}\n${delimiter}`;
};
const sourceImport = (pageDepth, component) => `import ${component} from '${'../'.repeat(pageDepth)}components/${component}.astro';`;
const text = {
  en: {
    overview: 'Learn Lean 4 in 100 exercises',
    lead: 'A practical path from the first Lean expression to formal verification of software specifications. Learn by writing code and proofs, one exercise at a time.',
    how: 'Getting started',
    first: 'Start exercise 001',
    chapters: 'Curriculum',
    problem: 'Problem',
    starter: 'Starter code',
    hint: 'Show hint',
    solution: 'Show solution and explanation',
    finish: 'Record your progress',
    note: 'These exercises teach formal reasoning about explicit models. A theorem about a model does not automatically verify a production implementation.',
    chapter: 'Chapter',
    prev: 'Previous exercise',
    next: 'Next exercise',
    overviewLink: 'Chapter overview',
    setupBody: `## Prerequisites

You need a terminal, Git, Lean 4 (managed by Elan), and an editor such as VS Code with the Lean 4 extension.

## 1. Install the Lean toolchain

Follow the official [Lean installation guide](https://lean-lang.org/install/). The repository pins the compiler version in \`lean-toolchain\`; use that version rather than installing an arbitrary compiler.

## 2. Clone the repository

\`\`\`bash
git clone https://github.com/satoshihiraishi/lean-100-knocks.git
cd lean-100-knocks
lake build
\`\`\`

Some exercises use Mathlib. Download its cached artifacts if available:

\`\`\`bash
lake exe cache get
\`\`\`

## 3. Solve a problem

Open the matching \`.lean\` file in the \`exercises/\` directory or copy the starter code to your local Lean project. Replace the incomplete definitions or proofs, then ask Lean to check the result. Expand its hint only when you are stuck, and compare with the solution afterwards.

**Lean's checks take precedence over the completion button.** This site is a static learning resource; it does not run Lean code or grade answers in the browser. Its completion indicator only records your own progress locally. A \`sorry\` warning indicates an unproved claim, even if the file otherwise builds.

## Further reading

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [Mathlib documentation](https://leanprover-community.github.io/mathlib4_docs/)`,
  },
  ja: {
    overview: '100問でLean 4を学ぶ',
    lead: '最初の式評価からソフトウェア仕様の形式検証まで。1問ずつコードを書き、証明しながら身につけていく実践教材です。',
    how: '環境構築・学習方法',
    first: '第001問を始める',
    chapters: 'カリキュラム',
    problem: '問題',
    starter: '問題コード',
    hint: 'ヒントを見る',
    solution: '模範解答・解説を見る',
    finish: '学習進捗の記録',
    note: 'この教材では明示的なモデルについて形式的に考える練習をします。モデルの定理が実運用システムを自動的に検証するわけではありません。',
    chapter: '第',
    prev: '前の問題',
    next: '次の問題',
    overviewLink: '章の概要',
    setupBody: `## 必要なもの

ターミナル、Git、Elanで管理されるLean 4、そしてLean 4拡張機能を導入したVS Codeなどのエディターを用意します。

## 1. Leanのインストール

公式の[Leanインストールガイド](https://lean-lang.org/install/)に沿って導入します。リポジトリの \`lean-toolchain\` でコンパイラのバージョンを固定しているため、指定されたバージョンを使用してください。

## 2. リポジトリをクローン

\`\`\`bash
git clone https://github.com/satoshihiraishi/lean-100-knocks.git
cd lean-100-knocks
lake build
\`\`\`

Mathlibを利用する問題もあります。利用できる場合はビルド済みキャッシュを取得してください。

\`\`\`bash
lake exe cache get
\`\`\`

## 3. 問題を解く

\`exercises/\` 配下の対応する \`.lean\` ファイルを開くか、サイトの問題コードをローカルのLeanプロジェクトへコピーしてください。不完全な定義・証明を書き換え、Leanで検証します。行き詰まったらヒントを確認し、解き終わったら模範解答と比較します。

**完了ボタンよりもLeanの検証結果が重要です。** このサイトは静的な教材で、ブラウザ内でLeanコードの実行や解答採点は行いません。進捗の表示は端末内に保存する自己記録です。ファイルのビルドが通っても、\`sorry\` の警告が残る命題は未証明です。

## 参考教材

- [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/)
- [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)
- [Mathlib documentation](https://leanprover-community.github.io/mathlib4_docs/)`,
  },
};
const chapterPath = (locale,n) => `${base}/${locale}/chapter-${pad(n)}/`;
const exercisePath = (locale,id) => `${chapterPath(locale,Math.ceil(id/10))}${pad(id,3)}/`;
const label = (locale,n) => locale === 'ja' ? `第${pad(n)}章` : `Chapter ${pad(n)}`;

await rm(destination, { recursive: true, force: true });
for (const locale of locales) {
  const t = text[locale];
  const localeFolder = join(destination, locale);
  await mkdir(localeFolder,{ recursive:true });
  const home = [
    frontmatter(t.overview,t.lead,0),
    sourceImport(3,'Progress'),
    sourceImport(3,'ChapterGrid'),
    '',
    `<p className="course-lead">${literal(t.lead)}</p>`,
    '',
    `[${t.first}](${exercisePath(locale,1)}) · [${t.how}](${base}/${locale}/getting-started/)`,
    '',
    `<Progress locale="${locale}" />`,
    '',
    `## ${t.chapters}`,
    '',
    `<ChapterGrid locale="${locale}" />`,
    '',
    paragraph(t.note),
    '',
  ].join('\n');
  await writeFile(join(localeFolder,'index.mdx'),home);
  await writeFile(join(localeFolder,'getting-started.md'),frontmatter(t.how,t.how,1)+'\n'+t.setupBody+'\n');
  for (const [i,c] of chapters.entries()) {
    const n = i+1;
    const folder = join(localeFolder,`chapter-${pad(n)}`);
    await mkdir(folder,{recursive:true});
    const chapterData = data.filter(k=>k.chapter===n);
    const chapterTitle = `${label(locale,n)}：${c[locale]}`.replace('Chapter '+pad(n)+'：','Chapter '+pad(n)+': ');
    const toc = [
      frontmatter(chapterTitle,c.detail[locale],0),
      sourceImport(4,'Progress'),
      sourceImport(4,'ChallengeList'),
      '',
      paragraph(c.detail[locale]),
      '',
      `<div className="knock-meta"><span className="knock-level">${levelLabel[locale][c.level]}</span><span>${pad(i*10+1,3)}–${pad(n*10,3)}</span></div>`,
      '',
      `<Progress locale="${locale}" from={${i*10+1}} to={${n*10}} />`,
      '',
      `<ChallengeList locale="${locale}" items={${JSON.stringify(chapterData.map(k=>({id:k.id,title:k.title[locale]})))}} />`,
      '',
    ].join('\n');
    await writeFile(join(folder,'index.mdx'),toc);
    for (const k of chapterData) {
      const page = [
        frontmatter(`${pad(k.id,3)} · ${k.title[locale]}`,k.description[locale],k.id),
        sourceImport(4,'Progress'),
        '',
        `<div className="knock-meta"><span>${label(locale,k.chapter)}</span><span className="knock-level">${levelLabel[locale][c.level]}</span></div>`,
        '',
        `## ${t.problem}`,
        '',
        paragraph(k.description[locale]),
        '',
        `## ${t.starter}`,
        '',
        fence(k.exercise),
        '',
        '<details className="knock-reveal" data-pagefind-ignore>',
        `<summary>${t.hint}</summary>`,
        '',
        paragraph(k.hint[locale]),
        '',
        '</details>',
        '',
        '<details className="knock-reveal" data-pagefind-ignore>',
        `<summary>${t.solution}</summary>`,
        '',
        fence(k.solution),
        '',
        paragraph(k.explanation[locale]),
        '',
        '</details>',
        '',
        `## ${t.finish}`,
        '',
        `<Progress locale="${locale}" id={${k.id}} />`,
        '',
        `[${t.overviewLink}](${chapterPath(locale,k.chapter)})`,
        '',
      ].join('\n');
      await writeFile(join(folder,pad(k.id,3)+'.mdx'),page);
    }
  }
}
console.log('Generated 200 exercise pages, 20 chapter indexes and 4 localized overview/setup pages.');

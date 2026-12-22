import { readdir, readFile, stat } from 'node:fs/promises';
import { join, resolve, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import { base, pad } from './course.mjs';

const dist=resolve(dirname(fileURLToPath(import.meta.url)),'../dist');
async function walk(dir) {
  const entries=await readdir(dir,{withFileTypes:true});
  return (await Promise.all(entries.map((e)=>e.isDirectory()?walk(join(dir,e.name)):[join(dir,e.name)]))).flat();
}
async function exists(file) {
  try { return (await stat(file)).isFile(); } catch { return false; }
}
async function route(relative) {
  const path=join(dist,relative,'index.html');
  if (!(await exists(path))) throw new Error('Missing route: '+relative);
  return path;
}
await route('');
for (const locale of ['en','ja']) {
  await route(locale);
  await route(`${locale}/getting-started`);
  for (let chapter=1;chapter<=10;chapter++) {
    const prefix=`${locale}/chapter-${pad(chapter)}`;
    await route(prefix);
    for (let id=(chapter-1)*10+1;id<=chapter*10;id++) {
      const page=await readFile(await route(`${prefix}/${pad(id,3)}`),'utf8');
      if (!page.includes(`data-complete-id="${id}"`)) throw new Error('Missing progress control for '+id+' '+locale);
      if ((page.match(/class="knock-reveal"/g)??[]).length!==2) throw new Error('Missing hint or solution for '+id+' '+locale);
      if ((page.match(/data-code="/g)??[]).length<2) throw new Error('Missing copyable code for '+id+' '+locale);
    }
  }
}
const files=await walk(dist);
const htmlFiles=files.filter(f=>f.endsWith('.html'));
const seen=new Set();
for (const f of htmlFiles) {
  const html=await readFile(f,'utf8');
  for (const match of html.matchAll(/\b(?:href|src)="([^"]+)"/g)) {
    const url=match[1];
    if (!url.startsWith(base+'/') || seen.has(url)) continue;
    seen.add(url);
    const rel=decodeURI(url.slice(base.length+1).split(/[?#]/)[0]);
    if (!(await exists(join(dist,rel))) && !(await exists(join(dist,rel,'index.html')))) {
      throw new Error(`Broken internal URL: ${url} in ${f}`);
    }
  }
}
if (!files.some(f=>f.includes('/pagefind/'))) throw new Error('Search index not found');
console.log(`Verified 100 exercises × 2 languages, 20 chapter pages, ${htmlFiles.length} HTML files and ${seen.size} local URLs.`);

const key = 'lean-100-knocks.progress.v1';
let fallback = new Set<number>();

function read(): Set<number> {
  try {
    const value = JSON.parse(localStorage.getItem(key) ?? '[]');
    return new Set<number>(Array.isArray(value) ? value.filter((id: unknown) => typeof id === 'number' && Number.isInteger(id) && id >= 1 && id <= 100) : []);
  } catch { return fallback; }
}
function write(ids: Set<number>) {
  fallback = ids;
  try { localStorage.setItem(key, JSON.stringify([...ids].sort((a,b) => a-b))); }
  catch { /* Private browsing may disable persistence; in-page updates still work. */ }
}
function refresh() {
  const completed = read();
  document.querySelectorAll<HTMLElement>('[data-knock-progress]').forEach((card) => {
    const from = Number(card.dataset.from ?? 1);
    const to = Number(card.dataset.to ?? 100);
    const max = to-from+1;
    const done = [...completed].filter((id) => id >= from && id <= to).length;
    const bar = card.querySelector<HTMLProgressElement>('progress');
    if (bar) { bar.max = max; bar.value = done; }
    const count = card.querySelector<HTMLElement>('[data-count]');
    if (count) count.textContent = `${done} / ${max}`;
  });
  document.querySelectorAll<HTMLButtonElement>('[data-complete-id]').forEach((button) => {
    const done = completed.has(Number(button.dataset.completeId));
    button.setAttribute('aria-pressed', String(done));
    button.textContent = done ? button.dataset.completedLabel! : button.dataset.incompleteLabel!;
  });
  document.querySelectorAll<HTMLElement>('[data-challenge-id]').forEach((row) => {
    const done = completed.has(Number(row.dataset.challengeId));
    row.dataset.completed = String(done);
    const mark = row.querySelector<HTMLElement>('.status-mark');
    if (mark) mark.textContent = done ? '✓' : '○';
    const status = row.querySelector<HTMLElement>('[data-status]');
    if (status) status.textContent = done ? row.dataset.doneLabel! : row.dataset.todoLabel!;
  });
}
document.addEventListener('click', (e) => {
  const target = e.target;
  if (!(target instanceof Element)) return;
  const button = target.closest<HTMLButtonElement>('[data-complete-id]');
  if (!button) return;
  const id = Number(button.dataset.completeId);
  if (!Number.isInteger(id) || id < 1 || id > 100) return;
  const ids = read();
  ids.has(id) ? ids.delete(id) : ids.add(id);
  write(ids);
  refresh();
});
window.addEventListener('storage', (event) => {
  if (event.key === key || event.key === null) refresh();
});
document.addEventListener('astro:page-load', refresh);
refresh();

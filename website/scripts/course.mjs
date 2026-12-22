export const chapters = [
  { en: 'Lean fundamentals', ja: 'Leanの基本構文', level: 'intro', detail: { en: 'Learn to evaluate expressions, define functions and work with basic types.', ja: '式の評価、関数定義、基本的な型を扱う。' } },
  { en: 'Functional programming', ja: '関数型プログラミング', level: 'intro', detail: { en: 'Write recursive and higher-order functions over data.', ja: '再帰関数と高階関数でデータを操作する。' } },
  { en: 'Propositional logic', ja: '命題論理', level: 'beginner', detail: { en: 'Build proofs of implication, conjunction, disjunction and negation.', ja: '含意、論理積、論理和、否定を証明する。' } },
  { en: 'Equality and tactics', ja: '等式と証明タクティク', level: 'beginner', detail: { en: 'Transform goals using equality, rewriting and automation.', ja: '書き換え、補題、証明自動化を活用する。' } },
  { en: 'Quantifiers, sets and relations', ja: '量化子・集合・関係', level: 'intermediate', detail: { en: 'Reason about quantified properties, sets and functions.', ja: '量化された性質、集合、関数を扱う。' } },
  { en: 'Mathematical induction', ja: '数学的帰納法', level: 'intermediate', detail: { en: 'Prove properties of natural numbers and recursive data.', ja: '自然数と再帰的データの性質を証明する。' } },
  { en: 'Type systems and dependent types', ja: '型システム・依存型', level: 'intermediate', detail: { en: 'Use types to encode and preserve domain invariants.', ja: '型でドメインの不変条件を表現し維持する。' } },
  { en: 'Algorithm correctness', ja: 'アルゴリズムの正しさ', level: 'advanced', detail: { en: 'Prove that list operations and algorithms meet their specifications.', ja: 'リスト操作やアルゴリズムが仕様を満たすことを証明する。' } },
  { en: 'State machines and formal verification', ja: '状態遷移と形式検証', level: 'advanced', detail: { en: 'Establish invariants of transition systems.', ja: '状態遷移システムの不変条件を証明する。' } },
  { en: 'Software engineering verification', ja: '実務システムの形式検証', level: 'applied', detail: { en: 'Model authorization, retries, deployment and business constraints.', ja: '認可、再試行、デプロイ、業務制約をモデル化する。' } },
];
export const levelLabel = {
  en: { intro: 'Introductory', beginner: 'Beginner', intermediate: 'Intermediate', advanced: 'Advanced', applied: 'Applied' },
  ja: { intro: '入門', beginner: '初級', intermediate: '中級', advanced: '上級', applied: '実践' },
};
export const pad = (n, length=2) => String(n).padStart(length, '0');
export const base = '/lean-100-knocks';

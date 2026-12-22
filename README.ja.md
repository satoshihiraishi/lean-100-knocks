# Lean 4 100本ノック

**[日本語サイト](https://satoshihiraishi.github.io/lean-100-knocks/ja/) · [English course](https://satoshihiraishi.github.io/lean-100-knocks/en/) · [English README](README.md)**

Lean 4 を使い、関数型プログラミングから定理証明、ソフトウェアの形式検証までを100問で段階的に学ぶ教材です。全問に日本語・英語の問題文、開始コード、ヒント、模範解答、解説を用意します。Lean ソースは日英共通です。

## カリキュラム

| 問題 | 章 | 学ぶこと |
|---|---|---|
| 001〜010 | 基本構文 | 値、型、関数、パターンマッチ |
| 011〜020 | 関数型プログラミング | 再帰、高階関数、構造体 |
| 021〜030 | 命題論理 | 含意、論理積、論理和、否定 |
| 031〜040 | 等式と証明タクティク | 書き換え、簡約、場合分け、自動証明 |
| 041〜050 | 量化子・集合・関係 | 全称・存在量化、反例 |
| 051〜060 | 数学的帰納法 | 自然数、リスト、木、停止性 |
| 061〜070 | 型と依存型 | 帰納型、部分型、安全な添字 |
| 071〜080 | アルゴリズム | 関数の正しさと不変条件 |
| 081〜090 | 状態遷移と形式検証 | 状態機械、安全性、進行 |
| 091〜100 | ソフトウェアエンジニアリング | RBAC、Zero Trust、冪等性、可用性、在庫、イベント再生 |

## ローカルで解く

[公式の Lean インストールガイド](https://lean-lang.org/install/) に従い、Lean 4 の VS Code 拡張を入れてください。`lean-toolchain` と `lakefile.toml` で Lean と Mathlib のバージョンを固定しています。

```bash
git clone https://github.com/satoshihiraishi/lean-100-knocks.git
cd lean-100-knocks
lake exe cache get Mathlib.Tactic.Ring Mathlib.Data.Set.Basic
lake env lean exercises/Knock001.lean
# 模範解答の確認
lake env lean solutions/Knock001.lean
```

問題ファイルの `sorry` は意図的な穴で、未証明を示す警告です。公理を追加するのではなく、チェック済みのコード・証明に置き換えてください。VS Code ではリポジトリ全体をフォルダとして開きます。

```bash
# JSONと共通Leanファイルの整合性を確認
python3 scripts/materialize.py --check
# 教材から問題・解答ファイルを再生成
python3 scripts/materialize.py
# 模範解答をコンパイル
python3 scripts/check_lean.py -j 2
# サイトをローカルで確認（Node 22.12以上）
cd website
npm ci
npm run dev
```

Webの進捗はブラウザ内に保存されます。自動採点サービスやブラウザ内Lean実行環境ではないため、実際の証明はローカルのLeanでチェックしてください。

## 形式検証の限界

後半の問題は意図的に小さなモデルを定義します。定理はモデルと仮定の範囲で成立するものであり、実際のKubernetes、ネットワーク、データベースや外部実装の正しさを自動的に保証するわけではありません。特に活性・可用性の性質には、状態遷移、障害、スケジューリングなどに関する適切な仮定が必要です。

## コントリビュート

問題や改善案はGitHub Issue、修正はPull Requestで歓迎します。`content/` の日英ソースを変更し、`scripts/materialize.py` で共通Leanファイルを再生成してください。サイトも同じソースからビルドします。日英の内容をそろえ、解答のコンパイルを確認してください。

MIT License。参考：[Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/) と [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/)。

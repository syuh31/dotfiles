---
name: cc-setting
description: Claude Code の設定（settings.json）を変更し、実際に効いているかを検証する
user-invocable: true
---

# /cc-setting

設定変更と「その設定が本当に効いているか」の検証をセットで行う。**編集手順は組み込みの `update-config` スキルに委ねる。** このスキルの主眼は検証にある。

## 停止条件

**対照が取れたら、そこで報告して終わる。** さらにツールを呼ぶなら、その前に「まだ決着していないのは何か」を1行書く。書けないなら呼ばない。

静的解析で「動くはず」を積み上げてから実行で確かめる順序は禁止。逆である。

## 1. 編集

`update-config` に従う。スコープだけ先に決める。

| スコープ | ファイル | 共有範囲 |
|---|---|---|
| user | `~/.claude/settings.json` | 自分の全プロジェクト |
| project | `.claude/settings.json` | リポジトリで共有する運用ならコミットが必要 |
| local | `.claude/settings.local.json` | 自分のみ（通常 gitignore） |

`.claude/` 自体を gitignore しているプロジェクトでは project と local に差がないので、確認してから選ぶ。

## 2. 検証 — 経路を選ぶ

**その設定に外から観測できる挙動があるか** で分岐する。

### A. 挙動がある（auto-memory / hooks / permissions / 出力形式 など）

`claude -p` を設定あり・なしで2回回して対照を取る。無効化用の環境変数があればそれを対照に使う。

```bash
claude -p "<挙動が現れるプロンプト>"
CLAUDE_CODE_<FLAG>=0 claude -p "<同じプロンプト>"
```

差が出れば決着。マージ結果を実行しているので、**競合スコープ・環境変数の確認は不要**。→ 4 へ。

### B. 挙動が外に出ない（表示設定・内部デフォルト値 など）

まず実体パスを解決する。インストール形態（Homebrew Cask / npm / 公式インストーラ）で場所が変わるため、**パスをハードコードしない**。

```bash
CLAUDE_BIN=$(readlink -f "$(command -v claude)")
```

`readlink -f` が使えない環境では `ls -l "$(command -v claude)"` でリンク先を目視してたどる。実体が何かは `file "$CLAUDE_BIN"` で確認する。

#### B-1. 実体がネイティブバイナリの場合

**窓付き grep を1回だけ**打つ。

```bash
LC_ALL=C grep -a -o -E '.{200}<KEY>.{200}' "$CLAUDE_BIN"
```

**窓幅は片側 200 文字まで。** `.{600}` 等に広げると 100MB 超のバイナリで正規表現のバックトラックが爆発し、120秒でタイムアウトする。足りないときは窓を広げず、出力に現れた識別子を新しいアンカーにして**前方固定**で引き直す（`grep -a -o -E 'function Ke\(\).{0,400}'`）。前方固定なら同じバイナリでも高速に返る。

#### B-2. 実体が JS（npm 版の `cli.js`）の場合

テキストなので `-a` は不要で、サイズも桁違いに小さいため窓を広げてよい。

```bash
grep -o -E '.{400}<KEY>.{400}' "$CLAUDE_BIN"
```

#### 読み取るもの

この1回の出力から通常は次の3点が読める。揃ったら**止める**。

1. **スキーマ定義** — `<KEY>: H().optional().describe("...")` があればキーは実在
2. **解決ロジック** — `let n=Ke(); if(n.<KEY>!==void 0) return n.<KEY>; return <default>`。`Ke()` は `zS().settings` = **マージ済み設定**。ここを読んでいれば project スコープの値も効く
3. **環境変数の上書き** — 同じ関数内の `process.env.CLAUDE_CODE_*` 分岐

識別子（`Ke` / `zS` など）はビルドごとに変わるミニファイ名なので、**自分の出力に現れた名前を使う**。上記は一例にすぎない。定義まで追うのは、2 がマージ済み設定を読むか判断できなかった場合だけ。

## 3. 競合の確認（結果が想定と違ったときだけ）

マージは後勝ち（`user → project → local`）。別枠で `flagSettings` / `policySettings`（管理者ポリシー）が入る。1コマンドで済ませる。

```bash
grep -n '<KEY>' ~/.claude/settings.json .claude/settings.json .claude/settings.local.json ~/.claude/policy-limits.json ~/.claude/remote-settings.json
```

存在しないファイルは `No such file` が出るだけなので、そのまま無視してよい。

## 4. 報告

- 採用される値と、その根拠（対照の差分、またはスキーマ定義の引用）
- project スコープに書いた場合、**未コミットならその旨**（他メンバーには効かない）

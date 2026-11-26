# formal-first-diabetes-regression-6

研究の工程を表す言葉を、検証できる条件で定義し、その言葉でメインの claim を書く試行。実験の前に、Lean で宣言する。

研究の指示: Efron らの糖尿病データセットに線形回帰モデルを当てはめ，テストデータに対する MSE が 3400 を下回るかを調べる

```
C01（メインの claim）: C03〜C10 がすべて成り立ち、検証される MSE < 3400
├─ L01 共通の補題（対象の commit） ─ R01〜R03
├─ C03 データセット X をダウンロードする ─ L01、R04〜R09
├─ C04 データセット X を、関数 F で読み込む ─ L01、R10〜R17
├─ C05 データセット X を、関数 F で分割する ─ L01、R18〜R29
├─ C06 モデル M を、データ D で、関数 F で学習する ─ L01、R30〜R36
├─ C07 モデル M で、データ D を、関数 F で推論する ─ L01、R37〜R43
├─ C08 予測値 P と正解 Y から、評価指標を、関数 F で計算する ─ L01、R44〜R51
├─ C09 計算環境 E を使用する ─ L01、R52〜R61
└─ C10 コードと依存ライブラリ K を使用する ─ L01、R62〜R66
```

- 宣言は、値の定義（`C03.value`、`C06.model` など）。真偽を持たない
- 工程を表す言葉（`DownloadsDataset` など）は、変数つきの定義。その工程の「検証するもの」（R）がすべて真であること、と定義する
  - 単位は、1 つのデータセット、1 回の呼び出し
  - 変数には、宣言の値か、前の工程で検証される値が入る（学習の D には、分割で検証される訓練データが入る）
- C は、その言葉に値を入れた命題。R が 1 つでも偽なら、C は偽になる
- メインの claim（C01）は、C03〜C10 と、MSE の比較の「かつ」
- R は 3 種類
  - Lean が、検証される値と宣言を比べて決めるもの
  - 公理に置くもの: artifact に記録された値が実際の実験のものであること（AIRAS の仕組み）、検証される値が artifact から読み取った値であること
  - 検証器が無いので公理に置くもの（検証不能）: 「関数は、信頼できる」、実験のプロセスの中で記録した値、など
- 説明の文は、Lean の式が言っていることだけを書く。「宣言したデータセットは、Efron らの糖尿病データセットである」は、R04 に公理として置いた
- ツリーの各行は、定義する言葉（変数のまま）。C は、それに値を入れたもの
- L01（共通の補題）は、R01〜R03 の「かつ」（commit についての 3 つ）。どの C にも入る

## 結果

本番は 1 回実行した（[実験の run](https://github.com/auto-res2/formal-first-diabetes-regression-6/actions/runs/45880835338)、[検証の run](https://github.com/auto-res2/formal-first-diabetes-regression-6/actions/runs/45880892944)）。

- `main_claim`: C01 は偽。検証される MSE は 3424.26 で、3400 を下回らない。この判定は、公理に依存しない
- C03〜C10 は、すべて真。どれも、公理（AIRAS の仕組み、artifact からの読み取り）と、検証不能として置いた公理に依存する
- 76 claims: 真 45、偽 1、公理 17、検証不能 13
- 検証される値は [`formal/lean/Values.lean`](formal/lean/Values.lean)、各 claim の判定の定理は [`formal/lean/Theorems.lean`](formal/lean/Theorems.lean)。どちらも検証の run が生成したもの
- 論文: [`report/report.pdf`](report/report.pdf)（文は、claims の説明の文と、検証の結果から、[`formal/write_report.py`](formal/write_report.py) が機械的に作る）

## 置いてあるもの

- スキーマ: [`formal/claims.json`](formal/claims.json)（共通の記号、宣言、claims の形式化、値の取り方。検証の結果もここに書く）
  - claim 1 つが Lean の命題 1 つで、命題の名前が claim の ID
  - `formal/lean/Spec.lean` は、ここから生成する（commit しない）
- 実験コード: [`src/run_experiment.py`](src/run_experiment.py)（記録を取る処理は持たない）
- artifact への記録: 実験コードの外で行う
  - [`formal/cli.py`](formal/cli.py) の `execute`: データのダウンロード、計算機の計測、実行中のプロセスの計測、言語と依存ライブラリの版の記録（実験のプロセスの外）
  - [`formal/observe/sitecustomize.py`](formal/observe/sitecustomize.py): 宣言された関数の呼び出し（引数、渡されたデータのチェックサム、返した値）の記録（実験のプロセスの中）
- 実行の設定: [`formal/execution.json`](formal/execution.json)
- artifact からの読み取り: [`formal/verifiers.py`](formal/verifiers.py)（artifact の digest を照合し、決められた場所から値を読む）
- 判定: [`formal/parse_claims.py`](formal/parse_claims.py)（読んだ値を Lean の値に直し、claim ごとに、真の定理と偽の定理のどちらが通るかを見る）

## 手順

1. 実行に関するものを commit する（実験コード、依存の固定、実行の設定、記録の処理）
2. その commit を指定して、claims を宣言する
3. GitHub Actions の `run_experiment` で実験を実行する（`sanity` は合成データでの試運転、`full` は本番）
4. GitHub Actions の `verify_claims` で、artifact から値を読み、Lean で判定する

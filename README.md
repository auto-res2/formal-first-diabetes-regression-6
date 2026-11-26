# formal-first-diabetes-regression-6

研究の工程を表す言葉を、検証できる条件で定義し、その言葉でメインの claim を書く試行。実験の前に、Lean で宣言する。

研究の指示: Efron らの糖尿病データセットに線形回帰モデルを当てはめ，テストデータに対する MSE が 3400 を下回るかを調べる

```
C01（メインの claim）: C03〜C10 がすべて成り立ち、検証される MSE < 3400
├─ L01 共通の補題（対象の commit）        ─ R01〜R03
├─ C03 データセット X をダウンロードする    ─ L01、R04〜R10
├─ C04 データセット X を、関数 F で読み込む  ─ L01、R11〜R19
├─ C05 データセット X を、関数 F で分割する  ─ L01、R20〜R32
├─ C06 関数 F で学習する                    ─ L01、R33〜R38
├─ C07 関数 F で推論する                    ─ L01、R39〜R45
├─ C08 評価指標を、関数 F で計算する         ─ L01、R46〜R53
├─ C09 計算環境 E を使用する                ─ L01、R54〜R63
└─ C10 コードと依存ライブラリ K を使用する   ─ L01、R64〜R68
```

- 宣言は、値の定義（`C03.value` など）。真偽を持たない
- 工程を表す言葉（`DownloadsDatasets` など）は、変数つきの定義。その工程の「検証するもの」（R）がすべて真であること、と定義する
- C は、その言葉に宣言の値を入れた命題。R が 1 つでも偽なら、C は偽になる
- メインの claim（C01）は、C03〜C10 と、MSE の比較の「かつ」
- R は 3 種類
  - Lean が、検証される値と宣言を比べて決めるもの
  - 公理に置くもの: artifact に記録された値が実際の実験のものであること（AIRAS の仕組み）、検証される値が artifact から読み取った値であること
  - 検証器が無いので公理に置くもの（検証不能）: 「関数は、信頼できる」、実験のプロセスの中で記録した値、など
- 説明の文は、Lean の式が言っていることだけを書く。「宣言したデータセットは、Efron らの糖尿病データセットである」は、R04 に公理として置いた
- ツリーの各行は、定義する言葉（変数のまま）。C は、それに宣言の値を入れたもの
- L01（共通の補題）は、どの C にも入る。artifact が、対象の commit から生み出されたものであること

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

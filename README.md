# robosys2026

## datecalcアプリ
![test](https://github.com/Kazu-SKCobalt/robosys2026/actions/workflows/test.yml/badge.svg)

- このアプリはYYYY-MM-DDの形式で入力された日付に関する情報を調べたり計算することができるアプリです。
  - 以下の4つの機能を使用できます。

    - 日付からその日の曜日を調べる
    - 指定した日数、日付を進めたり戻したあとの日付を調べる
    - 二つの日付の日数差を調べる
    - 西暦の日付を和暦に変換する

## ダウンロード・インストール

- GitHubからリポジトリをダウンロードします。

```bash
$ git clone https://github.com/Kazu-SKCobalt/robosys2026.git
$ cd robosys2026
$ chmod +x datecalc
```

## 使用方法
- ./datecalc <command> YYYY-MM-DD のような形で実行する。
  commandはそれぞれ

  - 曜日を調べる -- weekday
      実行例
      ```bash
      $./datecalc weekday 2026-12-20
      ```

      実行結果
      ```bash
      Sunday
      ```

  - 日付を進める -- add
    　実行例
      ```bash
      $./datecalc add 2026-12-20 3
      ```

      実行結果
      ```bash
      2026-12-23
      ```

  - 日数差を調べる -- diff
    　実行例
      ```bash
      $./datecalc diff 2026-12-20 2027-1-20
      ```

      実行結果
      ```bash
      31
      ```

  - 和暦に変換　--　wareki
      実行例
      ```bash
      $./datecalc wareki 2026-12-20
      ```

      実行結果
      ```bash
      令和8年12月20日
      ```


## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kazuya Sawazaki
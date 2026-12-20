# robosys2026

## datecalcアプリ
![test](https://github.com/Kazu-SKCobalt/robosys2026/actions/workflows/test.yml/badge.svg)

- このアプリはYYYY-MM-DDの形式で入力された日付に関する情報を調べたり計算することができるアプリです。
  - 以下の4つの機能を使用できます。

    - 日付からその日の曜日を調べる
    - 指定した日数、日付を進めたり戻したあとの日付を調べる
    - 二つの日付の日数差（絶対値）を調べる
    - 西暦の日付を和暦に変換する(明治~令和のみ対応)

## ダウンロード・インストール

- GitHubからリポジトリをダウンロードします。

```bash
$ git clone https://github.com/Kazu-SKCobalt/robosys2026.git
$ cd robosys2026
$ chmod +x datecalc
```

## 使用方法
- 以下の形で実行する
    `$ ./datecalc <command> YYYY-MM-DD` 
    commandはそれぞれ

    - **曜日を調べる(weekday)**
      
        ```bash
        $ ./datecalc weekday YYYY-MM-DD
        ```

        実行例：

        ```bash
        $ ./datecalc weekday 2026-12-20
        Sunday
        ```

    - **日付を進める(add)**
         
        ```bash
        $ ./datecalc add YYYY-MM-DD 日数
        ```

      　実行例：

        ```bash
        $ ./datecalc add 2026-12-20 3
        2026-12-23
        ```

    - **日数差を調べる(diff)**

        ```bash
        $ ./datecalc diff YYYY-MM-DD YYYY-MM-DD
        ```
    
      　実行例：

        ```bash
        $ ./datecalc diff 2026-12-20 2027-01-20
        31
        ```

    - **和暦に変換(wareki)**

        ```bash
        $ ./datecalc wareki YYYY-MM-DD
        ```
        
        実行例：

        ```bash
        $ ./datecalc wareki 2026-12-20
        令和8年12月20日
        ```

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS

## 参考文献
- `test.bash` の作成にあたり、ロボットシステム学第5回講義資料のテストスクリプトの構成や書き方を参考にしました。
- 参考資料：https://github.com/tarolab-cit/lectures/blob/main/robosys2026/lecture05.md

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kazuya Sawazaki

## AIの利用
- プログラム含む各種添削においてchatGPTを使用
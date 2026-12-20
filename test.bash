
#!/bin/bash
# SPDX-FileCopyrightText: 2026 Kazuya Sawazaki
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo ${1}行目のテスト失敗 >&2
        res=1
}

res=0


out=$(./datecalc weekday 2026-12-20)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = Sunday ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20 3)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 2026-12-23 ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20 -3)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 2026-12-17 ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20 0)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 2026-12-20 ] || ng "$LINENO"

out=$(./datecalc diff 2026-12-20 2026-12-25)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 5 ]  || ng "$LINENO"

out=$(./datecalc wareki 2026-12-20)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 令和8年12月20日 ] || ng "$LINENO"

out=$(./datecalc wareki 2019-05-01)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 令和元年5月1日 ] || ng "$LINENO"

out=$(./datecalc wareki 2019-04-30)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 平成31年4月30日 ] || ng "$LINENO"

out=$(./datecalc wareki 1989-01-08)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 平成元年1月8日 ] || ng "$LINENO"

out=$(./datecalc wareki 1926-12-25)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 昭和元年12月25日 ] || ng "$LINENO"

out=$(./datecalc wareki 1912-07-30)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 大正元年7月30日 ] || ng "$LINENO"

out=$(./datecalc wareki 1868-01-25)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 明治元年1月25日 ] || ng "$LINENO"

#エラー判定
out=$(./datecalc weekday 2026-02-30)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc weekday 2026-12)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc weekday)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc weekday 2026-12-20 hello)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20 1.5)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc add 2026-12-20 hello)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc diff 2026-02-30 2026-12-20)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc diff 2026-12-20)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc diff 2026-12-20 2026-12-25 hello)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc hello 2026-12-20)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc wareki 1868-01-24)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc wareki 2026-02-30)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc wareki)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(./datecalc wareki 2026-12-20 hello)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res

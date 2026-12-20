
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

[ "${res}" = 0 ] && echo OK
exit $res

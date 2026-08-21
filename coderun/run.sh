#!/usr/bin/env bash
# Компиляция solution.cpp в папке задачи + прогон тестов tests/NN.in против tests/NN.out.
#
#   bash run.sh easy/rocks-and-jewels          # собрать и прогнать все тесты
#   bash run.sh easy/rocks-and-jewels -i       # интерактивный запуск (ввод с клавиатуры)
#   bash run.sh easy/rocks-and-jewels -q       # только компиляция
#
# Одна задача — одна папка: statement.md + solution.cpp + tests/NN.in|NN.out.

set -u
RED=$'\033[31m'; GREEN=$'\033[32m'; YELLOW=$'\033[33m'; DIM=$'\033[2m'; OFF=$'\033[0m'

if [[ $# -lt 1 ]]; then
    echo "usage: $0 <пак>/<задача> [-i|-q]" >&2; exit 2
fi

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ARG="${1%/}"
DIR="$HERE/$ARG"
[[ -d "$DIR" ]] || DIR="$ARG"                       # допускаем абсолютный/относительный путь
if [[ ! -d "$DIR" ]]; then echo "${RED}нет папки задачи: $ARG${OFF}" >&2; exit 2; fi

SRC="$DIR/solution.cpp"
if [[ ! -f "$SRC" ]]; then echo "${RED}нет $SRC${OFF}" >&2; exit 2; fi
MODE="${2:-}"

BIN="$DIR/.build/solution"
mkdir -p "$DIR/.build"

FLAGS=(
    -std=c++17 -O1 -g
    -Wall -Wextra -Wshadow -Wconversion -Wno-sign-conversion -Wpedantic
    -fsanitize=address,undefined -fno-omit-frame-pointer
    -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_DEBUG
)

echo "${DIM}clang++ ${FLAGS[*]} solution.cpp${OFF}"
if ! clang++ "${FLAGS[@]}" "$SRC" -o "$BIN"; then
    echo "${RED}✗ не компилируется${OFF}"; exit 1
fi
echo "${GREEN}✓ скомпилировалось${OFF}"
[[ "$MODE" == "-q" ]] && exit 0

if [[ "$MODE" == "-i" ]]; then
    echo "${YELLOW}--- интерактивно (Ctrl-D для конца) ---${OFF}"; "$BIN"; exit $?
fi

shopt -s nullglob
TESTS=("$DIR"/tests/*.in)
shopt -u nullglob
if [[ ${#TESTS[@]} -eq 0 ]]; then
    echo "${YELLOW}тестов нет (см. tests/NOTE.md) — запускаю интерактивно${OFF}"; "$BIN"; exit $?
fi

PASS=0; FAIL=0
for t in "${TESTS[@]}"; do
    name="$(basename "$t")"; exp="${t%.in}.out"
    actual="$("$BIN" < "$t" 2>"$DIR/.build/stderr.txt")"; code=$?
    if [[ $code -ne 0 ]]; then
        echo "${RED}✗ $name — упало, код $code${OFF}"; sed 's/^/    /' "$DIR/.build/stderr.txt"
        FAIL=$((FAIL+1)); continue
    fi
    if [[ -s "$DIR/.build/stderr.txt" ]]; then
        echo "${YELLOW}⚠ $name — санитайзер:${OFF}"; sed 's/^/    /' "$DIR/.build/stderr.txt"
    fi
    if [[ -f "$exp" ]]; then
        if diff -q <(printf '%s\n' "$actual") <(cat "$exp") >/dev/null 2>&1; then
            echo "${GREEN}✓ $name${OFF}"; PASS=$((PASS+1))
        else
            echo "${RED}✗ $name${OFF}"
            echo "    ${DIM}ожидалось:${OFF} $(tr '\n' '|' < "$exp")"
            echo "    ${DIM}получено: ${OFF} $(printf '%s' "$actual" | tr '\n' '|')"
            FAIL=$((FAIL+1))
        fi
    fi
done
echo; echo "итого: ${GREEN}${PASS} ok${OFF}, ${RED}${FAIL} fail${OFF}"
[[ $FAIL -eq 0 ]]

# tests/TestCase.sh - a tiny Pest, with more emoji.
#
# Requests go straight through `build/🏁 call`, so the tests need no
# web server and no socket. The same binary, just without the waiting.

PASSED=0
FAILED=0
T0=$(date +%s%N)
RESPONSE_STATUS=""
RESPONSE_HEADERS=""
RESPONSE_BODY=""
CURRENT_TEST=""
CURRENT_OK=1

_request() {  # _request METHOD URI [BODY]
    local raw
    raw="$(./build/🏁 call "$1" "$2" "${3:-}" | tr -d '\r')"
    RESPONSE_HEADERS="$(printf '%s\n' "$raw" | sed '/^$/q')"
    RESPONSE_BODY="$(printf '%s\n' "$raw" | sed '1,/^$/d')"
    RESPONSE_STATUS="$(printf '%s\n' "$RESPONSE_HEADERS" | sed -n '1s/^HTTP\/1.1 \([0-9]*\).*/\1/p')"
}

get()  { _request GET "$1"; }
post() { _request POST "$1" "$2"; }

it() {
    _finish_test
    CURRENT_TEST="$1"
    CURRENT_OK=1
}

_fail() {
    if [ $CURRENT_OK -eq 1 ]; then
        CURRENT_OK=0
        printf "  ${R}😭${N} %s\n" "$CURRENT_TEST"
    fi
    printf "      ${R}%s${N}\n" "$1"
}

_finish_test() {
    [ -z "$CURRENT_TEST" ] && return 0
    if [ $CURRENT_OK -eq 1 ]; then
        PASSED=$((PASSED + 1))
        printf "  ${G}😁${N} %s\n" "$CURRENT_TEST"
    else
        FAILED=$((FAILED + 1))
    fi
    CURRENT_TEST=""
}

assert_status() {
    [ "$RESPONSE_STATUS" = "$1" ] || _fail "Expected status $1, got ${RESPONSE_STATUS:-nothing}."
}

assert_see() {
    printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1" || _fail "Expected to see [$1]."
}

assert_dont_see() {
    printf '%s' "$RESPONSE_BODY" | grep -qF -- "$1" && _fail "Did not expect to see [$1]." || true
}

assert_header() {
    printf '%s' "$RESPONSE_HEADERS" | grep -qF -- "$1" || _fail "Expected header [$1]."
}

test_summary() {
    _finish_test
    local ms=$(( ($(date +%s%N) - T0) / 1000000 ))
    echo
    if [ $FAILED -gt 0 ]; then
        printf "  ${B}Tests:${N}    ${R}%d failed${N}, ${G}%d passed${N} 😭\n" "$FAILED" "$PASSED"
    else
        printf "  ${B}Tests:${N}    ${G}%d passed${N} 😁\n" "$PASSED"
    fi
    printf "  ${B}Duration:${N} %sms\n\n" "$ms"
    [ $FAILED -eq 0 ]
}

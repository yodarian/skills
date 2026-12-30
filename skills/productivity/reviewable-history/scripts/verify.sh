#!/usr/bin/env bash
# Verifies the checked-out commit: cs-fixer must change nothing, phpstan, phpunit (no coverage).
# Usage: verify.sh [phpunit path]   (default: whole suite)
cd "$(git rev-parse --show-toplevel)" || exit 1
echo "== $(git log --oneline -1 | cat)"
status=0

make cs-fixer >/tmp/verify-csf.log 2>&1
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
    echo "cs-fixer: CHANGED FILES"; git status --short --untracked-files=no; status=1
else
    echo "cs-fixer: clean"
fi

if make phpstan >/tmp/verify-phpstan.log 2>&1; then
    echo "phpstan: OK"
else
    echo "phpstan: FAILED (see /tmp/verify-phpstan.log)"; grep -vE "^\s*$|▓|░" /tmp/verify-phpstan.log | tail -30; status=1
fi

if make phpunit ARGS="--no-coverage $*" >/tmp/verify-phpunit.log 2>&1; then
    grep -E "^(OK|Tests:)" /tmp/verify-phpunit.log
else
    echo "phpunit: FAILED (see /tmp/verify-phpunit.log)"; grep -E "^[0-9]+\) " -A8 /tmp/verify-phpunit.log | head -60; status=1
fi

exit $status

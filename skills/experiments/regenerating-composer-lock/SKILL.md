---
name: regenerating-composer-lock
description: "Regenerate composer.lock from the base branch plus this branch's composer.json changes. Use when composer.lock conflicts in a rebase/merge, or after editing composer.json requirements."
---

# Regenerating composer.lock

`composer.lock` is never merged by hand. It is rebuilt: the base branch's lock, plus a **partial update** of exactly the packages this branch changed in `composer.json`. Every other locked version stays identical to the base.

1. **Resolve `composer.json` first.** In a rebase/merge conflict, merge its hunks like any other file (keep both sides' requirements). Leave `composer.lock` as is; the script overwrites it.

   Done when `git ls-files --unmerged composer.json` prints nothing.

2. **Run the script** from the repo root:

   ```bash
   .agents/skills/regenerating-composer-lock/scripts/regenerate-lock.sh [base-ref]
   ```

   `base-ref` defaults to `origin/develop`; pass the parent branch when the branch is stacked. The script resets the lock to the merge-base, diffs `require`/`require-dev` against it, and calls `../infrastructure/environments/dev/scripts/composer.sh titan update <changed packages> --with-dependencies` (`INFRA_DIR` overrides the infrastructure path). It needs a running `ssh-agent` (`SSH_AUTH_SOCK`) for the private Wertgarantie packages.

   Done when the script exits 0.

3. **Check the result.** The script ends by listing every package whose locked version differs from the base. Each line must trace back to a `composer.json` change on this branch or a dependency it pulled in. An unrelated upgrade means a constraint was edited by accident; fix `composer.json` and rerun.

4. **Stage the lock** (`git add composer.lock`) and continue the rebase/merge, or commit it alongside the `composer.json` change.

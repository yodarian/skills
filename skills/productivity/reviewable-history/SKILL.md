---
name: reviewable-history
description: Rewrite the current branch's commits into small, reviewable slices before handing it to code review.
argument-hint: "Optional: base branch or commit, preferred strategy"
disable-model-invocation: true
---

# Reviewable history

Rewrite the commits of the current branch into **slices**: small commits that each tell one reviewable change, build and pass on their own, and together end in exactly the code the branch has now. A reviewer reads the history top-down and never sees a name, file, or structure that a later commit throws away.

The **invariant**: the final tree is byte-identical to the branch before the rewrite. Every step protects it.

## 1. Scope

1. Find the **base**: the commit the branch actually starts from. A feature branch is often stacked on another feature branch, not on `develop`. For the oldest candidate commits, run `git branch -a --contains <sha>`. The base is the tip of the newest commit that also sits on another branch.
2. List `git log --oneline --reverse <base>..HEAD`. Only these commits are rewritten.
3. Note whether the branch is already pushed; a pushed branch will need `git push --force-with-lease` later.

Done when the base SHA, the commit list, and the push state are named.

## 2. Secure

1. Tag the current tip: `git tag backup/<ticket>-before-history-cleanup HEAD`.
2. Record `git status --short` verbatim, then stash only the tracked changes and odd index states (for example `AD`): `git stash push -m "pre-history-cleanup" -- <paths>`. Leave untracked files in place; checkouts do not touch them unless the paths collide.

Done when the backup tag exists and `git status --short --untracked-files=no` is empty.

## 3. Inventory

Read `git log --reverse --stat <base>..HEAD` and give every commit one fate:

- **keep**: already a clean slice; cherry-pick it unchanged.
- **fold**: churn that belongs in an earlier commit: renames, review fixes, `wip`, tests written later, structures introduced and then removed. Fold it into the commit that introduced the code.
- **extract**: a mixed commit hides an independent slice, such as a pure file move or a refactor of pre-existing code. Give that slice its own commit.

Hunt the churn explicitly: files created and later deleted, names changed later, the same file touched by many commits.

Done when every commit has a fate and the target commit list is drafted with a message per commit.

## 4. Agree on a strategy

Present the draft target list and ask the user to choose:

- **A, cleanup**: keep the existing layering (domain → use case → adapter → UI) and fold the churn into it. Low risk, because each file lands mostly in its final state.
- **B, vertical slices**: rebuild per feature, each commit going end-to-end through all layers. This needs newly written intermediate states that never existed, so it costs more effort and risk.

Also ask whether each commit should be verified individually; the default is yes. Do not start building until the user has answered.

## 5. Build

Build on a temporary branch in the **main worktree**. `make` runs the checks in Docker against this directory, so a separate `git worktree` cannot be verified.

1. `git switch -c rewrite/<ticket> <base>`.
2. Create the commits in target order:
   - **keep**: `git cherry-pick <sha>`.
   - **final-state commits**: `git checkout <backup-tag> -- <paths>` for exactly the files of this slice, then `git rm` the files the slice deletes.
   - **moved commits** (a later change placed earlier): `git cherry-pick -n <sha>`, then resolve the conflicts by hand down to this slice's scope.
   - **intermediate states**: only where a later slice still changes a file. Take the file from the last original commit before that change (`git checkout <sha> -- <path>`), then strip whatever the later slice introduces.
3. Commit messages:
   - Reuse the original message and author with `git commit -C $(git rev-parse <sha>)`. Use the full SHA, because short SHAs can be ambiguous.
   - New commits get a conventional message with the ticket scope, plus the `Co-authored-by` trailer.

Done when the last target commit exists.

## 6. Verify each commit

Run [`scripts/verify.sh`](scripts/verify.sh) after every commit, passing the test path that covers the commit. It runs cs-fixer (which must change nothing), phpstan, and phpunit without coverage. For commits created via cherry-pick, check them afterwards with `git checkout -q <sha>`, then return to the branch.

- A commit goes **red** → fix it inside that commit (`git commit --amend`) before building the next one. Example: plugin code is held to stricter phpstan rules than root code, so a moved file can need extra `@throws` tags.
- A commit has no tests for its scope yet → run the suite that does cover it.

Done when every commit is green.

## 7. Land

1. `git diff --stat <backup-tag> HEAD` must print nothing; this checks the invariant.
2. Point the branch at the result and drop the temporary branch:
   `git branch -f <branch> rewrite/<ticket> && git switch <branch> && git branch -D rewrite/<ticket>`.
3. `git stash pop`, then compare against the status recorded in step 2 and restore any state the pop changed. For example, a popped `AD` file reappears in the worktree; delete it to restore `AD`.
4. Leave the push to the user.

Report:

- a table of the new commits;
- the backup tag;
- the push command `git push --force-with-lease`;
- the largest commit and why it stays that size;
- the commands to verify manually, with the real backup tag and base filled in. Print them in a code block, and only for this rewrite's backup tag:

```bash
git diff --stat <backup-tag> HEAD                                  # no output = identical
git diff --quiet <backup-tag> HEAD && echo IDENTICAL
git rev-parse <backup-tag>^{tree} HEAD^{tree}                      # hashes must match
git log --oneline <base>..<backup-tag>                             # old history
git log --oneline <base>..HEAD                                     # new history
```

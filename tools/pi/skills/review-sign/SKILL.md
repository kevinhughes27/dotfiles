---
name: review-sign
description: Summarize the agent's unsigned commits and give the host command to sign them and take authorship. Use when the user asks to review, sign, or claim commits.
---

# Review and sign commits

Only run this when the user asks; commits are unsigned as `pi.agent` until then.

## Find the range

The base is the most recent signed commit reachable from HEAD. A signed commit has a `gpgsig` header, which can be checked without gpg:

```sh
git rev-list HEAD | while read c; do
  git cat-file commit "$c" | grep -q '^gpgsig ' && { echo "$c"; break; }
done
```

The commits to review are `<base>..HEAD`.

If no signed commit exists (for example a new project built entirely by the agent), the whole history needs signing: use `--root` in place of `<base>`.

## Summarize

Check `git status` and call out any uncommitted changes separately; signing only covers commits.

Give the user:

- the commit range and commands to inspect it: `git log <base>..HEAD`, `git show <sha>`, and `git diff <base>..HEAD`; give the commands, do not paste the diff into chat
- a short summary of the commits grouped by theme, including notable decisions, risks, and anything still unverified
- the host command to sign the range and take authorship (author dates reset to now):

```sh
git rebase -i <base> --exec 'git commit --amend -S --no-edit --reset-author'
```

For a history with no signed commit, substitute `--root` for `<base>`.

# AGENTS.md

## Commits and pushes

This repo belongs to the private GitHub account (`andreaswwilson`), while the machine's
active `gh` account is a work account. Use `./scripts/gh` instead of `gh`; it runs as the
private account. `git push` needs the private account too:

```sh
git config --local --add credential.https://github.com.helper ''
git config --local --add credential.https://github.com.helper '!f() { GH_TOKEN="$(gh auth token --user andreaswwilson)" gh auth git-credential "$@"; }; f'
```

Leave the git identity alone. `.git/config` already pins `andreasw@gmail.com` for this
repo.

## Branching

Commit and push straight to `main`. No branch, no pull request.

## Displays

A monitor stays dark or kanshi misapplies a profile: read `.config/kanshi/README.md` first.

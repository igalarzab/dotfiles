gcd() {
  if (( $# != 1 )) || [[ -z $1 ]]; then
    print -u2 'Usage: gcd <branch>'
    return 2
  fi

  local worktree common_dir
  worktree=$(git branch --list --format='%(worktreepath)' -- "$1") || return
  common_dir=$(git rev-parse --git-common-dir) || return
  if [[ -z $worktree || ! -e "$worktree/.git" ||
        $(git -C "$worktree" symbolic-ref -q HEAD) != "refs/heads/$1" ||
        ! $common_dir -ef $(git -C "$worktree" rev-parse --path-format=absolute --git-common-dir) ]]; then
    print -ru2 -- "gcd: no active worktree for branch '$1'"
    return 1
  fi

  cd -- "$worktree"
}

_gcd() {
  (( CURRENT == 2 )) || return 1

  local branch worktree
  local -a branches
  while IFS=$'\t' read -r branch worktree; do
    [[ -n $worktree && -e "$worktree/.git" ]] && branches+=("$branch")
  done < <(git for-each-ref --format='%(refname:lstrip=2)%09%(worktreepath)' refs/heads 2>/dev/null)
  compadd -a branches
}

if (( $+functions[compdef] )); then
  compdef _gcd gcd
fi

function gd
    if gum confirm "Remove worktree and branch?"
        set -l cwd (pwd)
        set -l worktree (basename $cwd)

        # split on first `--`
        set -l root (string replace -r -- '--.*' '' $worktree)

        # Protect against accidentally nuking a non-worktree directory
        if test "$root" != "$worktree"
            set -l branch (git branch --show-current 2>/dev/null)
            builtin cd "../$root"; or return 1
            git worktree remove $cwd --force; or return 1
            if test -n "$branch"
                git branch -D $branch
            end
        end
    end
end

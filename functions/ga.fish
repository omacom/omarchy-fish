function ga
    if test -z "$argv[1]"
        echo "Usage: ga [branch name]"
        return 1
    end

    set -l branch $argv[1]
    set -l base (basename $PWD)
    # A slash would put the worktree in a folder of its own, where gd can't tell what it belongs to.
    set -l slug (string replace -a / - -- $branch)
    set -l wt_path "../$base--$slug"

    git worktree add -b $branch $wt_path; or return 1
    mise trust $wt_path
    cd $wt_path
end

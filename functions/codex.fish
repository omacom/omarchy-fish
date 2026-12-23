function codex --wraps codex --description 'Run codex as the selected Omarchy account'
    if command -q omarchy-agent-account-exec
        omarchy-agent-account-exec codex $argv
    else
        command codex $argv
    end
end

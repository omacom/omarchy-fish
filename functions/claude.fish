function claude --wraps=claude --description 'claude as the selected Omarchy account'
    if command -q omarchy-agent-account-exec
        omarchy-agent-account-exec claude $argv
    else
        command claude $argv
    end
end

function grok --wraps=grok --description 'grok as the selected Omarchy account'
    if command -q omarchy-agent-account-exec
        omarchy-agent-account-exec grok $argv
    else
        command grok $argv
    end
end

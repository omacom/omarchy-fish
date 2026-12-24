function eff --description 'Open fuzzy find result in editor'
  set -l file (ff)
  or return
  # Split Omarchy's command string, but keep Fish lists and editor paths with spaces intact.
  set -l editor $EDITOR
  if test (count $editor) -eq 1; and not type -q -- "$editor"
    set editor (string split -n ' ' -- $editor)
  end
  if not set -q editor[1]
    echo "EDITOR isn't set."
    return 1
  end
  $editor $file $argv
end

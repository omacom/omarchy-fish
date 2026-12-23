function eff --description 'Open fuzzy find result in editor'
  set -l file (ff)
  or return
  # Omarchy's EDITOR has an argument, which fish doesn't split off by itself.
  set -l editor (string split -n ' ' -- $EDITOR)
  if not set -q editor[1]
    echo "EDITOR isn't set."
    return 1
  end
  $editor $file $argv
end

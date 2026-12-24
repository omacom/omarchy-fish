source (status dirname)/../functions/eff.fish

function ff
  echo 'example file'
end

set -gx EDITOR 'echo --inline'
test "$(eff extra)" = '--inline example file extra'
or exit 1

set -gx EDITOR printf 'open %s'
test "$(eff)" = 'open example file'
or exit 1

function 'test editor'
  echo "opened $argv[1]"
end
set -gx EDITOR 'test editor'
test "$(eff)" = 'opened example file'

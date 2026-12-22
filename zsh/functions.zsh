# Find a Haskell definition: ht <name> [t|f], for types or functions only
function ht(){
if [[ $2 == 't' ]]; then
  rg -A 5 -i "data \w*$1\w* .*|type \w*$1\w* .*|newtype \w*$1\w* .*"
elif [[ $2 == 'f' ]]; then
  rg -A 5 -i "[\w']*$1[\w']* ::"
else
  rg -A 5 -i "data \w*$1\w* .*|type \w*$1\w* .*|newtype \w*$1\w* .* |[\w']*$1[\w']* ::"
fi
}

# Shuffle the lines of a file
function shuffle(){
  perl -MList::Util -e 'print List::Util::shuffle <>' "$@"
}

# Print first lines of poems in random order: poems [count]
function poems(){
  poems=$(shuffle "$DOTFILES/share/poems")
  if [[ "$1" -gt 0 ]]; then
    tail -n "$1" "/dev/fd/0" <<< "$poems"
  else echo "$poems"
  fi
}

# Describe the programs in /usr/bin with short names
function progs(){
  #TODO fix this on OSX
  ls -1 /usr/bin/ | sed '/^.\{1,6\}$/!d' | xargs whatis '{}' 2> /dev/null
}

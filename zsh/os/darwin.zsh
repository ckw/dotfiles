# Login shells normally get this from ~/.zprofile
if [[ -z $HOMEBREW_PREFIX ]]; then
  for prefix in /opt/homebrew /usr/local; do
    [[ -x $prefix/bin/brew ]] && eval "$($prefix/bin/brew shellenv)" && break
  done
  unset prefix
fi

export BYOBU_PREFIX=$HOMEBREW_PREFIX

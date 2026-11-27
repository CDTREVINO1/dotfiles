#!/usr/bin/env bash

echo "\n<<< Starting Bash Setup >>>\n"

# Installation unnecessary; it's in the Brewfile.

#echo 'Enter superuser (sudo) password to edit /etc/shells'
if grep -Fxq '/opt/homebrew/bin/bash' '/etc/shells'; then
  echo '/opt/homebrew/bin/bash already exists in /etc/shells'
else
  # echo 'Enter superuser (sudo) password to edit /etc/shells'
  echo '/opt/homebrew/bin/bash' | sudo tee -a '/etc/shells' >/dev/null
fi

if [ "$SHELL" = '/opt/homebrew/bin/bash' ]; then
  echo "$SHELL is already /opt/homebrew/bin/bash"
else
  echo "Enter user password to change login shell"
  chsh -s '/opt/homebrew/bin/bash'
fi

if sh --version | grep -q bash; then
  echo '/private/var/select/sh already linked to /bin/bash'
else
  echo "Enter superuser (sudo) password to symlink sh to bash"
  sudo ln -sfv /bin/bash /private/var/select/sh

  # I'd like for this to work instead.
  # sudo ln -sfv /opt/homebrew/bin/zsh /private/var/select/sh
fi

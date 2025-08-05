#!/usr/bin/env bash

COMMAND_EXIST=$(which jq)

if [ 1 -eq $? ]; then
  echo "This command requires jq to be installed would you want to install it? (Y\\n)"
  read response

  case $response in
    y | Y)
      sudo apt install jq
      ;;
    *)
      exit 0
  esac
fi

PROJECTDIR=$(cd $(dirname "${BASH_SOURCE[0]}") && pwd)

mkdir -p $HOME/.local/bin
rm -f $HOME/.local/bin/dcd
ln -s $PROJECTDIR/linux/dcd $HOME/.local/bin/dcd

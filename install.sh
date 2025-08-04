#!/usr/bin/env bash

PROJECTDIR=$(cd $(dirname "${BASH_SOURCE[0]}") && pwd)

rm -f $HOME/.local/bin/dcd
ln -s $PROJECTDIR/linux/dcd $HOME/.local/bin/dcd

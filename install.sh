#!/usr/bin/env bash
# install - copy ksudo and kterm to ~/bin and make executable

BINDIR="$HOME/bin"
mkdir -p "$BINDIR"

for script in ksudo kterm; do
    cp "$script" "$BINDIR/$script"
    chmod +x "$BINDIR/$script"
    echo "installed $BINDIR/$script"
done

if [[ ":$PATH:" != *":$BINDIR:"* ]]; then
    echo "warning: $BINDIR is not in PATH — add it to your shell config"
fi

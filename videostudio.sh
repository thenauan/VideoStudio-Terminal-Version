#!/usr/bin/env bash
# VideoStudio Terminal Version (macOS e Linux): ./videostudio.sh [links ou arquivos...] [opções]
cd "$(dirname "$0")" || exit 1

achar() {
    for p in python3 python; do
        if command -v "$p" >/dev/null 2>&1 && "$p" -c 'import sys; sys.exit(sys.version_info < (3, 10))' 2>/dev/null; then
            PYTHON="$p"
            return 0
        fi
    done
    return 1
}

PYTHON=""
if ! achar; then
    echo "Python 3.10 or newer is required. Trying to install it..."
    if [ "$(uname)" = "Darwin" ]; then
        if command -v brew >/dev/null 2>&1; then
            brew install python
        else
            echo "Install Python from https://www.python.org/downloads/ (or Homebrew: https://brew.sh) and open VideoStudio again."
            open "https://www.python.org/downloads/" 2>/dev/null
            exit 1
        fi
    elif command -v apt-get >/dev/null 2>&1; then
        sudo apt-get install -y python3 python3-pip python3-venv
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y python3 python3-pip
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --noconfirm python python-pip
    elif command -v zypper >/dev/null 2>&1; then
        sudo zypper install -y python3 python3-pip
    fi
    if ! achar; then
        echo "Could not install Python automatically: https://www.python.org/downloads/"
        exit 1
    fi
fi

exec "$PYTHON" -m videostudio "$@"

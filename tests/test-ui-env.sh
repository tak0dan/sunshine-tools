#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
UI=$ROOT/usr/local/lib/sunshine/ui.sh
TEST_USER=$(id -un)
TEST_USER_HOME=$(getent passwd "$TEST_USER" | cut -d: -f6)
source_ui() {
  env "$@" bash -eu -c 'source "$1"; printf "%s\n" "$SUN_CONF_USER"' bash "$UI"
}

actual=$(source_ui -u HOME -u XDG_CONFIG_HOME -u SUDO_USER)
[[ $actual == /root/.config/sunshine/tools.conf ]]

actual=$(source_ui -u XDG_CONFIG_HOME -u SUDO_USER HOME=/tmp/user-home)
[[ $actual == /tmp/user-home/.config/sunshine/tools.conf ]]

actual=$(source_ui -u HOME -u SUDO_USER XDG_CONFIG_HOME='/tmp/custom config')
[[ $actual == "/tmp/custom config/sunshine/tools.conf" ]]

actual=$(source_ui -u HOME -u XDG_CONFIG_HOME SUDO_USER="$TEST_USER")
[[ $actual == "$TEST_USER_HOME/.config/sunshine/tools.conf" ]]

actual=$(source_ui -u XDG_CONFIG_HOME -u SUDO_USER HOME=)
[[ $actual == /root/.config/sunshine/tools.conf ]]

printf 'ui.sh environment tests passed\n'

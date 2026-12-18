#!/usr/bin/env bash
set -euo pipefail

project_dir=$(cd -- "$(dirname -- "$0")" && pwd)
launcher="$HOME/.local/bin/repo-launcher"
platform=$(uname -s)

case "$platform" in
  Darwin)
    mkdir -p "$HOME/Applications" "$(dirname -- "$launcher")"
    app="$HOME/Applications/Repositories.app"
    osacompile -l JavaScript -o "$app" "$project_dir/macos/Repositories.js"
    plutil -replace CFBundleIdentifier -string local.repo-launcher "$app/Contents/Info.plist"
    plutil -replace LSUIElement -bool YES "$app/Contents/Info.plist"
    codesign --force --sign - "$app"
    install -m 755 "$project_dir/macos/repo-launcher" "$launcher"
    printf 'Installed %s. Search Spotlight for Repositories.\n' "$app"
    ;;
  Linux)
    applications_dir="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
    mkdir -p "$applications_dir" "$(dirname -- "$launcher")"
    install -m 755 "$project_dir/linux/repo-launcher" "$launcher"

    # Quote the executable for Exec, then escape backslashes for the desktop file.
    exec_path=${launcher//\\/\\\\}
    exec_path=${exec_path//\"/\\\"}
    exec_path=${exec_path//\$/\\\$}
    exec_path=${exec_path//\`/\\\`}
    exec_path=${exec_path//%/%%}
    exec_path=${exec_path//\\/\\\\}
    cat >"$applications_dir/repo-launcher.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Repositories
Comment=Find, clone, create, and open Git repositories
Keywords=git;github;onedev;repo;repository;project;
Exec="$exec_path"
Icon=utilities-terminal
Terminal=false
Categories=Development;
EOF
    printf 'Installed %s. Search your application menu for Repositories.\n' "$applications_dir/repo-launcher.desktop"
    ;;
  *)
    printf 'Unsupported operating system: %s\n' "$platform" >&2
    exit 1
    ;;
esac

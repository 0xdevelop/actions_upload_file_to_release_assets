#!/bin/bash

set -e

ProductName=actions_upload_file_to_release_assets
VersionFile=./package.json

CURRENT_VERSION=$(jq -r '.version' "$VersionFile")
NEXT_VERSION=""

to_run() {
    if [ -z "$1" ]; then
        base=$(echo "${CURRENT_VERSION}" | cut -d'.' -f1)
        major=$(echo "${CURRENT_VERSION}" | cut -d'.' -f2)
        minor=$(echo "${CURRENT_VERSION}" | cut -d'.' -f3)

        minor=$((minor + 1))
        if ((minor == 1000)); then
            minor=0
            major=$((major + 1))
        fi
        if ((major == 1000)); then
            major=0
            base=$((base + 1))
        fi

        NEXT_VERSION="${base}.${major}.${minor}"
        return 0
    fi
    return 1
}

git_handle_ready() {
    echo "Current Version ${CURRENT_VERSION}"
    echo "Next Version ${NEXT_VERSION}"
    jq ".version = \"${NEXT_VERSION}\"" "$VersionFile" > temp.json
    mv temp.json "$VersionFile"
}

alone_func() {
    bun install && bun run typecheck && bun run build
}

git_handle_push() {
    git add . \
    && git commit -m "Update v${NEXT_VERSION}" \
    && git push \
    && git tag "v${NEXT_VERSION}" \
    && git tag -f latest \
    && git push origin "v${NEXT_VERSION}" \
    && git push origin latest --force
}

handle_input() {
    if [ -z "$1" ] || [ "$1" = "auto" ]; then
        if to_run "$1"; then
            git_handle_ready
            alone_func
            git_handle_push
            echo "Completed"
        else
            echo "Invalid argument"
        fi
    else
        echo "Invalid argument"
    fi
}

handle_input "$@"

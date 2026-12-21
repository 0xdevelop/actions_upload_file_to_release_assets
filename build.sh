#!/bin/bash
set -e

product_name=actions_upload_file_to_release_assets
VersionFile=./package.json
CURRENT_VERSION=$(jq -r '.version' "$VersionFile")

if [[ -z "$product_name" || -z "$CURRENT_VERSION" ]]; then
    echo "failed to read name or version from ${VersionFile}" >&2
    exit 1
fi

RUN_MODE=release

function toBuild() {
    echo "build ${product_name} ${CURRENT_VERSION} ${RUN_MODE}"
    bun install && bun run typecheck && bun run build
}

function handlerunMode() {
    if [[ "$1" == "release" || "$1" == "" ]]; then
        RUN_MODE=release
    elif [[ "$1" == "test" ]]; then
        RUN_MODE=test
    elif [[ "$1" == "debug" ]]; then
        RUN_MODE=debug
    else
        echo "Usage: bash build.sh [release|test],default with:release"
        exit 0
    fi
}

handlerunMode "$1" && toBuild

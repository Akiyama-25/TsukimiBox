#!/bin/bash
set -e

REPO_ROOT=$(pwd)

source "buildScript/init/env.sh"
ENV_NB4A=1
source "buildScript/lib/core/get_source_env.sh"
pushd ..

####

if [ ! -d "sing-box" ]; then
  git clone --no-checkout https://github.com/MatsuriDayo/sing-box.git
fi
pushd sing-box
git fetch --all --tags 2>/dev/null || true
git checkout "$COMMIT_SING_BOX"
git reset --hard "$COMMIT_SING_BOX"
# Apply local compatibility patches required by libcore on top of the pinned core.
if [ -d "$REPO_ROOT/buildScript/lib/core/patches" ]; then
  for patch in "$REPO_ROOT"/buildScript/lib/core/patches/*.patch; do
    [ -e "$patch" ] || continue
    echo ">> applying core patch: $(basename "$patch")"
    git apply --whitespace=nowarn "$patch" || { echo "failed to apply $patch" >&2; exit 1; }
  done
fi
popd

####

if [ ! -d "libneko" ]; then
  git clone --no-checkout https://github.com/MatsuriDayo/libneko.git
fi
pushd libneko
git checkout "$COMMIT_LIBNEKO"
popd

####

popd

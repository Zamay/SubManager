#!/bin/bash
set -e

# Install bun locally
curl -fsSL https://bun.sh/install | bash
export PATH="$HOME/.bun/bin:$PATH"

# Install dependencies
bun install

# Download pocketbase
cd apps/backend
curl -L -o pb.zip https://github.com/pocketbase/pocketbase/releases/download/v0.25.9/pocketbase_0.25.9_darwin_arm64.zip
unzip pb.zip
rm pb.zip

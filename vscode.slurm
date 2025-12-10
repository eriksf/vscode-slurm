#!/bin/bash
#----------------------------------------------------

#SBATCH -J vscode          # Job name
#SBATCH -o vscode.%j       # Name of stdout output file
#SBATCH -e vscode.%j       # Name of stderr error file
#SBATCH -p <queue>         # Queue (partition) name
#SBATCH -N 1               # Total # of nodes (must be 1 for serial)
#SBATCH -n 1               # Total # of mpi tasks (should be 1 for serial)
#SBATCH -t 00:05:00        # Run time (hh:mm:ss)
#SBATCH -A <allocaton>     # Allocation name (required if you have more than one)

set -o errexit -o nounset -o pipefail

MY_VSCODE_CLI="$SCRATCH/vscode-cli"
echo "VS Code CLI located at $MY_VSCODE_CLI"

arch=$(uname -m)
if [[ "$arch" == "x86_64" ]]; then
    VSCODE_URL="https://code.visualstudio.com/sha/download?build=stable&os=cli-alpine-x64"
elif [[ "$arch" == "aarch64" ]]; then
    VSCODE_URL="https://code.visualstudio.com/sha/download?build=stable&os=cli-alpine-arm64"
fi

# Grab the VS Code CLI if it's not already available
if [[ ! -x "$MY_VSCODE_CLI/code" ]]; then
    mkdir -p $MY_VSCODE_CLI
    echo "Downloading VS Code CLI from $VSCODE_URL..."
    curl -Lk "$VSCODE_URL" |  tar -C $MY_VSCODE_CLI -xzf -
fi

cd $SCRATCH

hostname;date;pwd;echo

# Authenticate with GitHub
# Check the vscode.<jobid> output file for the URL and code to complete login
VSCODE_CLI_USE_FILE_KEYCHAIN=1 $MY_VSCODE_CLI/code tunnel user login --provider github

# Accept the license terms & launch the tunnel
# Check the vscode.<jobid> output file for the URL to access VS Code in your browser (or with the VS Code desktop app)
$MY_VSCODE_CLI/code tunnel --accept-server-license-terms --name $TACC_SYSTEM

# ---------------------------------------------------

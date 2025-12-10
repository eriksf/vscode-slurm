# VS Code slurm script

A slurm script to launch a VS Code remote tunnel on a compute node.

## Prerequisites

- GitHub or Microsoft account

## Installation

```console
$ git clone git@github.com:eriksf/vscode-slurm.git
$ cd vscode-slurm
```

## Usage

1. From a login node, edit the `vscode.slurm` file to add queue, allocation (if needed), and adjust run time.

2. Submit the job.

  ```console
  $ sbatch vscode.slurm
  ```

3. Check the `vscode.jobid` output file for the URL and code to complete authentication.

  ```text
  VS Code CLI located at /scratch/03762/eriksf/vscode-cli
  Downloading VS Code CLI from https://code.visualstudio.com/sha/download?build=stable&os=cli-alpine-x64...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  100   162  100   162    0     0    341      0 --:--:-- --:--:-- --:--:--   341
  100 9816k  100 9816k    0     0  8981k      0  0:00:01  0:00:01 --:--:-- 48.0M
  c454-104.stampede3.tacc.utexas.edu
  Wed Dec 10 10:49:39 AM CST 2025
  /scratch/03762/eriksf

  To grant access to the server, please log into https://github.com/login/device and use code XXXX-XXXX
  ```

4. Go to the GitHub URL, login, and enter the code. Check the `vscode.jobid` for the URL to access VS Code.

  ```text
  VS Code CLI located at /scratch/03762/eriksf/vscode-cli
  Downloading VS Code CLI from https://code.visualstudio.com/sha/download?build=stable&os=cli-alpine-x64...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  100   162  100   162    0     0    341      0 --:--:-- --:--:-- --:--:--   341
  100 9816k  100 9816k    0     0  8981k      0  0:00:01  0:00:01 --:--:-- 48.0M
  c454-104.stampede3.tacc.utexas.edu
  Wed Dec 10 10:49:39 AM CST 2025
  /scratch/03762/eriksf

  To grant access to the server, please log into https://github.com/login/device and use code XXXX-XXXX
  *
  * Visual Studio Code Server
  *
  * By using the software, you agree to
  * the Visual Studio Code Server License Terms (https://aka.ms/vscode-server-license) and
  * the Microsoft Privacy Statement (https://privacy.microsoft.com/en-US/privacystatement).
  *

  Open this link in your browser https://vscode.dev/tunnel/stampede3/scratch/03762/eriksf
  ```

5. Access VS Code in your browser at the given URL or use the VS Code Desktop app to connect to the remote tunnel.

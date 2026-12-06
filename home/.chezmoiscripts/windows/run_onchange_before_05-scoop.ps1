# Installs scoop
$ErrorActionPreference = 'Stop'
if (Get-Command scoop -ErrorAction SilentlyContinue) { exit 0 }

$env:SCOOP = Join-Path $HOME '.local\share\scoop'
[Environment]::SetEnvironmentVariable('SCOOP', $env:SCOOP, 'User')
# official installer: https://github.com/ScoopInstaller/Install
Invoke-RestMethod https://get.scoop.sh | Invoke-Expression

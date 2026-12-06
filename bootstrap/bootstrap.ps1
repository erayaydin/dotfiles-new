#Requires -Version 5.1
# Run as your normal user: powershell -ExecutionPolicy Bypass -File .\bootstrap.ps1
$ErrorActionPreference = 'Stop'

$Repo = 'erayaydin/dotfiles-new'
if ($env:DOTFILES_REPO) {
    $Repo = $env:DOTFILES_REPO
}
$h = $env:USERPROFILE
$OpenSsh = Join-Path $env:WINDIR 'System32\OpenSSH'

function Say($Message) {
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

# Windows PowerShell 5.1 turns redirected stderr into errors, and 'Stop' would end the script
function Test-Success([scriptblock] $Command) {
    $ErrorActionPreference = 'Continue'
    & $Command *> $null
    return $LASTEXITCODE -eq 0
}

function Test-GitHub {
    $ErrorActionPreference = 'Continue'
    $out = & "$OpenSsh\ssh.exe" -T -o BatchMode=yes git@github.com 2>&1 | Out-String
    return $out -match 'successfully authenticated'
}

Say '1/7 prerequisites (winget)'
foreach ($id in 'Git.Git', 'GitHub.cli', 'GnuPG.Gpg4win', 'twpayne.chezmoi', 'Microsoft.PowerShell') {
    if (-not (Test-Success { winget list -e --id $id --source winget --accept-source-agreements })) {
        winget install -e --id $id --source winget --accept-package-agreements --accept-source-agreements
    }
}
$machinePath = [Environment]::GetEnvironmentVariable('Path', 'Machine')
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$env:Path = "$machinePath;$userPath"

Say '2/7 environment'
$vars = @{
    XDG_CONFIG_HOME = "$h\.local\etc"
    GNUPGHOME = "$h\.local\var\lib\gnupg"
}
foreach ($k in $vars.Keys) {
    [Environment]::SetEnvironmentVariable($k, $vars[$k], 'User')
    Set-Item "env:$k" $vars[$k]
}
New-Item -ItemType Directory -Force $vars.XDG_CONFIG_HOME, $vars.GNUPGHOME, "$h\.ssh" | Out-Null
$env:GIT_SSH_COMMAND = 'C:/Windows/System32/OpenSSH/ssh.exe'

Say '3/7 ssh-agent service'
$svc = Get-Service ssh-agent
if ($svc.StartType -ne 'Automatic' -or $svc.Status -ne 'Running') {
    Start-Process powershell -Verb RunAs -Wait -ArgumentList '-NoProfile', '-Command', 'Set-Service ssh-agent -StartupType Automatic; Start-Service ssh-agent'
}

Say '4/7 GitHub host keys and SSH key'
$kh = "$h\.ssh\known_hosts"
if (-not ((Test-Path $kh) -and (Select-String -Quiet -Path $kh -Pattern '^github\.com '))) {
    (Invoke-RestMethod https://api.github.com/meta).ssh_keys | ForEach-Object { "github.com $_" } | Add-Content -Encoding ascii $kh
}
& "$OpenSsh\ssh-keygen.exe" -l -F github.com -f $kh
Write-Output 'compare: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints'
$key = "$h\.ssh\id_ed25519"
if (-not (Test-Path $key)) {
    & "$OpenSsh\ssh-keygen.exe" -t ed25519 -a 100 -C "eray@$env:COMPUTERNAME" -f $key
}
& "$OpenSsh\ssh-add.exe" $key

Say '5/7 register the key on GitHub'
if ($env:BOOTSTRAP_SKIP_GITHUB) {
    Write-Output 'skipped (BOOTSTRAP_SKIP_GITHUB set)'
}
elseif (Test-GitHub) {
    Write-Output 'already registered'
}
else {
    if (-not (Test-Success { gh auth status })) {
        gh auth login --hostname github.com --web --git-protocol ssh --skip-ssh-key --scopes admin:public_key
    }
    gh ssh-key add "$key.pub" --title $env:COMPUTERNAME --type authentication
    while (-not (Test-GitHub)) {
        Read-Host "GitHub doesn't accept the key yet. Press Enter to retry"
    }
}

Say '6/7 GPG keys'
$bundle = @("$PSScriptRoot\active", $PSScriptRoot) | Where-Object { Test-Path "$_\keys.asc" } | Select-Object -First 1
if (Test-Success { gpg --list-secret-keys 1ADCAE732A0FC5A8 }) {
    Write-Output 'personal key already present'
}
elseif ($bundle) {
    gpg --import "$bundle\keys.asc"
    if (Test-Path "$bundle\ownertrust.txt") {
        gpg --import-ownertrust "$bundle\ownertrust.txt"
    }
}
else {
    Write-Output 'no keys.asc next to the script: skipped. Import later, then run: chezmoi apply'
}

Say '7/7 chezmoi'
if (Test-Path "$h\.local\share\chezmoi\.git") {
    chezmoi init --apply
}
else {
    chezmoi init --apply --ssh $Repo
}

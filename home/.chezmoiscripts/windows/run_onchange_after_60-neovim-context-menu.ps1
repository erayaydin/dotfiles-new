# "Edit with Neovim" in the Explorer context menu, opened in WezTerm
$ErrorActionPreference = 'Stop'

$scoop = [Environment]::GetEnvironmentVariable('SCOOP', 'User')
$nvim = Join-Path $scoop 'apps\neovim\current\bin\nvim.exe'
$wezterm = Join-Path $scoop 'apps\wezterm\current\wezterm-gui.exe'
foreach ($exe in $nvim, $wezterm) {
    if (-not (Test-Path -LiteralPath $exe)) { throw "missing: $exe" }
}

$key = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Software\Classes\*\shell\Neovim')
$key.SetValue('', 'Edit with Neovim')
$key.SetValue('Icon', $nvim)
$command = $key.CreateSubKey('command')
$command.SetValue('', "`"$wezterm`" start -- `"$nvim`" `"%1`"")
$command.Close()
$key.Close()

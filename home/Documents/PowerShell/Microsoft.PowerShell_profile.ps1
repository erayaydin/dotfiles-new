# Interactive pwsh

# UTF-8 console
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [Console]::OutputEncoding

# Executables
$env:PATH = "$env:XDG_LIB_HOME\bin\windows;$env:PATH"

# Editor
$env:EDITOR = 'nvim'
$env:VISUAL = 'nvim'

# Interactive consoles only from here
$nonInteractive = [Environment]::GetCommandLineArgs() -like '-NonI*'
if ([Console]::IsOutputRedirected -or $nonInteractive) {
    return
}

# PSReadLine
Set-PSReadLineOption -EditMode Vi
Set-PSReadLineOption -HistoryNoDuplicates
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -PredictionSource HistoryAndPlugin
Set-PSReadLineOption -PredictionViewStyle ListView
Set-PSReadLineOption -Colors @{
    Command          = [ConsoleColor]::Cyan
    Parameter        = [ConsoleColor]::DarkYellow
    String           = [ConsoleColor]::Yellow
    Operator         = [ConsoleColor]::DarkGray
    Comment          = [ConsoleColor]::DarkGreen
    Error            = [ConsoleColor]::Red
    InlinePrediction = [ConsoleColor]::DarkGray
}
Set-PSReadLineKeyHandler -Key Tab -Function Complete

# fzf
Import-Module PSFzf
Set-PsFzfOption -PSReadlineChordReverseHistory 'Ctrl+r'
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t'

# mise
(& mise activate pwsh) | Out-String | Invoke-Expression

# Completion
Import-Module posh-git
Import-Module posh-docker
Import-Module DockerCompletion
Import-Module scoop-completion

# Gopass
Register-ArgumentCompleter -Native -CommandName gopass -ScriptBlock {
    param($wordToComplete, $commandAst)

    $subcommands = @('show', 'ls', 'insert', 'edit', 'otp', 'generate', 'copy', 'move', 'rm', 'sync', 'git', 'find', 'grep')
    # argument being completed: 1 = subcommand, 2+ = entry name
    $position = $commandAst.CommandElements.Count
    if ($wordToComplete) {
        $position--
    }
    if ($position -le 1) {
        $candidates = $subcommands
    } else {
        $candidates = gopass ls --flat 2>$null
    }
    $candidates | Where-Object { $_ -like "$wordToComplete*" } | ForEach-Object {
        [System.Management.Automation.CompletionResult]::new($_, $_, 'ParameterValue', $_)
    }
}

# Prompt
oh-my-posh init pwsh --config "$env:XDG_CONFIG_HOME\oh-my-posh\theme.omp.json" | Invoke-Expression

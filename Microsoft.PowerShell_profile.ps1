# Fix terminal color
$env:TERM = "xterm-256color"

# zoxide
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Remove built-in aliases
Remove-Item alias:ls -ErrorAction SilentlyContinue
Remove-Item alias:ll -ErrorAction SilentlyContinue
Remove-Item alias:la -ErrorAction SilentlyContinue
Remove-Item alias:cd -ErrorAction SilentlyContinue
# eza wrappers
function ls {
    eza --color=always --group-directories-first @args
}

function ll {
    eza --long --icons --color=always --group-directories-first @args
}

function la {
    eza --long --icons --all --color=always --group-directories-first @args
}

function cd {
    z @args
}
Invoke-Expression (&starship init powershell)

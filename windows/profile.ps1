# Note: This file exists in C:\Program Files\PowerShell\7\profile.ps1 ($PROFILE.AllUsersAllHosts)

$env:PSModulePath = $env:PSModulePath + ";C:\Users\aosar\Documents\PowerShell\Modules"

Set-Alias -Name python2 -Value "C:\Python27\python"
Set-Alias -Name pip2 -Value "C:\Python27\Scripts\pip2"

# NVM stuff
$env:NVM_DIR = "$HOME/.nvm"
if (Test-Path "$env:NVM_DIR\nvm.ps1") {
    . "$env:NVM_DIR\nvm.ps1"  # This loads nvm
}
if (Test-Path "$env:NVM_DIR\bash_completion.ps1") {
    . "$env:NVM_DIR\bash_completion.ps1"  # This loads nvm bash_completion
}


$currentuser = [Security.Principal.WindowsIdentity]::GetCurrent()
if (!!($currentuser.groups -match "S-1-5-32-544")) {
    $isadmin = 1
}
<#
$usercach = $isadmin ? "admin" : $currentuser.Name.Substring(5)
$userhost = "${usercach}@$(hostname)"
$endchar = $isadmin ? " #" : " $"
#>

Write-Host "User: $($currentuser.Name)" -ForegroundColor Yellow
Write-Host "Hostname: $(hostname)" -ForegroundColor Yellow

if ($isadmin){
    Write-Host ""
    Write-Host "NOTE: The user is still $($currentuser.Name), but with elevated priveleges" -ForegroundColor Yellow
}

Write-Host ""


<#
function prompt {
    $path = (Get-Location).Path
    Write-Host $userhost -NoNewline -ForegroundColor Cyan
    Write-Host ":" -NoNewLine  -ForegroundColor White
    Write-Host "$path" -NoNewline -ForegroundColor Magenta
    Write-Host $endchar -NoNewLine -ForegroundColor White
    return " "
}
#>

# Create or attach tmux session by name
function tmssh {
    param ($sessionName)
    ssh -t aosar@192.168.1.10 "tmux attach -t $sessionName || tmux new -s $sessionName"
}

# Toggle resolution for screensharing
# (Ultra-wide = 3440x1440, standard = 1920x1080)
function toggle-res {
    $currentRes = (Get-DisplayResolution).Width
    if ($currentRes -eq 3440) {
        Set-Resolution -Width 1920 -Height 1080
    } else {
        Set-Resolution -Width 3440 -Height 1440
    }
}

# $displayTypePath = "C:\Program Files\PowerShell\Modules"
$displayTypePath = $PSScriptRoot # For testing
Add-Type -Path "$displayTypePath\DisplayType.cs"

function Set-Resolution {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][int]$Width,
        [Parameter(Mandatory)][int]$Height
    )

    Add-Type -Path ".\DisplayType.cs"

    Write-Host "test"
    $dev = New-Object Display+DEVMODE
    $dev.dmSize = [Runtime.InteropServices.Marshal]::SizeOf($dev)

    [Display]::EnumDisplaySettings($null, -1, [ref]$dev)

    $dev.dmPelsWidth  = $Width
    $dev.dmPelsHeight = $Height
    $dev.dmFields     = 0x180000

    [Display]::ChangeDisplaySettings([ref]$dev, 0)
}
# Note: This file exists in C:\Program Files\PowerShell\7\profile.ps1 ($PROFILE.AllUsersAllHosts)

$env:PSModulePath = $env:PSModulePath + ";C:\Users\aosar\Documents\PowerShell\Modules"

# ARS/DMI
$env:ConnectionStrings__DefaultConnection = ""
#$env:ConnectionStrings__DefaultConnection=""
$env:AppSettings__DefaultYear = "2026"
$env:SQLCMDPASSWORD = ""
$env:AppSettings__StartDate = "12/2/2025"
$env:AppSettings__EndDate = "11/1/2026"
$env:AppSettings__DebugMode = "true"
$env:AppSettings__DebugNetId = ""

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

if ($isadmin) {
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
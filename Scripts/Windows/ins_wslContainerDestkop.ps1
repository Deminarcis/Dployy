$here = Get-Location
Set-Location
curl.exe -LO https://github.com/mhackermsft/wslcontainerdesktop/releases/latest/download/Install.ps1
powershell -ExecutionPolicy Bypass -File .\Install.ps1
Unblock-File -Path .\Install.ps1
.\Install.ps1
cd $here
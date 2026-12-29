Param(
    [string]$containerName,
    [string]$volume,
    [hashtable]$envVars
)

# Use wslc to create the container
wslc create -n $containerName -v $volume -e $envVars

# Register Task Scheduler task to run this script on boot
schtasks /create /tn "Dployy-$containerName" /tr "powershell.exe -File $env:USERPROFILE\define-container.ps1 -containerName $containerName" /sc onstart /ru $env:USERNAME /f /f
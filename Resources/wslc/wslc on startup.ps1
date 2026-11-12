# 1. Define the action to execute your script silently
\$Action = New-ScheduledTaskAction `
    -Execute "PowerShell.exe" `
    -Argument "-NoProfile -WindowStyle Hidden -File C:\Path\To\Your\wslc-startup.ps1"

# 2. Define the trigger to run at computer startup
\$Trigger = New-ScheduledTaskTrigger -AtStartup

# 3. Configure settings (Allow running on battery, don't kill the task if it runs long)
\$Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries

# 4. Register the task under the SYSTEM account so it runs headless without requiring user login
Register-ScheduledTask `
    -TaskName "WSLc-Container-Daemon" `
    -Action \$Action `
    -Trigger $Trigger `
    -Settings \$Settings `
    -User "NT AUTHORITY\SYSTEM" `
    -RunLevel Highest

function ps_prompt_linux {
    Write-Host "[+] Setting up PowerShell prompt..."
    mkdir -p ~/.config/powershell
    cp -rvf ../Resources/Microsoft.PowerShell_profile.ps1 ~/.config/powershell
    Write-Host "[+] Done!"
}
ps_prompt_linux

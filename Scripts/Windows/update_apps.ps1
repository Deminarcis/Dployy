function update_installed {
    Clear-Host
    Write-Host "[+] Updating installed Scoop Apps..."
    scoop update *
    Write-Host ""
    Write-Host "[+] Updating installed Winget Apps..."
    winget upgrade --all
    Write-Host "[+] Done!"
}
update_installed

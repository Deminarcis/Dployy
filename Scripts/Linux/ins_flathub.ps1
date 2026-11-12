function ins_flathub {
    if (get-command flatpak ) {
        Write-Host "[+] Flatpak is available, setting up flathub"
        Write-Host "You may need sudo priveliges to make these changes"
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        Write-Host "[+] Done! please log out and back in for changes to take effect"
    }
    else {
        Write-Host "[!!] Please install flatpak and run this again"
    }
}
Write-Host "[+] Installing flathub..."
ins_flathub
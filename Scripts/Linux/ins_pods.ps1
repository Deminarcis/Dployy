function ins_pods {
    if (get-command flatpak ) {
        Write-Host "[+] Flatpak is available, Installing Pods"
        Write-Host "You need flathub. if this install fails make sure flathub is set up first"
        flatpak install com.github.marhkb.Pods
        Write-Host "[+] Done!"
    }
    else {
        Write-Host "[!!] Please install flatpak and run this again"
    }
}
ins_pods

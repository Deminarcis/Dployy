#if (-not (Get-Module -ListAvailable -Name "DynamicMenu")) {
#    if ( ($IsMacOS -eq $true) -or ($IsLinux -eq $true) ) {
#        Import-Module ../../bin/DynamicMenu.psm1
#    }
#   else {
#        import-module ..\..\bin\DynamicMenu.psm1
#   }
#}

#Optional define Menu with a Title
$Menu = [Menu]::New('SELF HOSTING')

#Define a Section
$Services = [MenuSection]::New(1, 'SERVICES')
#Add Options to the Section
$Services.AddOption('S1', 'Nextcloud', 'ins_nextcloud.ps1')
$Services.AddOption('S2', 'Immich', 'ins_immich.ps1')
$Services.AddOption('S3', 'Vaultwarden', 'ins_vaultwarden.ps1')
$Services.AddOption('S4', 'Jellyfin', 'ins_jellyfin.ps1')
$Services.AddOption('S5', 'Home Assistant', 'ins_home-assistant.ps1')
$Services.AddOption('S6', 'Uptime Kuma', 'ins_uptime-kuma.ps1')
$Services.AddOption('S7', 'Paperless-ngx', 'ins_paperless-ngx.ps1')
$Services.AddOption('S8', 'n8n', 'ins_n8n.ps1')
$Services.AddOption('S9', 'Pi-hole', 'ins_pi-hole.ps1')
$Services.AddOption('S10', 'AdGuard Home', 'ins_adguard-home.ps1')
$Services.AddOption('S11', 'Plex', 'ins_plex.ps1')
$Services.AddOption('S12', 'Syncthing', 'ins_syncthing.ps1')
$Services.AddOption('S13', 'Gitea', 'ins_gitea.ps1')
$Services.AddOption('S14', 'Ollama', 'ins_ollama.ps1')
$Services.AddOption('S15', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.ps1')
$Services.AddOption('S16', 'Tailscale', 'ins_tailscale.ps1')
$Services.AddOption('S17', 'Sonarr', 'ins_sonarr.ps1')
$Services.AddOption('S18', 'Radarr', 'ins_radarr.ps1')
$Services.AddOption('S19', 'Prowlarr', 'ins_prowlarr.ps1')
$Services.AddOption('S20', 'Audiobookshelf', 'ins_audiobookshelf.ps1')
$Services.AddOption('S21', 'Netbird', 'ins_netbird.ps1')
$Services.AddOption('S22', 'Transmission BitTorrent', 'ins_transmission-bittorrent.ps1')
$Services.AddOption('S23', 'Qbittorrent', 'ins_qbittorrent.ps1')
#Add the Section to the Menu
$Menu.AddSection($Services)

#Same as above
$VPNs = [MenuSection]::New(2, 'VPNs')
$VPNs.AddOption('NBSH', 'Netbird (self hosted)', 'Netbird_SelfHosted.ps1')
$VPNs.AddOption('NB', 'Netbird', 'Netbird.ps1')
$VPNs.AddOption('TS', 'Tailscale', 'Tailscale.ps1')
$Menu.AddSection($VPNs)

#Mangement tools
$Management = [MenuSection]::New(2, 'Management Interfaces')
$Management.AddOption('C', 'Cockpit', 'Cockpit.ps1')
$Management.AddOption('B', 'Go Back', '../bin/Dployy.ps1')
$Management.AddOption('Q', 'Quit', 'q')
$Menu.AddSection($Management)

While ($True) {
    if ($FirstRun) { Clear-Host; $FirstRun = $false }
    $Menu.Draw()
    $Selection = $Menu.ReadResponse("Pick an option from the list above or press 'q' to quit", 'Callback')
    If ($Selection -eq 'q') {
        Break
    }
    Else {
        "Executing Script: $($Selection)"
        #Can even make them a module and have them run the code automatically in import
        #Remove-Module $Selection -ErrorAction SilentlyContinue; Import-Module ".\$($Selection)"
        $ScriptPath = "$($Selection)"
        if (Test-Path $ScriptPath) {
            & $ScriptPath  # Direct execution — output always visible
        } else {
            Write-Warning "No script found for '$($Selection)' at: $ScriptPath"
        }
    }
}

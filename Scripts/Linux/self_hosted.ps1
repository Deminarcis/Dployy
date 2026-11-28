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
$Services.AddOption('S1', 'Nextcloud', 'ins_nextcloud.sh')
$Services.AddOption('S2', 'Immich', 'ins_immich.sh')
$Services.AddOption('S3', 'Vaultwarden', 'ins_vaultwarden.sh')
$Services.AddOption('S4', 'Jellyfin', 'ins_jellyfin.sh')
$Services.AddOption('S5', 'Home Assistant', 'ins_home-assistant.sh')
$Services.AddOption('S6', 'Uptime Kuma', 'ins_uptime-kuma.sh')
$Services.AddOption('S7', 'Paperless-ngx', 'ins_paperless-ngx.sh')
$Services.AddOption('S8', 'n8n', 'ins_n8n.sh')
$Services.AddOption('S9', 'Pi-hole', 'ins_pi-hole.sh')
$Services.AddOption('S10', 'AdGuard Home', 'ins_adguard-home.sh')
$Services.AddOption('S11', 'Plex', 'ins_plex.sh')
$Services.AddOption('S12', 'Syncthing', 'ins_syncthing.sh')
$Services.AddOption('S13', 'Gitea', 'ins_gitea.sh')
$Services.AddOption('S14', 'Ollama', 'ins_ollama.sh')
$Services.AddOption('S15', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.sh')
$Services.AddOption('S16', 'Tailscale', 'ins_tailscale.sh')
$Services.AddOption('S17', 'Sonarr', 'ins_sonarr.sh')
$Services.AddOption('S18', 'Radarr', 'ins_radarr.sh')
$Services.AddOption('S19', 'Prowlarr', 'ins_prowlarr.sh')
$Services.AddOption('S20', 'Audiobookshelf', 'ins_audiobookshelf.sh')
$Services.AddOption('S21', 'Netbird', 'ins_netbird.sh')
$Services.AddOption('S22', 'Transmission BitTorrent', 'ins_transmission-bittorrent.sh')
$Services.AddOption('S23', 'Qbittorrent', 'ins_qbittorrent.sh')
#Add the Section to the Menu
$Menu.AddSection($Services)

#Same as above
$VPNs = [MenuSection]::New(2, 'VPNs')
$VPNs.AddOption('NBSH', 'Netbird (self hosted)', 'Netbird_SelfHosted.ps1')
$VPNs.AddOption('NB', 'Netbird', 'Netbird.ps1')
$VPNs.AddOption('TS', 'Tailscale', 'Tailscale.ps1')
$Menu.AddSection($VPNs)

#Management Tools go here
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

#Optional define Menu with a Title
$Menu = [Menu]::New('SELF HOSTING')

#Define a Section
$Services = [MenuSection]::New(1, 'SERVICES')
# Define Media Servers section (first category)
$Media = [MenuSection]::New(1, 'MEDIA SERVERS')
$Media.AddOption('M1', 'Plex', 'ins_plex.ps1')
$Media.AddOption('M2', 'Jellyfin', 'ins_jellyfin.ps1')

# Productivity & Cloud Apps
$Productivity = [MenuSection]::New(1, 'PRODUCTIVITY & CLOUD APPS')
$Productivity.AddOption('P1', 'n8n', 'ins_n8n.ps1')
$Productivity.AddOption('P2', 'Immich', 'ins_immich.ps1')
$Productivity.AddOption('P3', 'Home Assistant', 'ins_home-assistant.ps1')

# Cloud Storage & Sync
$CloudStorage = [MenuSection]::New(1, 'CLOUD STORAGE & SYNC')
$CloudStorage.AddOption('CS1', 'Nextcloud', 'ins_nextcloud.ps1')
$CloudStorage.AddOption('CS2', 'Vaultwarden', 'ins_vaultwarden.ps1')
$CloudStorage.AddOption('CS3', 'Gitea', 'ins_gitea.ps1')

# Network & Security Tools
$NetworkTools = [MenuSection]::New(1, 'NETWORK & SECURITY TOOLS')
$NetworkTools.AddOption('NT1', 'Pi-hole', 'ins_pi-hole.ps1')
$NetworkTools.AddOption('NT2', 'AdGuard Home', 'ins_adguard-home.ps1')
$NetworkTools.AddOption('NT3', 'Syncthing', 'ins_syncthing.ps1')
$NetworkTools.AddOption('NT4', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.ps1')
$NetworkTools.AddOption('NT5', 'Transmission BitTorrent', 'ins_transmission-bittorrent.ps1')
$NetworkTools.AddOption('NT6', 'Qbittorrent', 'ins_qbittorrent.ps1')

# Development & ML Tools
$DevTools = [MenuSection]::New(1, 'DEVELOPMENT & ML TOOLS')
$DevTools.AddOption('DT1', 'Ollama', 'ins_ollama.ps1')

# Development Tools section
$Services = [MenuSection]::New(1, "DIRECTORY SERVICES")
$Services.AddOption('S15', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.ps1')
$Services.AddOption('S17', 'Sonarr', 'ins_sonarr.ps1')
$Services.AddOption('S18', 'Radarr', 'ins_radarr.ps1')
$Services.AddOption('S19', 'Prowlarr', 'ins_prowlarr.ps1')
$Services.AddOption('S20', 'Audiobookshelf', 'ins_audiobookshelf.ps1')

# Additional Services
$AdditionalServices = [MenuSection]::New(1, 'ADDITIONAL SERVICES')
$AdditionalServices.AddOption('AS1', 'Uptime Kuma', 'ins_uptime-kuma.ps1')
$AdditionalServices.AddOption('AS2', 'Paperless-ngx', 'ins_paperless-ngx.ps1')
$AdditionalServices.AddOption('AS3', 'Home Assistant', 'ins_home-assistant.ps1')

# Management Tools section
$VPN = [MenuSection]::New(1, 'VPN')
$VPN.AddOption('NB', 'Netbird', 'Netbird.ps1')
$VPN.AddOption('TS', 'Tailscale', 'Tailscale.ps1')
$Menu.AddSection($VPN)

#Management Tools go here
$Management = [MenuSection]::New(2, 'Management Interfaces')
$Management.AddOption('WAC', 'Windows Admin Center', 'ins_adminCenter.ps1')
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

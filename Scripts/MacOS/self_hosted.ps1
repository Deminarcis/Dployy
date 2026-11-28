#Optional define Menu with a Title
$Menu = [Menu]::New('SELF HOSTING')

#Define a Section
$Services = [MenuSection]::New(1, 'SERVICES')
# Define Media Servers section (first category)
$Media = [MenuSection]::New(1, 'MEDIA SERVERS')
$Media.AddOption('M1', 'Plex', 'ins_plex.sh')
$Media.AddOption('M2', 'Jellyfin', 'ins_jellyfin.sh')

# Productivity & Cloud Apps
$Productivity = [MenuSection]::New(1, 'PRODUCTIVITY & CLOUD APPS')
$Productivity.AddOption('P1', 'n8n', 'ins_n8n.sh')
$Productivity.AddOption('P2', 'Immich', 'ins_immich.sh')
$Productivity.AddOption('P3', 'Home Assistant', 'ins_home-assistant.sh')

# Cloud Storage & Sync
$CloudStorage = [MenuSection]::New(1, 'CLOUD STORAGE & SYNC')
$CloudStorage.AddOption('CS1', 'Nextcloud', 'ins_nextcloud.sh')
$CloudStorage.AddOption('CS2', 'Vaultwarden', 'ins_vaultwarden.sh')
$CloudStorage.AddOption('CS3', 'Gitea', 'ins_gitea.sh')

# Network & Security Tools
$NetworkTools = [MenuSection]::New(1, 'NETWORK & SECURITY TOOLS')
$NetworkTools.AddOption('NT1', 'Pi-hole', 'ins_pi-hole.sh')
$NetworkTools.AddOption('NT2', 'AdGuard Home', 'ins_adguard-home.sh')
$NetworkTools.AddOption('NT3', 'Syncthing', 'ins_syncthing.sh')
$NetworkTools.AddOption('NT4', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.sh')
$NetworkTools.AddOption('NT5', 'Transmission BitTorrent', 'ins_transmission-bittorrent.sh')
$NetworkTools.AddOption('NT6', 'Qbittorrent', 'ins_qbittorrent.sh')

# Development & ML Tools
$DevTools = [MenuSection]::New(1, 'DEVELOPMENT & ML TOOLS')
$DevTools.AddOption('DT1', 'Ollama', 'ins_ollama.sh')

# Development Tools section
$Services = [MenuSection]::New(1, "DIRECTORY SERVICES")
$Services.AddOption('S15', 'Nginx Proxy Manager', 'ins_nginx-proxy-manager.sh')
$Services.AddOption('S17', 'Sonarr', 'ins_sonarr.sh')
$Services.AddOption('S18', 'Radarr', 'ins_radarr.sh')
$Services.AddOption('S19', 'Prowlarr', 'ins_prowlarr.sh')
$Services.AddOption('S20', 'Audiobookshelf', 'ins_audiobookshelf.sh')

# Additional Services
$AdditionalServices = [MenuSection]::New(1, 'ADDITIONAL SERVICES')
$AdditionalServices.AddOption('AS1', 'Uptime Kuma', 'ins_uptime-kuma.sh')
$AdditionalServices.AddOption('AS2', 'Paperless-ngx', 'ins_paperless-ngx.sh')
$AdditionalServices.AddOption('AS3', 'Home Assistant', 'ins_home-assistant.sh')

# Management Tools section
$VPN = [MenuSection]::New(1, 'VPN')
$VPN.AddOption('NB', 'Netbird', 'Netbird.sh')
$VPN.AddOption('TS', 'Tailscale', 'Tailscale.sh')
$Menu.AddSection($VPN)

#Management Tools go here
$Management = [MenuSection]::New(2, 'Management Interfaces')
$Management.AddOption('C', 'Cockpit', 'ins_Cockpit.sh')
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

function Install-Package {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$PackageName
    )

    # 1. Read the OS Release file to find the Distribution ID
    $OSReleaseContent = Get-Content /etc/os-release -ErrorAction SilentlyContinue
    if (-not $OSReleaseContent) {
        Write-Error "ERROR: Cannot read /etc/os-release. Ensure this script is running on Linux."
        return $false
    }

    # Find the line containing ID= and extract just the value after "="
    $IDLine = $OSReleaseContent | Where-Object { $_ -match '^ID=' }
    if (-not $IDLine) {
        Write-Error "ERROR: Distribution ID not found in /etc/os-release."
        return $false
    }

    # Extract the distribution name (e.g., "ubuntu" from "ID=ubuntu")
    $ID = $IDLine -replace '.*ID=', ''


    # 2. Use a switch statement to determine PM and arguments
    switch ($ID) {
        "ubuntu"     {
            $PM = "apt"
            $PMArgs = @("-y")
            break
        }
        "debian"     {
            $PM = "apt"
            $PMArgs = @("-y")
            break
        }
        "linuxmint"  {
            $PM = "apt"
            $PMArgs = @("-y")
            break
        }
        "elementary" {
            $PM = "apt"
            $PMArgs = @("-y")
            break
        }
        "fedora"     {
            $PM = "dnf"
            $PMArgs = @("-y")
            break
        }
        { $_ -eq "rhel", "centos",  "rocky",  "almalinux" } {
            $PM = "dnf"
            $PMArgs = @("-y")
            break
        }
        { $_ -eq "opensuse-tumbleweed",  "opensuse-leap",  "sles" } {
            $PM = "zypper"
            $PMArgs = @("--non-interactive", "install")
            break
        }
        default {
            Write-Error "ERROR: Unsupported distribution detected: ID=$ID"
            return $false
        }
    }

    # 3. Check if the determined package manager command exists
    if (-not (Get-Command $PM -ErrorAction SilentlyContinue)) {
        Write-Error "ERROR: Expected package manager '$PM' for ID=$ID, but it is not installed."
        return $false
    }

    # 4. Execute the installation command using the detected PM
    & sudo $PM install $PMArgs @($PackageName)

    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n[SUCCESS] Installation of $($PackageName) completed." -ForegroundColor Green
        return $true
    } else {
        Write-Error "Installation failed. Check permissions or package name."
        return $false
    }
}

$Menu = [Menu]::New('APP INSTALLER')
$Apps = [MenuSection]::New(1, 'AVAILABLE PACKAGES')

# Windows-style Scoop equivalents (Scoop) replaced by Linux package managers
$Apps = [MenuSection]::New(1, 'AVAILABLE APPLICATIONS')
$Apps.AddOption('1', 'Podman', 'Install-Package podman')
$Apps.AddOption('2', 'zsh', 'Install-Package zsh')
$Apps.AddOption('3', 'Kitty', 'Install-Package kitty')
$Apps.AddOption('4', 'Alacritty', 'Install-Package alacritty')
$Apps.AddOption('5', 'Zellij', 'Install-Package zellij')
$Apps.AddOption('6', 'Btop', 'Install-Package btop')
$Apps.AddOption('7', 'Neovim', 'Install-Package nvim')
$Apps.AddOption('8', 'Glances', 'Install-Package glances')
$Apps.AddOption('9', 'VLC', 'Install-Package vlc')
$Apps.AddOption('10', 'LSD', 'Install-Package lsd')
$Apps.AddOption('11', 'Handbrake', 'Install-Package HandBrake')
$Apps.AddOption('12', '7zip', 'Install-Package p7zip')
$Apps.AddOption('13', 'UFW', 'Install-Package ufw')
$Apps.AddOption('14', 'Firewalld', 'Install-Package firewalld')
$Apps.AddOption('15', 'Firefox', 'Install-Package ')
$Apps.AddOption('16', 'Thunderbird', 'Install-Package vivaldi')
$Apps.AddOption('17', 'Virtual Machine Manager', 'Install-Package virt-manager')
$Apps.AddOption('18', 'Fresh Editor', 'Install-Package fresh')
$Apps.AddOption('19', 'Micro', 'Install-Package micro')
$Apps.AddOption('20', 'yazi', 'Install-Package yazi')
$Apps.AddOption('21', 'MPV', 'Install-Package mpv')
$Apps.AddOption('22', 'Rclone', 'Install-Package rclone')
$Apps.AddOption('B', 'Go Back', '../bin/Dployy.ps1')
$Apps.AddOption('Q', 'Quit', 'q')
$Menu.AddSection($Apps)

# --- Main Loop ---
While ($True) {
    if ($FirstRun) { Clear-Host; $FirstRun = $false }
    $Menu.Draw()
    $Selection = $Menu.ReadResponse("Pick an option from the list above or press 'q' to quit", 'Callback')
    If ($Selection -eq 'q') {
        Break
    }
    Else {
        "Executing Script: $($Selection)"
        Invoke-Expression $Selection
    }
}

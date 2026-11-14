#!/usr/bin/env zsh

# Install Home Assistant via Container/Launchd equivalent
# Usage: ./install_service.sh <service_name>

SERVICE_NAME=$1
QUADLET_FILE="quadlets/${SERVICE_NAME}.container"
PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_NAME="${SERVICE_NAME}.plist"
PLIST_FILE="$PLIST_DIR/${PLIST_NAME}"

if [ -z "$SERVICE_NAME" ]; then
    echo -e "[!] Usage: $0 <service_name>"
    exit 1
fi

echo -e "[+] Starting installation for $SERVICE_NAME on macOS (container)..."

# 1. Pull container image
echo -e "[+] Pulling container image: ghcr.io/home-assistant/home-assistant:stable"
container pull "ghcr.io/home-assistant/home-assistant:stable" || { 
    echo -e "[!!] Failed to pull image. Check your image name."
    exit 1
}

# 2. Setting up folder structure
echo -e "[+] Setting up folder structure in $HOME/srv/$SERVICE_NAME"
mkdir -p "$HOME/srv/$SERVICE_NAME"

# 3. Copy Quadlet definition (Configuration)
if [ -f "quadlets/${SERVICE_NAME}.container" ]; then
    echo -e "[+] Copying Quadlet configuration from quadlets/${SERVICE_NAME}.container to $HOME/.config/containers/systemd/"
    cp -vf quadlets/${SERVICE_NAME}.container "$HOME/.config/containers/systemd/"
else
    echo -e "[!!] Error: Quadlet file quadlets/${SERVICE_NAME}.container not found! Cannot proceed with service definition."
    exit 1
fi

# 4. Generate launchd plist file (The startup definition)
echo -e "[+] Generating $PLIST_NAME file for launchd..."
cat <<EOL > "$PLIST_FILE"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${SERVICE_NAME}</string>
    <key>ProgramArguments</key>
    <array>
        <string>/usr/local/bin/container</string>
        <string>run</string>
        <array>
            <string>-d</string>
            <string>--name</string>
            <string>${SERVICE_NAME}</string>
            <string>--config</string>
            <string>/$HOME/.config/containers/systemd/${SERVICE_NAME}.container</string>
        </array>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/${SERVICE_NAME}.out</string>
    <key>StandardErrorPath</key>
    <string>/tmp/${SERVICE_NAME}.err</string>
</dict>
</plist>
EOL

# 5. Loading the service
echo -e "[+] Loading $PLIST_NAME into launchd..."
launchctl load "$PLIST_FILE"

echo -e "[+] $SERVICE_NAME setup complete! The service should start automatically on next login."
echo -e "[!!] You can check status with: launchctl list | grep $SERVICE_NAME"
#!/usr/bin/env zsh

# Service installer script for [SERVICE_NAME]
SERVICE_NAME="[SERVICE_NAME]"
PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_NAME="${SERVICE_NAME}.plist"
PLIST_FILE="$PLIST_DIR/${PLIST_NAME}"

if [ -z "$SERVICE_NAME" ]; then
    echo -e "[!] Usage: $0 <service_name>"
    exit 1
fi

echo -e "[+] Starting installation for $SERVICE_NAME on macOS (container)..."

# 1. Pull container image
echo -e "[+] Pulling container image: ${SERVICE_NAME}/latest"
podman pull "${SERVICE_NAME}:latest" || { 
    echo -e "[!!] Failed to pull image. Check your image name."
    exit 1
}

# 2. Setting up folder structure
echo -e "[+] Setting up folder structure in $HOME/srv/$SERVICE_NAME"
mkdir -p "$HOME/srv/$SERVICE_NAME"

# 3. Generate launchd plist file (The startup definition)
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
        <string>/usr/local/bin/podman</string>
        <string>run</string>
        <array>
            <string>-d</string>
            <string>--name</string>
            <string>${SERVICE_NAME}</string>
            <string>--volume</string>
            <string>${SERVICE_NAME}/config:/config</string>
            <string>--volume</string>
            <string>${SERVICE_NAME}/cache:/cache</string>
            <string>--volume</string>
            <string>${SERVICE_NAME}/Downloads:/Downloads</string>
            <string>${SERVICE_NAME}:latest</string>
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

# 4. Loading and Starting the service
echo -e "[+] Loading and starting $PLIST_NAME into launchd..."
launchctl load "$PLIST_FILE"
launchctl start "$SERVICE_NAME"

echo -e "[+] $SERVICE_NAME setup complete! The service should start automatically on next login."
echo -e "[!!] You can check status with: launchctl list | grep $SERVICE_NAME"

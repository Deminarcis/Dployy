#!/usr/bin/env zsh

# Dployy Apple Container Deployment Script
# This script defines and manages the lifecycle of containers using Apple's native container tool.

# Configuration
CONTAINER_TOOL="/usr/local/bin/container"
DEPLOY_DIR="$HOME/srv"
LAUNCH_AGENT_DIR="$HOME/Library/LaunchAgents"

# Usage: ./manage_container.sh <service_name> <image_name> [args...]
# Example: ./manage_container.sh nextcloud docker.io/nextcloud:latest -p 8080:80

SERVICE_NAME=$1
IMAGE_NAME=$2
shift 2
EXTRA_ARGS=$@

if [[ -z "$SERVICE_NAME" || -z "$IMAGE_NAME" ]]; then
    echo "Usage: $0 <service_name> <image_name> [additional_args...]"
    exit 1
fi

PLIST_FILE="${LAUNCH_AGENT_DIR}/${SERVICE_NAME}.plist"

# Function to pull the image
pull_image() {
    echo "[+] Pulling image: $IMAGE_NAME"
    $CONTAINER_TOOL pull "$IMAGE_NAME" || {
        echo "[!] Failed to pull image. Please check your internet connection or image name."
        exit 1
    }
}

# Function to deploy/update the container
deploy_container() {
    echo "[+] Deploying $SERVICE_NAME..."

    # 1. Pull latest image
    pull_image

    # 2. Ensure deployment directory exists
    mkdir -p "$DEPLOY_DIR/$SERVICE_NAME"

    # 3. Stop and remove existing container if it exists
    echo "[+] Cleaning up old container instance..."
    $CONTAINER_TOOL stop "$SERVICE_NAME" 2>/dev/null
    $CONTAINER_TOOL rm "$SERVICE_NAME" 2>/dev/null

    # 4. Generate or Update the launchd plist
    echo "[+] Configuring launchd service..."
    cat <<EOL > "$PLIST_FILE"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${SERVICE_NAME}</string>
    <key>ProgramArguments</key>
    <array>
        <string>${CONTAINER_TOOL}</string>
        <string>run</string>
        <string>-d</string>
        <string>--name</string>
        <string>${SERVICE_NAME}</string>
        ${EXTRA_ARGS// / \n}
        <string>${IMAGE_NAME}</string>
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

    # Note: The replacement above ${EXTRA_ARGS// / \n} is a bit naive for XML, 
    # but it's a shell script. A better way is to pass args via a wrapper script 
    # or use a more robust XML generator. For simplicity in this example, 
    # I will use a wrapper script for the actual execution.
}

# For a more robust solution that handles arguments well in a plist, 
# we will use a wrapper script.

CREATE_WRAPPER_SCRIPT() {
    local wrapper_path="$DEPLOY_DIR/$SERVICE_NAME/run.sh"
    echo "[+] Creating wrapper script at $wrapper_path"
    mkdir -p "$(dirname "$wrapper_path")"

    cat <<EOL > "$wrapper_path"
#!/bin/zsh
# Wrapper for $SERVICE_NAME
$CONTAINER_TOOL run -d --name "$SERVICE_NAME" $EXTRA_ARGS "$IMAGE_NAME"
EOL
    chmod +x "$wrapper_path"
    echo "$wrapper_path"
}

# Re-implementing deploy_container with the wrapper
deploy_with_wrapper() {
    echo "[+] Deploying $SERVICE_NAME with wrapper..."
    
    pull_image
    mkdir -p "$DEPLOY_DIR/$SERVICE_NAME"
    
    $CONTAINER_TOOL stop "$SERVICE_NAME" 2>/dev/null
    $CONTAINER_TOOL rm "$SERVICE_NAME" 2>/dev/null

    WRAPPER_PATH=$(CREATE_WRAPPER_SCRIPT)

    cat <<EOL > "$PLIST_FILE"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${SERVICE_NAME}</string>
    <key>ProgramArguments</key>
    <array>
        <string>$WRAPPER_PATH</string>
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

    # Create a symlink in the deployment directory to the plist for easy access
    echo "[+] Creating symlink to plist in $DEPLOY_DIR/$SERVICE_NAME"
    ln -sf "$PLIST_FILE" "$DEPLOY_DIR/$SERVICE_NAME/service.plist"

    # Create a README for the deployment directory
    echo "[+] Creating README.md in $DEPLOY_DIR/$SERVICE_NAME"
    cat <<EOL > "$DEPLOY_DIR/$SERVICE_NAME/README.md"
# ${SERVICE_NAME} Deployment

This directory contains the deployment files for the **${SERVICE_NAME}** service.

## Files in this directory

- **[run.sh](./run.sh)**: The executable wrapper script used to start the container. This is what \`launchd\` executes.
- **[service.plist](./service.plist)**: A symbolic link to the actual \`launchd\` configuration file located in \`~/Library/LaunchAgents/\`.

## Management

To update this service or change its configuration, run the deployment script with your new parameters:

\`\`\`bash
./manage_container.sh ${SERVICE_NAME} <image_name> [additional_args...]
\`\`\`

## Logs

Logs for this service can be found at:
- Standard Output: \`/tmp/${SERVICE_NAME}.out\`
- Standard Error: \`/tmp/${SERVICE_NAME}.err\`
EOL

    echo "[+] Loading service into launchd..."
    launchctl unload "$PLIST_FILE" 2>/dev/null
    launchctl load "$PLIST_FILE"

    echo "[+] $SERVICE_NAME deployed successfully!"
}

deploy_with_wrapper

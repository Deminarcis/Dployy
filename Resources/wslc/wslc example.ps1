# wslc-startup-advanced.ps1
# Description: Advanced WSLc startup script supporting GPU compute and persistent volume mounts.

# 1. Define declarative container arrays (Mimicking a multi-unit Quadlet architecture)
$Containers = @(
    @{
        Name  = "ollama-ai"
        Image = "ollama/ollama:latest"
        # --gpus all routes your NVIDIA graphics card straight to the container
        # -v mounts your local Windows directory into the container via VirtioFS
        Args  = "--gpus all -p 11434:11434 -v C:/wslc-data/ollama:/root/.ollama"
    },
    @{
        Name  = "jup-notebook"
        Image = "tensorflow/tensorflow:latest-gpu-jupyter"
        Args  = "--gpus all -p 8888:8888 -v C:/wslc-data/notebooks:/tf/notebooks"
    }
)

# 2. Safely cycle the states and execute
foreach ($App in $Containers) {
    Write-Output "Preparing service for container: $($App.Name)..."

    # Teardown legacy instances to free ports/locks
    & wslc container stop $App.Name 2>$null
    & wslc container rm $App.Name 2>$null

    # Build the run string
    # -d detaches the container to keep it persistently executing in the background
    $ArgumentList = "run -d --name $($App.Name) $($App.Args) $($App.Image)"

    Write-Output "Spawning daemon: wslc $ArgumentList"
    Invoke-Expression "wslc $ArgumentList"
}

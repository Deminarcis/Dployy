## Dployy
---

A toolbox to make system tweaks easier and to make self hosting accessible, for beginners and veterans alike.
Something approachable for everyone. because not everyone has a networking degree or worked as a sysadmin. But everyone needs their own space away from big tech.

This project uses containers to delpoy services to make sure that execution is consistent across platforms. Easy to approach and does it's best to behave like a native part of the system you are running.
There is  also the added benefit of not needing dedicated infrastructure and hardware. You can host on whatever you have or whatever you want!

Bulk of this is written in powershell as an easy target to execute in any desktop shell and is the only external dependency of this project at time of writing.
The tools listed in the Self Hosted section will execute in your system's preferred or most common language. This means:

---

### Self Hosting

- #### Windows:

Scripts belonging to the self hosted section are written in powershell and still expect powershell core (pwsh) to function. A powershell script will run on startup and leverage wlsc to provision and start your container. If there is a better way i'd like to hear it as wslc is in it's infancy at time of writing
There is no optional gui at this point in time for windows as one doesn't exist at time of writing that isn't a pain in the ass to set up.


- #### Linux:

Scripts belonging to the self hosted section are written in shellscript. They are tested on zsh but will execute using bash. Containers are defined as quadlets and will use podman to run. These containers are rootless and integrate specifically with systemd. as it is the most common init system these scripts will assume you have systemd.
Pods is also available in this tool as an optional gui for managing container.


- #### Macos:

Scripts belonging to the self hosted section are written in shellscript. Apple Containers are configured with per-service shell definitions and registered as user LaunchAgents, which start at login. See [the Apple Containers and launchd workflow](Scripts/MacOS/containers/README.md) for setup, update, and lifecycle commands.
Davit is also provided as an optional gui if you need one



Tested with:
- Windows 11 25H2 Pro and WSL2 (3.x)
- MacOS 27 (confirmed working on v26 and v15)
- Fedora 45 (confirmed working on 44 and 43)

You need Powershell 7+ to run this.

#### Notes:

The Resources folder included provides documentation on how I have built things in case you want to extend the features yourself.
This folder also has scripts and config files that I may use to enable things on your PC (custom pwsh behaviour or zsh features/behaviour) It will also provide code samples in case you need to make changes to self hosted components it sets up.

Linux testing does not take place on distros that I dont use daily. However a reasonable amount of care is taken so that this tool should work on anything that has the following things installed:

- bash
- zsh
- systemd
- podman
- pwsh
- homebrew
- flatpak

Thank you to [Hayden Barnes](https://boxofcables.dev) for the guide on custom WSL kernels, allowing QEMU to be used in a container
No modification is made to the WSL2 Kernel included that is not described in the guide included. My build scripts can be found in [this repo](https://github.com/Deminarcis/WSL2-Kernel-KVM), the build included in this repo will be whatever is newest from Microsoft's sources based on the update of the other repo.
*The custom kernel should no longer be needed as insmod and modprobe are now available in the WSL2 kernel. However this is still included and maintained for those who want to use it. And fort hose that amy wish to build their own newer kernel*

If installing this in a VM please use KVM/QEMU (Regular QEMU should be ok, Gnome Boxes and UTM should also work fine), Hyper-V or VMWare. Some features of the custom kernel offered in the installer will not work with Virtualbox as it does not properly support SLAT.

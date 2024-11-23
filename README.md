# My journey through nixos config

helped by Ultimate Nix Flakes Guide video by **vimjoyer**

The silly little me decided to do an install of Nixos without any desktop environment (teehee)

To first step is to connect to the wifi, it can be done by
- making sure the line networking.networkmanager.enable = true; is present in the config.nix file
- running the command nmcli device wifi connect <SSID> password <password>
And boom you have acces to internet and can rebuild your system (internet is needed to download packages)

The first step i did was to (download git and neovim) enable flakes with the command  **

Then I created a folder in my home directory and initializing the flake with the *nix flake init* command

then I moved my configuration files in this directory *sudo mv /etx/nixos/\* /Path/to/flake/folder *

rebuild system by using * cd /Path/to/flake/folder * followed by *sudo nixos-rebuild switch --flake .*

## Problems encountered

### Encoutered a problem where grub is not accessible on firmware settings
fixed by installing efibootmgr (to be able to see if the entry exists without having to reboot) and running the command *sudo nixos-rebuild switch --install-bootloader --flake .*

### Usb drive automount
solved by enabling udisks2 daemon, installing udiskie and adding *udiskie &* to hyprland starting script 


## Roadmap
1. Installing hyprland
2. Setting up home manager the standalone way
3. go off the rails


## Hyprland
 
Hyprland was added and successfully configured
to access it use *Hyprland* command

## Configure the Nvidia GPU
see the nvidia.nix file (config done for offload mode)

## Home-manager
followed the [standalone installation](https://nix-community.github.io/home-manager/index.xhtml#sec-install-standalone) in the home-manager manual

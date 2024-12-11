{ pkgs, ... }:
{

  hardware.graphics = { 
    enable = true;
    enable32Bit = true;
  };

  # works in both wayland and X11
  services.xserver.videoDrivers = ["nvdia"];
  # services.xserver.videoDrivers = ["amdgpu"];

  hardware.nvidia.modesetting.enable = true;

  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };

    #To find the busses use the command *nix shell nixpkgs#pciutils -c lspci | grep ' VGA '*

    #Integrated
    intelBusId = "PCI:0:02:0";
    # AmdBusId = "PCI:0:0:0";
    
    # dedicated
    nvidiaBusId = "PCI:01:0:0";
  };
}

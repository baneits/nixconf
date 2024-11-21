{ pkgs, ... }:
{

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
  };
  # hardware.opengl has beed changed to hardware.graphics
  # Not yet (true in unstable and from 24.11)
  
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
    # AmdBusID = "PCI:0:0:0";
    
    # dedicated
    nvidiaBusID = "PCI:01:0:0";
  };
}

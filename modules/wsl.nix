# Anything that only makes sense under WSL.
{
  wsl.enable = true;
  wsl.defaultUser = "nixos";

  # GPU acceleration through the Windows driver.
  environment.sessionVariables = {
    LD_LIBRARY_PATH = [
      "/run/opengl-driver/lib"
      "/usr/lib/wsl/lib"
    ];
    GALLIUM_DRIVER = "d3d12";
    NODEVICE_SELECT = "1";
  };
}

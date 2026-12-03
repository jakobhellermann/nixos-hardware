{ lib, ... }:

{
  options.hardware.dell-xps-14-da14260.rgbCamera.antibanding = lib.mkOption {
    default = "auto";
    type = lib.types.enum [
      "auto"
      "50"
      "60"
      "off"
    ];
    description = ''
      Flicker compensation of the RGB camera's auto exposure (`icamerasrc`
      `antibanding-mode`). Set it to the mains frequency (`"50"` in Europe,
      `"60"` in North America) if lamps cause stripes that roll through the
      image.
    '';
  };
}

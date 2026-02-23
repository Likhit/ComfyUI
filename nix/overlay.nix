# Overlay that adds ComfyUI and its missing Python dependencies to nixpkgs.
#
# This overlay does NOT set cudaSupport or allowUnfree — it inherits
# whatever config the consumer's nixpkgs instance was instantiated with.
# The comfyui package will assert if cudaSupport/allowUnfree are missing.
#
# Usage from flake.nix:
#   overlays.default = import ./nix/overlay.nix flakeSrc;
#
# where flakeSrc is the ComfyUI source tree (typically `self`).

flakeSrc:

final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyfinal: pyprev: {
      comfy-kitchen = pyfinal.callPackage ./python-packages/comfy-kitchen.nix { };
      comfy-aimdo = pyfinal.callPackage ./python-packages/comfy-aimdo.nix { };
      comfyui-frontend-package = pyfinal.callPackage ./python-packages/comfyui-frontend-package.nix { };
      comfyui-workflow-templates = pyfinal.callPackage ./python-packages/comfyui-workflow-templates.nix { };
      comfyui-embedded-docs = pyfinal.callPackage ./python-packages/comfyui-embedded-docs.nix { };
      spandrel = pyfinal.callPackage ./python-packages/spandrel.nix { };
    })
  ];

  comfyui = final.callPackage ./comfyui.nix { src = flakeSrc; };
}

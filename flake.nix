{
  description = "ComfyUI - A powerful and modular diffusion model GUI and backend";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";

      # Standalone nixpkgs instance with CUDA + unfree enabled.
      # Used for `nix build`, `nix run`, and `nix develop`.
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          cudaSupport = true;
        };
        overlays = [ self.overlays.default ];
      };
    in
    {
      # --- Composable output ---
      # Consumers apply this overlay to THEIR nixpkgs, where their own
      # nixpkgs.config controls cudaSupport / allowUnfree.
      overlays.default = import ./nix/overlay.nix self;

      # --- Standalone outputs (CUDA pre-enabled) ---
      packages.${system}.default = pkgs.comfyui;

      devShells.${system}.default = pkgs.mkShell {
        packages = [
          (pkgs.python3.withPackages (ps: with ps; [
            torch torchvision torchaudio torchsde
            numpy einops transformers tokenizers sentencepiece
            safetensors aiohttp yarl pyyaml pillow scipy tqdm
            psutil alembic sqlalchemy av requests
            comfy-kitchen comfy-aimdo
            comfyui-frontend-package comfyui-workflow-templates
            comfyui-embedded-docs
            kornia spandrel pydantic pydantic-settings
            pyopengl pyopengl-accelerate glfw
          ]))
        ];
      };
    };
}

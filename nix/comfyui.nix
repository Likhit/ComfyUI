{
  lib,
  stdenv,
  python3,
  makeWrapper,
  src,
  config ? { },
}:

let
  cudaSupport = config.cudaSupport or false;
  allowUnfree = config.allowUnfree or false;

  python = python3.withPackages (ps: with ps; [
    # Core dependencies
    torch
    torchvision
    torchaudio
    torchsde
    numpy
    einops
    transformers
    tokenizers
    sentencepiece
    safetensors
    aiohttp
    yarl
    pyyaml
    pillow
    scipy
    tqdm
    psutil
    alembic
    sqlalchemy
    av
    requests

    # ComfyUI-specific packages
    comfy-kitchen
    comfy-aimdo
    comfyui-frontend-package
    comfyui-workflow-templates
    comfyui-embedded-docs

    # Non-essential but included
    kornia
    spandrel
    pydantic
    pydantic-settings
    pyopengl
    pyopengl-accelerate
    glfw
  ]);
in

assert lib.assertMsg cudaSupport ''
  ComfyUI: CUDA support is required but not enabled.
  Set nixpkgs.config.cudaSupport = true in your NixOS configuration,
  or use the flake's packages.default output which has CUDA pre-enabled.
'';

assert lib.assertMsg allowUnfree ''
  ComfyUI: CUDA dependencies require allowUnfree = true.
  Set nixpkgs.config.allowUnfree = true in your NixOS configuration,
  or use the flake's packages.default output which has this pre-enabled.
'';

stdenv.mkDerivation {
  pname = "comfyui";
  version = "0.14.1";

  src = lib.cleanSource src;

  dontBuild = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/comfyui $out/bin

    # Copy the application source
    cp -r . $out/lib/comfyui/

    # Create wrapper script that invokes main.py with the bundled Python
    makeWrapper ${python}/bin/python $out/bin/comfyui \
      --add-flags "$out/lib/comfyui/main.py"

    runHook postInstall
  '';

  meta = with lib; {
    description = "A powerful and modular diffusion model GUI and backend";
    homepage = "https://github.com/comfyanonymous/ComfyUI";
    license = licenses.gpl3;
    platforms = [ "x86_64-linux" ];
    mainProgram = "comfyui";
  };
}

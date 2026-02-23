{
  lib,
  buildPythonPackage,
  fetchurl,
}:

buildPythonPackage rec {
  pname = "comfy-kitchen";
  version = "0.2.7";
  format = "wheel";

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/f8/65/d483613734d0b9753bd9bfa297ff334cb2c7766e82306099db6b259b4e2c/comfy_kitchen-0.2.7-py3-none-any.whl";
    hash = "sha256-+PqlebadMx0vHqwJ6WqVWGwqa5WKVLwZ5/HBp3hS3TY=";
  };

  pythonImportsCheck = [ "comfy_kitchen" ];

  meta = with lib; {
    description = "Fast diffusion kernels for ComfyUI";
    homepage = "https://github.com/Comfy-Org/comfy-kitchen";
    license = licenses.gpl3;
  };
}

{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage rec {
  pname = "comfyui-frontend-package";
  version = "1.39.14";
  pyproject = true;

  src = fetchPypi {
    pname = "comfyui_frontend_package";
    inherit version;
    hash = "sha256-4hQfTUhZR7zBg5WBJDy9oNfxlh7iTyhnQldxJGPsnAo=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "comfyui_frontend_package" ];

  meta = with lib; {
    description = "Web frontend bundle for ComfyUI";
    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
    license = licenses.gpl3;
  };
}

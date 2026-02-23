{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
}:

buildPythonPackage rec {
  pname = "comfyui-embedded-docs";
  version = "0.4.1";
  pyproject = true;

  src = fetchPypi {
    pname = "comfyui_embedded_docs";
    inherit version;
    hash = "sha256-Xq1Smz36mnxrptXW5C1rEX9ZH9RGn85XoebyzGtKvxA=";
  };

  build-system = [ setuptools ];

  pythonImportsCheck = [ "comfyui_embedded_docs" ];

  meta = with lib; {
    description = "Embedded documentation data for ComfyUI";
    homepage = "https://github.com/Comfy-Org/embedded-docs";
    license = licenses.gpl3;
  };
}

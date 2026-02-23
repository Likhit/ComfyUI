{
  lib,
  buildPythonPackage,
  fetchurl,
  autoPatchelfHook,
  stdenv,
}:

buildPythonPackage rec {
  pname = "comfy-aimdo";
  version = "0.2.0";
  format = "wheel";

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/51/62/a80c34dd48c98e597fa1557a15467c0fc3d9158075e234f5ef4e6027113f/comfy_aimdo-0.2.0-cp39-abi3-manylinux1_x86_64.manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_5_x86_64.whl";
    hash = "sha256-INIPgft6JDWc3bNhL1RMoZKRz61SPrCyhqZICw/Pzc4=";
  };

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [ stdenv.cc.cc.lib ];

  pythonImportsCheck = [ "comfy_aimdo" ];

  meta = with lib; {
    description = "VRAM management for ComfyUI";
    homepage = "https://github.com/Comfy-Org/comfy-aimdo";
    license = licenses.gpl3;
    platforms = [ "x86_64-linux" ];
  };
}

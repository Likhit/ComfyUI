{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  torch,
  torchvision,
  safetensors,
  numpy,
  einops,
  typing-extensions,
}:

buildPythonPackage rec {
  pname = "spandrel";
  version = "0.4.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-/vpOqWbGpbdiHc8k8+IGKlqWo5XIvty1cPtVlx/cvMs=";
  };

  build-system = [ setuptools ];

  dependencies = [
    torch
    torchvision
    safetensors
    numpy
    einops
    typing-extensions
  ];

  doCheck = false;

  pythonImportsCheck = [ "spandrel" ];

  meta = with lib; {
    description = "Library for loading and running pre-trained image super-resolution models";
    homepage = "https://github.com/chaiNNer-org/spandrel";
    license = licenses.mit;
  };
}

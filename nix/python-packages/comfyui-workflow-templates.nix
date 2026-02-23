{
  lib,
  buildPythonPackage,
  fetchPypi,
  fetchurl,
  setuptools,
}:

let
  # Sub-packages that comfyui-workflow-templates depends on.
  # All are pure-Python data packages with no dependencies of their own.
  templates-core = buildPythonPackage rec {
    pname = "comfyui-workflow-templates-core";
    version = "0.3.145";
    format = "wheel";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/f2/7d/13ff0417b6dd2679a56877886eb0c825fdec981c9339982b270acb418f6c/comfyui_workflow_templates_core-0.3.145-py3-none-any.whl";
      hash = "sha256-RN9+VXO/RzCp5V1hkK9ELOckOTYCUNciKo1cgEIlzOk=";
    };
    pythonImportsCheck = [ "comfyui_workflow_templates_core" ];
    meta.license = lib.licenses.mit;
  };

  templates-media-api = buildPythonPackage rec {
    pname = "comfyui-workflow-templates-media-api";
    version = "0.3.53";
    format = "wheel";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/dd/1c/709f386d9aac1aa17766dd6d4b94dbc425fad1acde7eb67628664bfe5425/comfyui_workflow_templates_media_api-0.3.53-py3-none-any.whl";
      hash = "sha256-TLD4uxewWBNljAfWw480b0BSwdUgk3YuEQyaDTnCyEc=";
    };
    pythonImportsCheck = [ "comfyui_workflow_templates_media_api" ];
    meta.license = lib.licenses.mit;
  };

  templates-media-video = buildPythonPackage rec {
    pname = "comfyui-workflow-templates-media-video";
    version = "0.3.49";
    format = "wheel";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/1b/41/678f247f8007f40b92e8ff42bf1152c6b21937b6fad7d1fd3ef6e562fab3/comfyui_workflow_templates_media_video-0.3.49-py3-none-any.whl";
      hash = "sha256-xdfaYyyeOAqCdh4UIZ4iZiH3JmL3SQIHpYuXdDx2G3Y=";
    };
    pythonImportsCheck = [ "comfyui_workflow_templates_media_video" ];
    meta.license = lib.licenses.mit;
  };

  templates-media-image = buildPythonPackage rec {
    pname = "comfyui-workflow-templates-media-image";
    version = "0.3.90";
    format = "wheel";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/de/76/53c62e0627f13865386ad31fcb3cfbc80169e6e3e4ea8c65bf5fb11b6fde/comfyui_workflow_templates_media_image-0.3.90-py3-none-any.whl";
      hash = "sha256-77cBHBqA8jLfoVF46phLFDhDqk+pRl6ihA3O86endZ0=";
    };
    pythonImportsCheck = [ "comfyui_workflow_templates_media_image" ];
    meta.license = lib.licenses.mit;
  };

  templates-media-other = buildPythonPackage rec {
    pname = "comfyui-workflow-templates-media-other";
    version = "0.3.121";
    format = "wheel";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/ff/89/b283505aaaf00156523e1e05f6ada7acc20ea19c52980da11361b55b8909/comfyui_workflow_templates_media_other-0.3.121-py3-none-any.whl";
      hash = "sha256-HtBD+58qInSD6EEm55MbKBY15AD7990TiycLNDIDNh0=";
    };
    pythonImportsCheck = [ "comfyui_workflow_templates_media_other" ];
    meta.license = lib.licenses.mit;
  };
in

buildPythonPackage rec {
  pname = "comfyui-workflow-templates";
  version = "0.8.43";
  pyproject = true;

  src = fetchPypi {
    pname = "comfyui_workflow_templates";
    inherit version;
    hash = "sha256-XFwoSLDSp6h8/UKEg3J++PR8gVfZ1fEmrz0MBoEK60A=";
  };

  build-system = [ setuptools ];

  dependencies = [
    templates-core
    templates-media-api
    templates-media-video
    templates-media-image
    templates-media-other
  ];

  pythonImportsCheck = [ "comfyui_workflow_templates" ];

  meta = with lib; {
    description = "Workflow template data for ComfyUI";
    homepage = "https://github.com/Comfy-Org/workflow_templates";
    license = licenses.gpl3;
  };
}

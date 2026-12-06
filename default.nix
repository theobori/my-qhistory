{
  lib,
  stdenvNoCC,
  qhistory,
}:
stdenvNoCC.mkDerivation {
  pname = "my-qhistory";
  version = "0.0.1";

  src = ./.;

  nativeBuildInputs = [
    qhistory
  ];

  buildPhase = ''
    runHook preBuild

    mkdir -p ./my-qhistory
    qhistory \
      --source-directory ./statistics \
      --destination-directory ./my-qhistory \
      --title "My qhistory" \
      --verbose

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    cp -r ./my-qhistory $out

    runHook postInstall
  '';

  meta = {
    description = "My qhistory";
    homepage = "https://github.com/theobori/my-qhistory";
    license = lib.licenses.gpl3Plus;
  };
}

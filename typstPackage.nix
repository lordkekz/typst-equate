{
  buildTypstPackage,
  typstPackages,
}:
buildTypstPackage (finalAttrs: {
  pname = "equate";
  version = "0.3.2";
  src = ./.;
  typstDeps = with typstPackages; [];
})

{
  lib,
  buildGoModule,
  version,
}:
buildGoModule {
  pname = "wireproxy";
  inherit version;

  src = ../.;
  vendorHash = "sha256-af/NaoxCcGF5hrodvWSTRbGpXRGxoEVEiP07On0t5fg=";

  subPackages = [ "cmd/wireproxy" ];

  env.CGO_ENABLED = 0;
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  meta = {
    description = "WireGuard client that exposes itself as a SOCKS5/HTTP proxy";
    homepage = "https://github.com/windtf/wireproxy";
    license = lib.licenses.isc;
    mainProgram = "wireproxy";
  };
}

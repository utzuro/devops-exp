{...}:
{
  services.kubernetes = {
    # This will run several systemd services
    # `kubectl cluster-info` to check
    roles = ["master" "worker"];
  };
}

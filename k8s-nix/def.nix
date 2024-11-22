{...}:
{
  services.kubernetes = {
    # This will run several systemd services
    roles = ["master" "worker"];
  };
}

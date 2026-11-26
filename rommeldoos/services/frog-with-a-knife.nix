{ ... }:
{
  systemd.services.frog-with-a-knife = {
    script = ''
      cd Frog-With-A-Knife;

      echo "Pulling secrets";
      cd ../Frog-With-A-Knife-Token;
      git pull;
      cd ../Frog-With-A-Knife;

      echo "Copying secrets";
      cp ../Frog-With-A-Knife-Token/prod.env .env
      echo "Pulling code";
      git pull;

      nix develop -c "deno run -A --env-file=.env src/index.ts";
    '';
    serviceConfig = {
      Type = "oneshot";
      User = "root";
      # Prevents the service from automatically starting on rebuild.
      RemainAfterExit = true;
    };
  };
}

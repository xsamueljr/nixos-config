{ ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.samuel = {
    isNormalUser = true;
    description = "samuel";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
  };
}

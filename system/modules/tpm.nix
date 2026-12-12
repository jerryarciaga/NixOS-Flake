{ pkgs, lib, config, ...}:

{

  options.tpm.enable = lib.mkEnableOption "Enable TPM2";
  
  config = lib.mkIf config.tpm.enable {
  
    security.tpm2.enable = true;
    security.tpm2.pkcs11.enable = true;
    security.tpm2.tctiEnvironment.enable = true;
    users.users."jerry".extraGroups = [ "tss" ];
  
  };

}

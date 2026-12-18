{ ... }:

{
	fileSystems."/mnt/WDBlue" = {
		device = "/dev/disk/by-uuid/9b6bdd18-f0fa-4623-9dca-0e7cdfd5afb2";
		fsType = "ext4";
		options = [ "defaults" "nofail" ];
	};
}

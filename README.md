# My Home Manager Installation Config

To use it first you need to install the nix package manager. For normal distributions the built-in Determinate Nix Installer is included, but for Atomic Distributions like Fedora Silerblue you need to type first the following commands:
```
sudo sed -i 's/,ro//' /etc/fstab
sudo rpm-ostree kargs --append='ostree.prepare-root.composefs=0' --reboot
```

Clone the repository and enter it:
```
git clone https://github.com/StableGeorge/homemanager-config
cd homemanager-config
```

Edit home.nix and replace the username with your username:
```
nano home.nix
```

Now just run the script:
```
./setup-home.nix
```

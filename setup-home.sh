#!/usr/bin/env bash

set -euo pipefail

# Enable Flakes and Home Manager
echo "Enabling flakes and nix-command... [1/4]"
mkdir -p ~/.config/nix
echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf

# Setting up Home Manager
echo "Setting up Home Manager... [2/4]"
nix-shell '<home-manager>' -A install
cp ./home.nix ~/.config/home-manager/

echo "Running Home Manager... [3/4]"
home-manager switch

echo "Making up Zsh the Default Shell... [4/4]" 
echo "$(which zsh)" | sudo tee -a /etc/shells
chsh -s $(which zsh)

echo "✅ Done! Home Manager is installed on your system alongside some shell programms."
echo "➡  You can modify ~/home-manager/home.nix to change packages or settings."
echo "   Reboot your PC to apply shell config."

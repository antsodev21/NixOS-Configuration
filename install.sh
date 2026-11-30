#!/bin/bash
#==COPIA-TODO-EN-DONDE-DEBE==#
# Ahora la config de NixOS
sudo cp configuration.nix /etc/nixos/configuration.nix

# Aplico la config
sudo nix-channel --update && sudo nixos-rebuild switch --upgrade

# Copia el archivo de configuracion de Kitty
cp -r config/* ~/.config

fish << 'EOF'
# Instala el gestor de plugins fisher
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher

# Instala plugins adicionales
fisher install jorgebucaran/fisher
fisher install IlanCosman/tide@v6
EOF

# Instala mis programas en flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install org.raspberrypi.rpi-imager ru.linux_gaming.PortProton org.vinegarhq.Sober org.kde.Platform/x86_64/6.10
flatpak remote-add --user --if-not-exists freesmlauncher https://flatpak.freesmlauncher.org/freesmlauncher.flatpakrepo
flatpak install --user freesmlauncher org.freesmlauncher.FreesmLauncher

# Avisa de la existencia de mis apps en AppImage
echo "No olvides instalar las apps : Osu! desde AppImage"

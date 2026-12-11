## Install arch
**Connect internet first**  
**Install**  
curl -fLO https://raw.githubusercontent.com/Duc221Baker/arch-niri/refs/heads/main/arch-install.sh  
bash arch-install.sh  
arch-chroot /mnt  
**Set root password**  
passwd  
**Block nvidia**  
curl -fLO https://raw.githubusercontent.com/Duc221Baker/arch-niri/refs/heads/main/root-block-nvidia.sh  
bash root-block-nvidia.sh  
rm root-block-nvidia.sh  
exit  
umount -R /mnt  
reboot  

## Connect wifi
nmcli device wifi connect *SSID* password *PASSWORD*  
nmcli connection modify *SSID* connection.autoconnect yes  

## Configure user
useradd -m *username*  
passwd *username*  
usermod -aG wheel *username*  
sudo EDITOR=nano visudo  
**Uncomment** *%wheel ALL=(ALL:ALL) ALL*  
**Logout and login with regular user**  
## Configure system
sudo pacman -Syu  
git clone https://github.com/Duc221Baker/arch-niri  
https://github.com/Duc221Baker/niri-config
chmod +x ~/arch-niri/*.sh  
cd arch-niri  
./install-yay.sh  
./keyd.sh  
./intel-gpu.sh  
./disable-hibernate.sh  
./cache-ram.sh  
./zram.sh  
sudo reboot  
## Install & Configure Noctalia Greeter Niri Fonts Audio
cd ~/arch-niri  
./install-niri-noctalia-greeter.sh  
cp ~/niri-config/*.kdl ~/.config/niri/  
./install-gnome-keyring.sh  
./install-fonts.sh  
sudo reboot  
## Install & Configure apps
cd ~/arch-niri  
./reduce-journald-io.sh  
./xdg-portal.sh  
./install-cloud-flare-warp.sh  
./install-apps.sh  
./util.sh  
./setup-gcr-ssh-agent.sh  
./setup-kde-dolphin.sh  
sudo reboot  
## Install apps flatpak
cd ~/arch-niri  
./install-apps-flatpak.sh  

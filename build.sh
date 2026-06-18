#!/bin/bash
# =====================================================================
# Andalas Lite ISO Build Script
# Designed for low-end laptops (Celeron, 2GB RAM)
# Based on Debian Live Build (Bookworm)
# =====================================================================

set -e

# Setup color outputs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Starting Andalas Lite Build Setup ===${NC}"

# Check if running on Debian-based system (for live-build)
if ! command -v debootstrap &> /dev/null || ! command -v lb &> /dev/null; then
    echo -e "${YELLOW}Warning: live-build and debootstrap are required to build the ISO.${NC}"
    echo -e "If you are on Debian/Ubuntu, run: sudo apt install -y live-build squashfs-tools live-boot live-config xorriso isolinux"
fi

# Create live-build project folder
mkdir -p build
cd build

echo -e "${GREEN}Configuring live-build...${NC}"

# Configure live-build for minimum size and RAM efficiency
lb config \
    --mode debian \
    --distribution bookworm \
    --debian-installer false \
    --archive-areas "main contrib non-free non-free-firmware" \
    --apt-recommends false \
    --debootstrap-options "--variant=minbase" \
    --binary-image iso-hybrid \
    --memtest none \
    --firmware-binary true \
    --firmware-chroot true \
    --cache false

# Clean and update configuration directories
mkdir -p config/package-lists
mkdir -p config/includes.chroot/etc/zram-tools
mkdir -p config/includes.chroot/etc/sysctl.d
mkdir -p config/includes.chroot/etc/skel/.config/openbox
mkdir -p config/includes.chroot/etc/skel/.config/tint2
mkdir -p config/includes.chroot/etc/skel/.config/rofi
mkdir -p config/includes.chroot/etc/skel/.config/lxterminal
mkdir -p config/includes.chroot/etc/skel/.mozilla/firefox/andalas.default
mkdir -p config/includes.chroot/usr/share/backgrounds/andalas
mkdir -p config/includes.chroot/usr/local/bin
mkdir -p config/includes.chroot/etc/lightdm
mkdir -p config/hooks/normal

# Sync files from repository to the build directory
echo -e "${GREEN}Syncing configuration files...${NC}"
cp -R ../config/* config/ 2>/dev/null || true

echo -e "${GREEN}Setup completed!${NC}"
echo -e "To compile the ISO, run inside the 'build/' folder:"
echo -e "  ${YELLOW}sudo lb clean --purge${NC}"
echo -e "  ${YELLOW}sudo lb build${NC}"

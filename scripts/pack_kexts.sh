#!/bin/bash
# Usage: scripts/pack_kexts.sh <products/CONFIGURATION dir> <output dir>
# Collects every build under the names used in the OpenCore config.
set -euo pipefail
products="$1"
out="$2"
rm -rf "$out"
mkdir -p "$out"

# "build folder:kext suffix". Sonoma is the 14.4+ build.
for pair in "High Sierra:HighSierra" "Mojave:Mojave" "Catalina:Catalina" "Big Sur:BigSur" \
            "Monterey:Monterey" "Ventura:Ventura" "Sonoma14.0:Sonoma14.0" "Sonoma14.4:Sonoma" \
            "Sequoia:Sequoia" "Tahoe:Tahoe"; do
    cp -R "$products/${pair%%:*}/AirportItlwm.kext" "$out/AirportItlwm_${pair##*:}.kext"
done
cp -R "$products/itlwm.kext" "$out/itlwm.kext"

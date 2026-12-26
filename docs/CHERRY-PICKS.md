# Picked from retropineaple/ForbiddenItlwm

Each commit message records its upstream hash. Upstream docs, tests and unused drivers were dropped. Not compiled or tested.

- Fix EAPOL-Key length check and bound the legacy join handler
- Fix mbuf leaks on rejected frames; drain AWDL transmit and power calls at stop
- Show WPA2/WPA3 transition networks as WPA2; fix two checker bugs
- Fix iwm TX double-free when switching Wi-Fi networks
- Fall back from invalid VHT 160MHz channels before firmware tuning
- Check width permissions in VHT/HT40 channel fallback
- Wi-Fi: rejoin after macOS disconnects
- Fix SHA-256 PTK derivation
- Handle EAPOL key descriptor version 0 in key data
- net80211: check the AP's basic HT MCS set only within our spatial streams
- net80211: ignore a disassoc before the association is complete
- Fix undefined behavior in ether_ifattach
- net80211: reject beacons received off the HT primary channel
- net80211: give the RSN OUI constants static storage
- iwx, iwm: try a failed firmware start again
- iwx, iwm: start the router's duplicate check fresh on every join
- iwm: ignore missed-beacon probes while a scan is running
- iwm: don't let a receive session's error stop send sessions
- assoc req: do not advertise VHT on 2.4 GHz
- Join crowded and 802.1X networks (#69, from runmain's patch)
- Fix input queue use-after-handoff
- Bounds checks for firmware notifications and AP elements

## Left out

- PR #183 / 345b414a (AirDrop for AC 8260): depends on the large experimental `iwm` AWDL backend.
- 9ff9bc5 (stop a scan that never finishes): upstream says it is not tested on hardware; written for an AC 9560.
- WPA3, Tahoe, AppleVTD, throughput and `iwx` work.
- From c328000: the HAL shutdown and log-privacy changes. From cad1841: the Skywalk changes and the A-MSDU reorder.

# Picked from Ersiter/Eric-AirportItlwm

- 23670d4c keep WPA message 4 unencrypted if it is still queued when keys are installed
- 74ddb63b fix out-of-bounds read in find_last_bit
- 8211b21c honor Intel RX timestamp format flags
- c47f3a9e clear firmware alive status before loading
- 49c5cd3c accept early ADDBA while associated
- 2892332a keep RX reorder deadlines under continuous traffic
- e3dea348 sleep/wake power-state handlers (ported by hand to all three controllers)

Left out: features that need the Sequoia/Tahoe stack (WPA3, AirDrop, hotspot, SoftAP, 6 GHz) and fixes for other card families.

# v4: Sequoia and Tahoe

Merged Ersiter/Eric-AirportItlwm up to d695c971 (before the Wi-Fi 7 work), without `iwn`, `iwx` or their firmware. Then added:

- bbe368ec rate-control locking
- 1525049a WCL link authorization before RUN
- 0ec45d4c accept Fast Lane requests so the join does not fail
- 5acaf363 refresh WCL channels after adapter restart

Not included: da8e3b87 (Sequoia scan path) and 292d216c (join target channel), which depend on later refactors.

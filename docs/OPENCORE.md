# Intel 8265 AC build, loaded by OpenCore

This tree supports only the Intel Dual Band Wireless-AC 8265 (PCI `8086:24FD`).

1. Remove old `AirportItlwm` / `itlwm` kexts and their `Kernel -> Add` entries.
2. Copy the builds you need to `EFI/OC/Kexts`, renaming each as in `BundlePath` below.
3. Add the matching entries to `Kernel -> Add`. OpenCore picks one by `MinKernel` / `MaxKernel`.

`itlwm.kext` (with HeliPort) is disabled by default. To use it, enable it and disable the `AirportItlwm` entries.

Keep any other settings your current setup needs.

```xml
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-HighSierra.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>17.99.99</string>
    <key>MinKernel</key><string>17.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Mojave.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>18.99.99</string>
    <key>MinKernel</key><string>18.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Catalina.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>19.99.99</string>
    <key>MinKernel</key><string>19.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-BigSur.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>20.99.99</string>
    <key>MinKernel</key><string>20.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Monterey.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>21.99.99</string>
    <key>MinKernel</key><string>21.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Ventura.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>22.99.99</string>
    <key>MinKernel</key><string>22.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Sonoma14.0.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>23.3.99</string>
    <key>MinKernel</key><string>23.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Sonoma14.4.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>23.99.99</string>
    <key>MinKernel</key><string>23.4.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>itlwm.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><false/>
    <key>ExecutablePath</key><string>Contents/MacOS/itlwm</string>
    <key>MaxKernel</key><string></string>
    <key>MinKernel</key><string></string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Sequoia.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>24.99.99</string>
    <key>MinKernel</key><string>24.2.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
<dict>
    <key>Arch</key><string>x86_64</string>
    <key>BundlePath</key><string>AirportItlwm-Tahoe.kext</string>
    <key>Comment</key><string></string>
    <key>Enabled</key><true/>
    <key>ExecutablePath</key><string>Contents/MacOS/AirportItlwm</string>
    <key>MaxKernel</key><string>25.99.99</string>
    <key>MinKernel</key><string>25.0.0</string>
    <key>PlistPath</key><string>Contents/Info.plist</string>
</dict>
```

Status: not compiled or tested.

## Sequoia and Tahoe

- Sequoia needs 15.2 or later. Both use the native Wi-Fi interface, from the `Sequoia and Tahoe` workflow artifacts.
- If you used the OCLP method before, revert its root patches and remove the extra Wi-Fi kexts and blocks it needed.
- WPA3-only networks and AirDrop are not supported.
- Known risk: upstream later changed how Sequoia sends scan requests to `iwm` cards (da8e3b87). That change is not included. If the network list stays empty, report it with the log.

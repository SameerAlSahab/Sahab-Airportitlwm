# Intel 8265 AC build, loaded by OpenCore

This tree supports only the Intel Dual Band Wireless-AC 8265 (PCI `8086:24FD`).

Download the `AirportItlwm-8265` artifact from the **Build** workflow, then replace the kexts of the same name in `EFI/OC/Kexts`. `ExecutablePath` and `PlistPath` do not change.

| BundlePath | MinKernel | MaxKernel |
|---|---|---|
| `AirportItlwm_HighSierra.kext` | 17.0.0 | 17.99.99 |
| `AirportItlwm_Mojave.kext` | 18.0.0 | 18.99.99 |
| `AirportItlwm_Catalina.kext` | 19.0.0 | 19.99.99 |
| `AirportItlwm_BigSur.kext` | 20.0.0 | 20.99.99 |
| `AirportItlwm_Monterey.kext` | 21.0.0 | 21.99.99 |
| `AirportItlwm_Ventura.kext` | 22.0.0 | 22.99.99 |
| `AirportItlwm_Sonoma.kext` | 23.4.0 | 23.99.99 |
| `AirportItlwm_Sonoma14.0.kext` | 23.0.0 | 23.3.99 |
| `AirportItlwm_Sequoia.kext` | 24.2.0 | 24.99.99 |
| `AirportItlwm_Tahoe.kext` | 25.0.0 | 25.99.99 |

- `AirportItlwm_Sonoma.kext` is for macOS 14.4 and later. Add the `Sonoma14.0` entry only if you run 14.0 to 14.3.
- `itlwm.kext` stays disabled unless you use HeliPort, with all `AirportItlwm` entries disabled.
- WPA3-only networks and AirDrop are not supported on Sequoia or Tahoe.

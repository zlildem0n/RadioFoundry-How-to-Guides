## Notes
* **For Trunking, use the branch dropdown to switch.**

* **Update Delays**:
Please allow up to 24 hours for these guides to be updated when new firmware features or trunking modes are released.

* **Unsupported bands**:
700/800 - Even though you can type it in, Most of the time it will be deaf.

# RadioFoundry Conventional Programming Guides

Step-by-step guides for programming **Conventional** repeaters, simplex frequencies, hotspots, and single-frequency scanner channels using the [RadioFoundry Web Codeplug Editor](https://radiofoundry.org) (tested on the **Baofeng DM-32UV** and compatible RadioFoundry targets).

> Looking for multi-channel trunked systems (`P25`, `DMR Tier III`, or `NXDN`)? See **[RadioFoundry Trunking Guides](https://github.com)**.

---

## Conventional Guides

* **[Analog FM (Repeaters & Simplex)](conventional-analog-fm.md)** — Simplex vs. repeater offsets, `12.5 kHz` vs. `25 kHz` bandwidth, CTCSS (`PL`) / DCS (`DPL`) tones, squelch, and Monitor (`MON`).
* **[Conventional P25 (Phase I)](conventional-p25.md)** — Separate `RX NAC` (`F7E` wildcard) and `TX NAC`, `Squelch = Normal`, and talkgroup contacts.
* **[Conventional DMR (Tier I & Tier II)](conventional-dmr.md)** — Color Codes (`0–15`), Timeslots (`TS1` / `TS2`), Contacts, RX Group Lists, and Digital Monitor (`DMon`).
* **[Conventional NXDN (NXDN48 & NXDN96)](conventional-nxdn.md)** — `6.25 kHz` (`NXDN48`) vs. `12.5 kHz` (`NXDN96`) rates, `RAN` (`0–63` & `0` wildcard), and talkgroups.

---

## General Best Practices

1. **Always Back Up Your Codeplug First:** Export a `.json` backup from the [RadioFoundry Web Codeplug Editor](https://radiofoundry.org) before making major changes or flashing new firmware—and keep your original factory flash backup `.zip` saved somewhere safe.
2. **Use `RX Only` for Scanner Channels:** Check **RX Only** on any public safety, rail, aviation, marine, or commercial frequency you are not authorized to transmit on.
3. **Keep Firmware Up to Date:** Flash the latest build via the [RadioFoundry Web Installer](https://radiofoundry.org) to pick up ongoing P25, DMR, and NXDN modem improvements.

## Links
* **[commits updates](https://github.com/RadioFoundry/RadioFoundry/commits/main/)**: This is the Radiofoundry's commits github page for every firmware update they push.
* **[Issues/requests](https://github.com/RadioFoundry/RadioFoundry/issues)**: Here is where you can file a bug report / Request a new feature / Request a radio to be added.


## Disclaimer & Attribution

These guides are independent, community-created documentation written to help users program trunked radio systems on RadioFoundry. RadioFoundry, its firmware, name, and associated trademarks belong to The RadioFoundry Authors. All rights remain with their respective owners. Radiofoundry's Website - [RadioFoundry](https://radiofoundry.org)

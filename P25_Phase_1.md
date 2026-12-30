# Programming Conventional P25 Channels in RadioFoundry

This guide covers how to set up **Conventional P25 (Phase I)** channels—both **repeaters** and **simplex**—using the **RadioFoundry Web Codeplug Editor** (`radiofoundry.org`).

> **Note:** Conventional P25 is for standalone P25 repeaters or simplex frequencies that do **not** use a trunked control channel. If you are programming a multi-site trunked network (such as `PA-STARNet` or a county simulcast trunked system), use the **P25 Trunking** guide instead.

---

## Before You Start

Gather these details for the conventional P25 channel you want to program:
1. **RX Frequency** (repeater output or simplex frequency)
2. **TX Frequency** (repeater input, or same as RX for simplex)
3. **Network Access Code (`NAC`)** — a 3-digit hexadecimal code from `000` to `FFF` (e.g., `293` is the standard default P25 NAC)
4. **Talkgroup ID (`TGID`)** (optional—for transmitting on a specific talkgroup, typically `1` for general/default conventional P25)

---

## Step 1: Create the Channel in the Codeplug Editor

1. Open [radiofoundry.org](https://radiofoundry.org) and load your codeplug (or read from your radio).
2. Go to the **Channels** tab and click **Add Channel** (or edit an existing channel).
3. Set **Mode** to **P25**.
4. Enter a clear **Channel Name** (for example, `P25 Call` or `County Fire P25`).

---

## Step 2: Set RX & TX Frequencies

RadioFoundry uses direct **RX Frequency** and **TX Frequency** entries:

* **For Simplex Channels (Direct / No Repeater):**
  * Set **RX Frequency** and **TX Frequency** to the **exact same frequency** (e.g., `146.5200` MHz or `446.0000` MHz).
* **For Repeater Channels:**
  * Set **RX Frequency** to the repeater's **output** frequency.
  * Set **TX Frequency** to the repeater's **input** frequency (apply the repeater's standard `+` or `-` offset).
* **For Receive-Only / Scanner Channels (Public Safety, Federal, Utilities):**
  * Set **RX Frequency** to the frequency you want to monitor.
  * Check **RX Only** so you cannot accidentally key up on a frequency you are not authorized to use.

---

## Step 3: Configure RX NAC & TX NAC

Unlike trunked P25 systems, conventional P25 channels in RadioFoundry have **separate Receive (`RX`) and Transmit (`TX`) NAC settings**:

* **RX NAC (Receive Network Access Code):**
  * Enter the channel's exact 3-digit hex **NAC** (e.g., `293`) to filter out other P25 repeaters on the same frequency.
  * Enter **`F7E`** (Wildcard NAC) if you want your radio to unmute on **any** P25 NAC transmitted on that frequency (ideal for scanning or discovering unknown NACs).
* **TX NAC (Transmit Network Access Code):**
  * Explicitly enter the repeater's required **TX NAC** (e.g., `293`).
  * **Important:** Do **not** leave TX NAC set to `F7E`—`F7E` is a receive wildcard only. Always enter a valid hex NAC (`000`–`FFF`, such as `293`) on any channel you transmit on.

---

## Step 4: Set Squelch Mode & Talkgroup / Contact

* **Squelch Mode (`Normal` vs. `Selective`):**
  * Leave **Squelch** set to **Normal** (default) if you want to hear **all** talkgroups on that P25 channel without needing to turn on Digital Monitor (`DMon`).
  * Use selective/talkgroup filtering only if you specifically want to mute other talkgroups on a shared conventional repeater.
* **TX Contact / Talkgroup:**
  * Select your desired P25 **Group Contact** (for example, **TG `1`**, which is the standard default talkgroup for conventional P25 ham repeaters and simplex).
  * If the contact doesn't exist yet, create it under the **Contacts** tab (`Type: Group`, `ID: 1`).

---

## Step 5: Set Power Level, Add to a Zone & Write to Radio

1. Set **TX Power** (`500 mW`, `1 W`, `2.5 W`, `5 W`, or `High`) for transmit channels, or verify **RX Only** is checked for scanner channels.
2. Go to the **Zones** tab and add your new Conventional P25 channel to a zone.
3. Click **Write to Radio** (and save a `.json` / binary backup of your codeplug).

---

## Quick Troubleshooting

* **The signal meter shows full bars on a P25 frequency, but I hear no voice:**
  * Check your **RX NAC**—if it doesn't match the repeater's NAC, the radio stays muted. Temporarily set **RX NAC** to **`F7E`** to verify the signal and see what NAC is being transmitted.
  * Make sure **Squelch** is set to **Normal** (not filtering out the active talkgroup).
* **I can hear a P25 repeater clearly, but it won't key up when I transmit:**
  * Verify **TX Frequency** matches the repeater's input (`+/-` offset).
  * Confirm **TX NAC** is set to the repeater's exact hex NAC (not `F7E` or blank) and **RX Only** is unchecked.
  * Confirm your **TX Contact / Talkgroup ID** matches what the repeater expects (usually `1` on amateur P25 repeaters).
* **Mixed-Mode Analog + P25 Repeaters:**
  * If a local repeater operates in mixed mode (both Analog FM and P25 on the same pair), program **two separate channels**—one set to **Analog** (with its CTCSS/DCS tone) and one set to **P25** (with its NAC)—and place both in your zone or scan list.

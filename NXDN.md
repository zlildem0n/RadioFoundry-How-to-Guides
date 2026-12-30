# Programming Conventional NXDN Channels (NXDN48 & NXDN96) in RadioFoundry

This guide covers how to set up **Conventional NXDN** channels—both **repeaters** and **simplex** (such as Kenwood NEXEDGE, Icom IDAS, rail, school, utility, and business frequencies)—using the **RadioFoundry Web Codeplug Editor** (`radiofoundry.org`).

> **Note:** Conventional NXDN is for standalone NXDN repeaters or simplex frequencies that do **not** use a trunked control channel. If you are monitoring a multi-channel trunked NXDN network (such as an **NXDN Type-C / NEXEDGE** trunking system), use the **NXDN Trunking** guide instead.

---

## Before You Start

Gather these four details for the conventional NXDN channel you want to program:
1. **RX Frequency** (repeater output or simplex frequency)
2. **TX Frequency** (repeater input, or same as RX for simplex)
3. **Channel Rate / Bandwidth (`NXDN48` vs. `NXDN96`)**:
   * **`NXDN48` (`6.25 kHz` / 4800 bps):** Most common for US commercial, business, school, rail (`AAR` NXDN channels), and utility frequencies.
   * **`NXDN96` (`12.5 kHz` / 9600 bps):** Used on wider 12.5 kHz NXDN systems and some regional networks.
4. **Radio Access Number (`RAN`)** — a number from `0` to `63` (works like a digital squelch code; **`0`** acts as a wildcard to hear all RANs)

---

## Step 1: Create the NXDN Channel & Set Frequencies

1. Open [radiofoundry.org](https://radiofoundry.org) and load your codeplug (or read from your radio).
2. Go to the **Channels** tab and click **Add Channel** (or edit an existing channel).
3. Set **Mode** to **NXDN**.
4. Enter a clear **Channel Name** (for example, `NS Rail NXDN` or `School Bus NXDN`).
5. Set **RX Frequency** and **TX Frequency**:
   * **Simplex Channels:** Set **RX Frequency** and **TX Frequency** to the **exact same frequency** (e.g., `161.4750` MHz).
   * **Repeater Channels:** Set **RX Frequency** to the repeater's **output** frequency and **TX Frequency** to the repeater's **input** frequency (`+/-` offset).
   * **Receive-Only / Scanner Channels:** Set **RX Frequency** to the target frequency and check **RX Only** so you never key up on a commercial or rail frequency.

---

## Step 2: Choose NXDN48 (6.25 kHz) vs. NXDN96 (12.5 kHz)

Select the channel rate/bandwidth that matches the transmitter:

* **NXDN48 (`6.25 kHz` Narrow):** Default choice for most US Part 90 business/industrial repeaters, schools, and railroad NXDN channels.
* **NXDN96 (`12.5 kHz` Wide):** Select this if the FCC license emission designator is `8K30F1E` / `8K30F1D` (`12.5 kHz` NXDN) rather than `4K00F1E` / `4K00F1D` (`6.25 kHz` NXDN).

> **Tip:** If you see a strong signal on an NXDN frequency (`S-meter` active) with no decoded voice on `NXDN48`, switch the channel to **`NXDN96`** (or vice versa) to match the system's symbol rate.

---

## Step 3: Configure RAN (Radio Access Number) & Talkgroup

1. **RX RAN (Receive Radio Access Number):**
   * Enter the channel's exact **RAN (`1–63`)** to block other NXDN users on the same frequency.
   * Enter **`0`** (Wildcard RAN) if you want your radio to unmute on **any** RAN transmitted on that frequency—ideal for scanning or identifying unknown RANs.
2. **TX RAN (Transmit Radio Access Number):**
   * Enter the repeater's or fleet's required **TX RAN (`1–63`)** on any channel you are authorized to transmit on.
3. **Talkgroup / Contact & Digital Monitor (`DMon`):**
   * If the conventional NXDN channel uses a specific talkgroup ID, select or create the matching **Group Contact** under the **Contacts** tab (or leave **Digital Monitor (`DMon`)** enabled on receive-only scanner channels so all talkgroups come through automatically).

---

## Step 4: Set Power Level, Add to a Zone & Write to Radio

1. Verify **RX Only** is checked for scanner/monitoring channels, or set **TX Power** (`500 mW`, `1 W`, `2.5 W`, `5 W`, or `High`) for licensed transmit channels.
2. Go to the **Zones** tab and add your new Conventional NXDN channel to a zone.
3. Click **Write to Radio** (and save a `.json` / binary codeplug backup first).

---

## Quick Troubleshooting

* **Strong signal on the frequency, but no digital audio decodes:**
  * Check **`NXDN48` vs. `NXDN96`**—mismatched symbol rates will prevent the modem from syncing.
  * Set **RX RAN** to **`0`** (wildcard) to verify whether the repeater is using a different RAN than expected.
  * Note that encrypted NXDN traffic (`scrambler` or `DES/AES`) will stay muted on non-encrypted radios.
* **Weak or choppy NXDN audio on fringe signals:**
  * Make sure your radio is running a recent RadioFoundry build (`commit d0e75c7` or newer), which includes the updated matched `NXDN` receive filter for significantly cleaner weak-signal decoding.
  * Lower the channel's **Squelch** setting by 1–2 steps if carrier drops mid-sentence.

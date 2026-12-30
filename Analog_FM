# Programming Analog FM Channels (Repeaters & Simplex) in RadioFoundry

This guide covers how to set up **Conventional Analog FM** channels—both **repeaters** (with offsets and CTCSS/DCS tones) and **simplex** (direct radio-to-radio or scanner-only frequencies)—using the **RadioFoundry Web Codeplug Editor** (`radiofoundry.org`).

---

## Before You Start

Gather these details for the frequency you want to program (from RepeaterBook, RadioReference, or your local club/agency):
1. **RX Frequency** (the repeater output frequency, or simplex frequency)
2. **TX Frequency** (the repeater input frequency, or same as RX for simplex)
3. **Bandwidth** (`12.5 kHz` Narrowband or `25 kHz` Wideband)
4. **CTCSS Tone (`PL`) or DCS Code (`DPL`)** (optional—for transmit access and/or receive squelch filtering)

---

## Step 1: Create the Channel in the Codeplug Editor

1. Open [radiofoundry.org](https://radiofoundry.org) and load your codeplug (or read from your radio).
2. Go to the **Channels** tab and click **Add Channel** (or edit an existing channel).
3. Set **Mode** to **Analog** (FM).
4. Enter a clear **Channel Name** (for example, `W3XYZ Rptr` or `WX 162.550`).

---

## Step 2: Set RX & TX Frequencies (Simplex vs. Repeater)

RadioFoundry uses direct **RX Frequency** and **TX Frequency** entries rather than separate `+/-` offset toggles:

* **For Simplex Channels (Direct / No Repeater):**
  * Set **RX Frequency** and **TX Frequency** to the **exact same frequency** (e.g., `146.5200` MHz).
* **For Repeater Channels:**
  * Set **RX Frequency** to the repeater's **output** frequency (the frequency you listen to).
  * Set **TX Frequency** to the repeater's **input** frequency (apply the repeater's standard offset—for example, `-0.600 MHz` on 2m VHF or `+5.000 MHz` on 70cm UHF).
* **For Receive-Only / Scanner Channels (NOAA Weather, Fire/EMS Dispatch, Rail, Air/Marine):**
  * Set **RX Frequency** to the frequency you want to monitor.
  * Check **RX Only** (Receive Only) so you cannot accidentally key up on a frequency you are not licensed to transmit on.

---

## Step 3: Choose Bandwidth (12.5 kHz vs. 25 kHz)

* **12.5 kHz (Narrowband / NFM):** Required for almost all US commercial, business, public safety (VHF/UHF Part 90), MURS, and FRS/GMRS narrowband channels.
* **25 kHz (Wideband / FM):** Standard for most Amateur Radio (Ham) 2m/70cm repeaters and simplex, NOAA Weather Radio (`162.400–162.550 MHz`), and Marine VHF.

> **Tip:** If an analog channel sounds overly loud or distorted, switch from `12.5 kHz` to `25 kHz`. If it sounds quiet or muffled compared to other channels, switch from `25 kHz` to `12.5 kHz`.

---

## Step 4: Configure CTCSS (PL) or DCS (DPL) Tones

* **TX Tone (Transmit CTCSS / DCS):**
  * Set this to the repeater's required **access tone** (e.g., `100.0 Hz` CTCSS or `D023N` DCS) so the repeater opens when you press PTT.
  * Leave set to **None** for open repeaters or simplex channels that do not require a tone.
* **RX Tone (Receive CTCSS / DCS):**
  * Leave set to **None** (Carrier Squelch) if you want to hear **all** signals on that frequency.
  * Set to a matching CTCSS/DCS tone only if you want your radio to stay muted unless the incoming transmission carries that exact tone (useful for blocking distant co-channel interference or neighbor repeaters).

---

## Step 5: Set Power Level, Squelch & Monitor (`MON`)

* **TX Power:** Choose the lowest power needed to reach the repeater cleanly (`500 mW`, `1 W`, `2.5 W`, `5 W`, or `High`).
* **Squelch Level:** Set per-channel squelch (or leave on the radio default). Lower values help pull in weak fringe repeaters; higher values block local RF noise.
* **Using the Monitor (`MON`) Button:** On Analog FM channels, pressing your assigned **Monitor (`MON`)** side key temporarily opens squelch and bypasses any RX CTCSS/DCS tone so you can check if the frequency is busy or listen to weak, noisy signals.

---

## Step 6: Add the Channel to a Zone & Write to Radio

1. Go to the **Zones** tab and select (or create) a zone.
2. Add your new Analog FM channel to the zone list.
3. Click **Write to Radio** (or save your `.json` / binary codeplug backup first).

---

## Quick Troubleshooting

* **I can hear the repeater, but it doesn't respond when I transmit:**
  * Verify **TX Frequency** matches the repeater's input (`+/-` offset).
  * Double-check your **TX CTCSS/DCS tone** and make sure **RX Only** is unchecked.
* **The busy/RX light turns green, but I hear no audio:**
  * Clear **RX Tone** to **None** (or press **MON**) to check if the transmitter is using a different tone—or no tone at all.
* **Scanner channel keeps stopping on static bursts:**
  * Raise the channel's **Squelch** level by 1–2 steps, or add the agency's **RX CTCSS/DCS tone** if they transmit one.

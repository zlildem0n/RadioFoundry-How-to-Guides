# Programming Conventional DMR Channels (Tier I & Tier II) in RadioFoundry

This guide covers how to set up **Conventional DMR (Digital Mobile Radio)** channels—both **two-slot repeaters (Tier II)** and **simplex / hotspot frequencies (Tier I / Tier II)**—using the **RadioFoundry Web Codeplug Editor** (`radiofoundry.org`).

> **Note:** Conventional DMR is for standalone DMR repeaters, simplex channels, and personal hotspots (Pi-Star / WPSD). If you are programming a multi-channel trunked DMR network (such as **DMR Tier III / Capacity Max** or **Capacity Plus**), use the **DMR Trunking** guide instead.

---

## Before You Start

Gather these four details for the DMR repeater, simplex channel, or hotspot you want to program:
1. **RX Frequency** (repeater output, simplex, or hotspot frequency)
2. **TX Frequency** (repeater input, or same as RX for simplex/hotspot)
3. **Color Code (`CC`)** — a number from `0` to `15` (most repeaters and hotspots use `CC 1`)
4. **Timeslot (`TS1` or `TS2`) & Talkgroup ID (`TGID`)** — which timeslot carries the talkgroup you want to use (for example, `TG 99` on `TS1` for simplex, or `TG 3142` on `TS1` for PA Statewide)

---

## Step 1: Create Your DMR Contacts & RX Group List

Before creating the channel, add the talkgroups you want to transmit on or listen to:

1. Open [radiofoundry.org](https://radiofoundry.org) and load your codeplug.
2. Go to the **Contacts** tab and click **Add Contact**:
   * **Name:** Enter a clear label (for example, `PA Statewide`, `Local 2`, `Parrot 9990`, or `Simplex 99`).
   * **Type:** Set to **Group** (use **Private** only for direct radio-to-radio calls or private Parrot tests like `9990`).
   * **ID:** Enter the numeric **Talkgroup ID** (e.g., `3142`, `2`, `99`, or `9990`).
3. *(Optional)* Go to the **RX Groups** (Receive Group Lists) tab and create a list containing the talkgroups you want to hear on that timeslot—so your radio unmutes whenever any of those talkgroups becomes active on your selected timeslot.

---

## Step 2: Create the DMR Channel & Set Frequencies

1. Go to the **Channels** tab and click **Add Channel**.
2. Set **Mode** to **DMR**.
3. Enter a clear **Channel Name** (for example, `W3XYZ PA State` or `DMR Simplex 99`).
4. Set **RX Frequency** and **TX Frequency**:
   * **Simplex / Hotspot:** Set **RX Frequency** and **TX Frequency** to the **exact same frequency** (for example, `446.5000` MHz or `145.7900` MHz).
   * **Repeater:** Set **RX Frequency** to the repeater's **output** frequency and **TX Frequency** to the repeater's **input** frequency (`+/-` offset).
   * **Receive-Only / Scanner Channels:** Set **RX Frequency** to the target frequency and check **RX Only** so you never transmit accidentally.

---

## Step 3: Set Color Code, Timeslot & Talkgroup

1. **Color Code (`CC`):**
   * Select the repeater's or hotspot's **Color Code (`0–15`)** (default is usually **`1`**).
   * If the Color Code does not match, the repeater will ignore your transmissions and your radio will stay muted.
2. **Timeslot (`Slot 1` or `Slot 2`):**
   * Select **Timeslot 1 (`TS1`)** or **Timeslot 2 (`TS2`)** to match the repeater's talkgroup plan.
   * For **Simplex** or **Simplex Hotspots**, use **Timeslot 1 (`TS1`)** (or **TS2** depending on your hotspot's MMDVM config—most duplex hotspots use `TS1`/`TS2`, while simplex hotspots default to `TS2` or `TS1`).
3. **TX Contact (Transmit Talkgroup):**
   * Select the **Group Contact** (or Private Contact) you created in Step 1 that will be keyed up when you press PTT.
4. **RX Group List (Receive Talkgroups):**
   * Select the **RX Group List** you want to monitor on this channel (or leave set to **None** if you only want to hear your selected **TX Contact**—unless you turn on Digital Monitor).

---

## Step 4: Using Digital Monitor (`DMon`) on DMR

RadioFoundry includes **Digital Monitor (`DMon`)** (accessible via a programmable side button or the radio's quick menu), which works like promiscuous/scanner mode for DMR:

* **DMon Off (Normal Mode):** Your radio only unmutes when the **Color Code**, **Timeslot**, and **Talkgroup** (in your TX Contact or RX Group List) all match.
* **DMon On (Single-Slot vs. Dual-Slot / Promiscuous):**
  * **Single-Slot Monitor:** Lets you hear **all talkgroups** active on the channel's configured **Timeslot** (`TS1` or `TS2`) without needing every talkgroup in an RX Group List.
  * **Dual-Slot / Promiscuous Monitor:** Lets you hear **all talkgroups on both Timeslot 1 and Timeslot 2** on that frequency—ideal for discovering active talkgroups on local business, utility, or amateur DMR repeaters.

> **Tip:** Even with `DMon` turned on, pressing **PTT** still transmits using the channel's configured **TX Contact** and **Timeslot** (unless a reply-hold timer is active).

---

## Step 5: Set Power Level, Add to a Zone & Write to Radio

1. Set **TX Power** (`500 mW`, `1 W`, `2.5 W`, `5 W`, or `High`)—use `500 mW` or `1 W` for personal hotspots.
2. Go to the **Zones** tab and add your new DMR channel to a zone.
3. Click **Write to Radio** (and save a `.json` / binary codeplug backup first).

---

## Quick Troubleshooting

* **I can hear traffic on the repeater, but my key-ups don't go through (or I get a talk-permit bonk):**
  * Verify your **DMR Radio ID** is entered under **Settings / Radio Info** (a valid 7-digit DMR ID is required for amateur repeaters and networks like BrandMeister/TGIF).
  * Double-check **TX Frequency**, **Color Code**, and **Timeslot (`TS1` vs. `TS2`)**.
  * Check your **Admit Criteria**—set to **Color Code Free** or **Always** if the repeater is slow to drop carrier between transmissions.
* **I hear chatter on the frequency with `DMon` on, but nothing when `DMon` is off:**
  * Add that active talkgroup ID to your channel's **RX Group List** (or set it as the channel's **TX Contact**), and verify you are on the same **Timeslot (`TS1` or `TS2`)** where the conversation is happening.
* **No audio on a BrandMeister / TGIF hotspot:**
  * Remember that on-demand talkgroups must be keyed up briefly (a 1–2 second PTT kerchunk) to dynamically link them to your hotspot before audio will stream back.

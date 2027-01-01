
Setting Up Amateur DMR Tier III in RadioFoundry

This guide walks through programming a standard open-standard ETSI DMR Tier III trunked radio system in the RadioFoundry Codeplug Editor.
It is tailored for a single frequency system like that of the Big Shanty Repeater Group (BSRG)

Step 1: Gather Your Site Information

Contact the repeater manager or owner and obtain:
1. Control Channel Frequencies (MHz): On single channel systems it will be the repeater frequency.
2. Color Code (0–15): The repeater Color Code for the control channel.
3. Talkgroup IDs (Decimal): The decimal Talkgroup IDs (TGID) you want to monitor. You probably already have them in Contacts.
4. The network number  (For BSRG it is 1)

Step 2: Create the DMR Tier III System

1. Open the RadioFoundry Codeplug Editor and read your radio or load your saved codeplug backup.
2. Go to the Systems tab, select DMR Tier III Trunking, and click Add.
3. Configure the system:
	• Name: Give the system a clear label (e.g., Local Tier III).
      Enter the network model  (For BSRG, Huge)
      Category: A
	• Color Code: Enter the site's Color Code (0–15  for BSRG  1)
	• Control Channels: On a single channel system, just enter the repeater's output and input frequencies.
	• Registration / TX Mode: Set to Yes after registering.  (only if you are licensed)  or Never (listen only) for passive monitoring (recent firmware allows listen-only Tier III reception even with a blank DMR Radio ID).
4.  You may want to check the following boxes:  Register for its talk groups, IP data through the system's gateway

Step 3: Add Talkgroups (Contacts)

1. Go to the Contacts tab and add each talkgroup you want to monitor:
	• Name: Display label for the talkgroup (e.g., USA, Worldwide, Local, Parrot,etc).
	• Call Type: Group or Private
	• ID: Enter the decimal Talkgroup ID.


Step 4: Create the DMR Tier III Channel & Assign a Zone

1. Go to the Channels tab and click Add.
2. Configure the channel:
	• Name: Display name shown on the radio's Home screen.
	• System: Select the DMR Tier III system you created in Step 2.
	• RX Only: Check RX Only (TX Inhibit) for receive-only monitoring.
	• Accept Invalid CRC: Leave unchecked on standard open-standard ETSI Tier III systems.
	• TX Contact: A talk group from your contact list
	
3. Go to the Zones tab and add your new DMR Tier III channel to a zone.
4. Click Write to Radio (and save a backup copy of your codeplug).



Operation notes:
No need to kerchunk talk groups: If you have channels programmed for different talk groups (contacts) the radio will automatically enter the group when you select the channel
No need to enter 4000 when leaving a channel
Display will say "Searching" unless it hears the control channel.
Display will say "registering" once it locks on to the control channel and tries to register
Display will say "Ready" when you are successfully connected.

Quick Troubleshooting
• If system Shows "Unavailable": Make sure you are running recent main firmware or enter a valid 7-digit DMR ID in General Settings.

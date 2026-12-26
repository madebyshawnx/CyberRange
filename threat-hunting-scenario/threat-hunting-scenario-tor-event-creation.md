# Tor Lab: Creating the Events

By Shawn Thomas · [The threat hunt report](README.md) · [All labs](../README.md)

How the test activity for the threat hunt was made: installing and using Tor Browser on a lab machine.

> **Lab use only.** Do this only on an isolated test machine that you own, never on a work or school network. Many employers and schools don't allow Tor at all. You don't need to visit any hidden site: opening one ordinary page makes the same events.

## Steps to create the logs
1. Download the Tor Browser installer from the [Tor Project](https://www.torproject.org/download/).
2. Run it from a command line: ```tor-browser-windows-x86_64-portable-14.5.8.exe /S```. The version in your file name will be newer. In the queries below, change the file name, the device name, the account name and the date to your own.
3. Open Tor Browser from the folder on the desktop.
4. Connect to Tor and open one harmless page, such as the Tor Project's own [connection check](https://check.torproject.org/).
5. Create a text file on the desktop called ```tor-shopping-list.txt``` and type a few made-up words in it.
6. Delete the file.
7. Uninstall Tor Browser when you have your logs, by deleting its folder.

---

## Tables Used to Detect IoCs
| **Parameter**       | **Description**                                                              |
|---------------------|------------------------------------------------------------------------------|
| **Name**| DeviceFileEvents|
| **Info**|https://learn.microsoft.com/en-us/defender-xdr/advanced-hunting-devicefileevents-table|
| **Purpose**| Used for detecting Tor download and installation, as well as the shopping list creation and deletion. |

| **Parameter**       | **Description**                                                              |
|---------------------|------------------------------------------------------------------------------|
| **Name**| DeviceProcessEvents|
| **Info**|https://learn.microsoft.com/en-us/defender-xdr/advanced-hunting-deviceprocessevents-table|
| **Purpose**| Used to detect the silent installation of Tor as well as the Tor browser and service launching.|

| **Parameter**       | **Description**                                                              |
|---------------------|------------------------------------------------------------------------------|
| **Name**| DeviceNetworkEvents|
| **Info**|https://learn.microsoft.com/en-us/defender-xdr/advanced-hunting-devicenetworkevents-table|
| **Purpose**| Used to detect Tor network activity, specifically tor.exe and firefox.exe making connections over ports to be used by Tor (9001, 9030, 9040, 9050, 9051, 9150).|

---

## Related Queries
```kql
// Installer name == tor-browser-windows-x86_64-portable-14.5.8.exe
// Detect the installer being downloaded
DeviceFileEvents
| where DeviceName == "vm-onboard-acha"
| where InitiatingProcessAccountName == "achost"
| where FileName contains "Tor"
| where Timestamp >= datetime(2025-10-15T21:38:45.248943Z)
| order by Timestamp desc
| project Timestamp, DeviceName, ActionType, FileName, FolderPath, SHA256, Account = InitiatingProcessAccountName

// Tor Browser installer being run (with or without a silent switch)
DeviceProcessEvents
| where DeviceName == "vm-onboard-acha"
| where ProcessCommandLine contains "tor-browser-windows-x86_64-portable-14.5.8.exe"
| project Timestamp, DeviceName, AccountName, ActionType, FileName, FolderPath, SHA256,  ProcessCommandLine

// Tor Browser or service was successfully installed and is present on the disk
DeviceProcessEvents
| where DeviceName == "vm-onboard-acha"
| where FileName has_any ("tor.exe", "Browser", "tor-browser", "firefox.exe")
| project Timestamp, DeviceName, AccountName, ActionType, FileName, FolderPath, SHA256, ProcessCommandLine
| order by Timestamp desc

// Tor Browser or service was launched
DeviceProcessEvents
| where DeviceName == "vm-onboard-acha"
| where FileName has_any ("tor.exe", "Browser", "tor-browser", "firefox.exe")
| project Timestamp, DeviceName, AccountName, ActionType, FileName, FolderPath, SHA256, ProcessCommandLine

// Tor Browser or service is being used and is actively creating network connections
DeviceNetworkEvents
| where DeviceName == "vm-onboard-acha"
| where InitiatingProcessAccountName != "system"
| where RemotePort in ("9001", "9030", "9040", "9050", "9051", "9150")
| project Timestamp, DeviceName, InitiatingProcessAccountName, ActionType, RemoteIP, RemotePort, RemoteUrl, InitiatingProcessFileName, InitiatingProcessFolderPath
| order by Timestamp desc

// User shopping list was created, changed, or deleted
DeviceFileEvents
| where FileName contains "shopping-list.txt"
```

---

## Created By
- **Author Name**: Shawn Thomas
- **Date**: October 18, 2025

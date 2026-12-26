# Threat Hunt Report: Unauthorized Tor Use

By Shawn Thomas · [All labs](../README.md)

<img width="400" src="https://github.com/user-attachments/assets/44bac428-01bb-4fe9-9d85-96cba7698bee" alt="Tor logo with an onion and a red crosshair"/>

> **This is a training exercise.** The activity was created on a lab machine, with the steps in [this file](creating-the-events.md). No real employee or company is involved.

## Platforms and Languages Leveraged
- Windows 10 Virtual Machines (Microsoft Azure)
- EDR Platform: Microsoft Defender for Endpoint
- Kusto Query Language (KQL)
- Tor Browser

## Scenario

Management suspects that some employees may be using Tor browsers to bypass network security controls because recent network logs show unusual encrypted traffic patterns and connections to known Tor entry nodes. Additionally, there have been anonymous reports of employees discussing ways to access restricted sites during work hours. The goal is to detect any Tor usage and analyze related security incidents to mitigate potential risks. If any use of Tor is found, notify management.

### High-Level Tor-Related IoC Discovery Plan

- **Check `DeviceFileEvents`** for any `tor(.exe)` or `firefox(.exe)` file events.
- **Check `DeviceProcessEvents`** for any signs of installation or usage.
- **Check `DeviceNetworkEvents`** for any signs of outgoing connections over known Tor ports.

---

## Steps Taken

### 1. Searched the `DeviceFileEvents` Table

Searched the DeviceFileEvents table for any file that had the string "tor" in it and discovered what looks like the user "labuser" downloaded a Tor installer. Many Tor-related files were then copied to the desktop, and a file called "tor-shopping-list.txt" was created on the desktop at 2025-10-15T22:14:30.3912294Z. These events began at 2025-10-15T21:38:45.248943Z.

**Query used to locate events:**

```kql
DeviceFileEvents
| where DeviceName == "tor-lab-vm"
| where InitiatingProcessAccountName == "labuser"
| where FileName contains "Tor"
| where Timestamp >= datetime(2025-10-15T21:38:45.248943Z)
| order by Timestamp desc
| project Timestamp, DeviceName, ActionType, FileName, FolderPath, SHA256, Account = InitiatingProcessAccountName

```
<img width="1195" alt="KQL results: Tor files and a shopping list created on the machine" src="pictures/01.png" />

---

### 2. Searched the `DeviceProcessEvents` Table

Searched the DeviceProcessEvents table for any ProcessCommandLine that contained the string "tor-browser-windows-x86_64-portable-14.5.8.exe". The logs show that at 17:01:33 local time on 2025-10-15, on the system tor-lab-vm, user labuser spawned a new process. The executable launched was tor-browser-windows-x86_64-portable-14.5.8.exe. The command line used to launch the process was simply the executable name itself.

**Query used to locate event:**

```kql

DeviceProcessEvents
| where DeviceName == "tor-lab-vm"
| where ProcessCommandLine contains "tor-browser-windows-x86_64-portable-14.5.8.exe"
| project Timestamp, DeviceName, AccountName, ActionType, FileName, FolderPath, SHA256,  ProcessCommandLine

```
<img width="1211" alt="KQL results: the portable Tor installer being started" src="pictures/02.png" />

---

### 3. Searched the `DeviceProcessEvents` Table for Tor Browser Execution

Searched the DeviceProcessEvents table for any indication that user "labuser" actually opened Tor Browser. There was evidence that they did open it at 2025-10-15T22:02:12.5405474Z. There were several instances of firefox.exe with tor.exe.

**Query used to locate events:**

```kql
DeviceProcessEvents
| where DeviceName == "tor-lab-vm"
| where FileName has_any ("tor.exe", "Browser", "tor-browser", "firefox.exe")
| project Timestamp, DeviceName, AccountName, ActionType, FileName, FolderPath, SHA256, ProcessCommandLine
| order by Timestamp desc

```
<img width="1227" alt="KQL results: tor.exe and the Tor installer running on the machine" src="pictures/03.png" />

---

### 4. Searched the `DeviceNetworkEvents` Table for Tor Network Connections

Searched the DeviceNetworkEvents table for any indication that Tor Browser was used to establish a connection over any of the known Tor ports.
At 2025-10-15T22:02:21.738758Z, on device tor-lab-vm, user labuser successfully made a network connection. The initiating process was tor.exe, connecting to the remote IP address 151.242.132.118 on port 9001. There were a few other connections to sites over port 443.

**Query used to locate events:**

```kql

DeviceNetworkEvents
| where DeviceName == "tor-lab-vm"
| where InitiatingProcessAccountName != "system"
| where RemotePort in ("9001", "9030", "9040", "9050", "9051", "9150")
| project Timestamp, DeviceName, InitiatingProcessAccountName, ActionType, RemoteIP, RemotePort, RemoteUrl, InitiatingProcessFileName, InitiatingProcessFolderPath
| order by Timestamp desc

```
<img width="1226" alt="KQL results: connections from the machine to a Tor node on port 9001" src="pictures/04.png" />

---

## Chronological Event Timeline

Times that end in Z are in UTC. The first one is a local time, and its time zone wasn't recorded, so its place in the order isn't certain.

### Step 1 – Installer execution

 On 2025-10-15 at about 17:01:33 local time, on device tor-lab-vm, user labuser launched the executable tor-browser-windows-x86_64-portable-14.5.8.exe. The full command line was simply the executable name, without the silent switch that the exercise steps use.

 (This indicates the user initiated the portable version of Tor Browser.)
 
### Step 2 – File activities begin

 At 2025-10-15T21:38:45.248943Z, file events related to "tor" (files whose names include "Tor") began appearing in the DeviceFileEvents table for user labuser on tor-lab-vm.

 (This marks the starting point of file system activity tied to Tor usage.)
 
### Step 3 – Tor browser/client launch

 At 2025-10-15T22:02:12.5405474Z, there is evidence in DeviceProcessEvents of processes such as tor.exe (and possibly firefox.exe in a Tor context) being executed by user labuser on the device.

 (This is the point where the Tor client/browser appears to have been opened.)
 
### Step 4 – Network connection via Tor

 At 2025-10-15T22:02:21.738758Z, a network connection event: user labuser on device tor-lab-vm, with the initiating process tor.exe, successfully connected to remote IP 151.242.132.118 on port 9001.

 (Port 9001 is a known port commonly used by Tor clients/relays.)
 
### Step 5 – Desktop file creation & setup

 By 2025-10-15T22:14:30.3912294Z, a file named tor-shopping-list.txt was created on the desktop, and numerous tor-related files were copied to the desktop by user labuser.

 (This suggests the user staged or began using the Tor environment actively.)

---

## Implications

The usage of port 9001 is a well-known indicator of Tor network activity. 
The fact that a portable version of Tor Browser was used may indicate an attempt to avoid installation artifacts or use a non-managed browser environment.
The creation of a file named tor-shopping-list.txt and desktop file copies suggests manual user involvement rather than automated software distribution.
Because Tor provides anonymity and can be used to circumvent monitoring controls, this usage may represent a policy violation or security concern depending on environment rules.

---

## Summary

User labuser on device tor-lab-vm installed and launched the portable version of the Tor Browser. Files with "tor" in their names began to appear, then tor.exe started and connected to remote IP 151.242.132.118 on port 9001, a port commonly associated with the Tor network. About twelve minutes later, a file named tor-shopping-list.txt was on the desktop.

---

## Response Taken

Tor usage was confirmed on the endpoint tor-lab-vm by the user labuser. The device was isolated and the user's direct manager was notified.

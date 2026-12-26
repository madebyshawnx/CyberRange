# Password Spraying Detection in Active Directory

By Shawn Thomas · [All labs](../README.md)

> **Lab use only.** Try passwords only against test accounts in a domain that you own. Doing it to anyone else's accounts is an attack, and it is illegal in most places. It also locks people out of their work.

## Executive Summary

This lab demonstrates how password spraying activity can be identified in an Active Directory environment and how Account Lockout Policy responds to repeated authentication failures. A single incorrect password was used against multiple domain user accounts to simulate password spraying. Windows Security logs were then analyzed to investigate the resulting Kerberos authentication failures and account lockout events.

## Lab Environment

- Windows Server 2022 (DC01)
- Windows 10 Enterprise (SalesPC01)
- Active Directory Domain Services
- Group Policy
- Event Viewer

---

## Attack Overview

Password spraying is a password attack that attempts one common password against many user accounts to avoid triggering account lockout policies. In this lab, the same incorrect password was attempted against multiple Active Directory user accounts to generate Kerberos pre-authentication failures. Additional authentication attempts against a single test account were then used to demonstrate how Active Directory enforces its Account Lockout Policy once the configured threshold is exceeded.

---

## Walkthrough

### 1. Configure Account Lockout Policy

<img width="653" alt="Group Policy Management open on the domain" src="pictures/01.png" />

Configured the Default Domain Policy to lock accounts after three failed logon attempts.

---

### 2. Update Group Policy

<img width="651" height="612" alt="gpupdate /force succeeding on Sales_PC01" src="https://github.com/user-attachments/assets/bd48b189-df8e-4aff-9c4b-58d687444db2" />

Ran `gpupdate /force` on the domain-joined workstation to apply the updated policy. For domain accounts, the domain controller enforces this policy, so run the command there too or wait for its next refresh.

---

### 3. Simulate Password Spraying

Attempted the same incorrect password against multiple domain user accounts.

Each authentication attempt generated Event ID 4771 (Kerberos pre-authentication failed), allowing the activity to be observed in Windows Security logs.

---

### 4. Investigate Windows Events

<img width="958" alt="Event 4771 Kerberos pre-authentication failed for Emily.C" src="pictures/02.png" />

<img width="1012" alt="Event 4771 for Mike.D" src="pictures/03.png" />

<img width="842" alt="Event 4771 for Sarah.j" src="pictures/04.png" />

Reviewed the Security log to analyze the authentication failures and confirm the account lockout.

---

## Detection

- Event ID **4771** – Kerberos pre-authentication failed
- Event ID **4740** – User account locked out
- Multiple Kerberos pre-authentication failures across multiple user accounts
- Sudden increase in authentication failures

---

## MITRE ATT&CK

- **T1110.003 – Password Spraying**

---

## Lessons Learned

- Password spraying attempts to avoid account lockout by distributing authentication attempts across multiple users.
- Kerberos pre-authentication failures provide valuable telemetry for identifying suspicious authentication activity.
- Group Policy centrally enforces Account Lockout Policy across the domain.
- Event ID 4740 confirms when the account lockout threshold has been reached.

## Authentication Flow

During each authentication attempt, Windows processes credentials through the following sequence:

```text
Credentials Submitted
        ↓
LSASS
        ↓
Kerberos Authentication
        ↓
Active Directory
        ↓
Update User State
        ↓
Evaluate Account Lockout Policy
        ↓
Generate Security Event
        ↓
Respond to Client
```

# CyberRange

**Identity, detection and response labs by Shawn Thomas.** Each one is a system I built, broke, investigated or secured in a lab, written up step by step.

## Start here

| Lab | Why it's worth a look |
|---|---|
| **[Contoso Enterprise Identity Platform](Contoso-Enterprise-Identity-Platform/readme.md)** | A full hybrid identity environment: Active Directory, Entra ID, Terraform-managed access, Conditional Access tested in report-only mode, just-in-time admin rights and automatic access changes when people move or leave |
| **[Microsoft 365 Business Email Compromise](Microsoft-365-Business-Email-Compromise-MFA-Fatigue/README.md)** | An investigation from a flood of sign-in prompts to a fake invoice, with the queries behind it |
| **[Vulnerability Management Program](vulnerability-management-program--main/README.md)** | A simulated program in one cycle: policy, scans, change approval and fixes, from 30 findings down to 6 |

## Identity and access

| Lab | What it covers |
|---|---|
| [Contoso Enterprise Identity Platform](Contoso-Enterprise-Identity-Platform/readme.md) | Twelve planned parts that build on each other. Parts 10 and 11 are still to come |
| [Enterprise Active Directory Administration](Active-Directory-Enterprise-Administration/README.md) | Users, groups, file shares, Group Policy and troubleshooting |
| [Kerberos and SQL Service Accounts](Active-Directory-Kerberos-Authentication-SQL-Service-Account-Security-Lab/README.md) | Running SQL Server under a service account and fixing its Kerberos sign-in |
| [Entra ID User and Role Automation](Automating-User-Role-Management-in-Microsoft-Entra-ID-with-PowerShell/README.md) | Users, groups and roles with PowerShell |
| [Azure AD Tenant and MFA](Azure-AD-Tenant-and-MFA-Setup/README.md) | A new tenant with multi-factor sign-in |
| [Active Directory on Azure Virtual Machines](configure-ad-main/README.md) | A domain controller and a client in Azure |

## Detection and investigation

| Lab | What it covers |
|---|---|
| [Business Email Compromise](Microsoft-365-Business-Email-Compromise-MFA-Fatigue/README.md) | A mailbox takeover after repeated sign-in prompts |
| [Endpoint Compromise Investigation](Enterprise-Endpoint-Compromise-Investigation-and-Attack-Reconstruction/README.md) | Rebuilding an attack from Defender XDR logs |
| [Tor Threat Hunt](threat-hunting-scenario/README.md) | Finding Tor Browser use on a lab machine |
| [Password Spraying Detection](Password-Spraying-Detection-in-Active-Directory/README.md) | Finding one password tried on many accounts |
| [API Behavior Monitoring](API-Behavior-Monitoring/README.md) | A Python script that warns about odd responses |
| [Vulnerability Management Program](vulnerability-management-program--main/README.md) | From policy to scans to fixes |

## Networks and help desk

| Lab | What it covers |
|---|---|
| [Azure Network Security Groups](azure-network-protocols-main/README.md) | Controlling and reading traffic between machines |
| [osTicket: Installation](osticket-prereqs-main/README.md) | Building the help desk system |
| [osTicket: Setup](post-install-config-main/README.md) | Roles, teams and response times |
| [osTicket: Ticket Lifecycle](ticket-lifecycle-main/README.md) | Working tickets from start to finish |

## Before you try one

- **Use your own machines only.** These labs create weak settings and signs of attack on purpose. Never try them on a system that belongs to someone else.
- **Keep them closed off.** Limit remote access to your own address, choose your own passwords, and delete the machines when you finish.
- **The investigations are training exercises.** The companies and users in them are simulated.

More cloud labs are in [Cloud-Techniques](https://github.com/madebyshawnx/Cloud-Techniques).

<sub>The vulnerability management lab uses [remediation scripts by joshmadakor1](https://github.com/joshmadakor1/lognpacific-public). osTicket, Wireshark, Tor Browser and the Microsoft products belong to their owners.</sub>

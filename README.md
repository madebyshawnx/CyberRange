# CyberRange

**Identity, detection and response labs by Shawn Thomas.** Each one is a system I built, broke, investigated or secured in a lab, written up step by step.

## Start here

| Lab | Why it's worth a look |
|---|---|
| **[Contoso Enterprise Identity Platform](Contoso-Enterprise-Identity-Platform/readme.md)** | A full hybrid identity environment: Active Directory, Entra ID, Terraform-managed access, Conditional Access tested in report-only mode, just-in-time admin rights and automatic access changes when people move or leave |
| **[Microsoft 365 Business Email Compromise](Business-Email-Compromise-Investigation/README.md)** | An investigation from a flood of sign-in prompts to a fake invoice, with the queries behind it |
| **[Vulnerability Management Program](Vulnerability-Management-Program/README.md)** | A simulated program in one cycle: policy, scans, change approval and fixes, from 29 findings down to 6 |

## Identity and access

| Lab | What it covers |
|---|---|
| [Contoso Enterprise Identity Platform](Contoso-Enterprise-Identity-Platform/readme.md) | Twelve planned parts that build on each other. Parts 10 and 11 are still to come |
| [Enterprise Active Directory Administration](Active-Directory-Enterprise-Administration/README.md) | Users, groups, file shares, Group Policy and troubleshooting |
| [Kerberos and SQL Service Accounts](Kerberos-and-SQL-Service-Accounts/README.md) | Running SQL Server under a service account and fixing its Kerberos sign-in |
| [Entra ID User and Role Automation](Entra-ID-User-and-Role-Automation/README.md) | Users, groups and roles with PowerShell |
| [Azure AD Tenant and MFA](Azure-AD-Tenant-and-MFA/README.md) | A new tenant with multi-factor sign-in |
| [Active Directory on Azure Virtual Machines](Active-Directory-on-Azure/README.md) | A domain controller and a client in Azure |

## Detection and investigation

| Lab | What it covers |
|---|---|
| [Business Email Compromise](Business-Email-Compromise-Investigation/README.md) | A mailbox takeover after repeated sign-in prompts |
| [Endpoint Compromise Investigation](Endpoint-Compromise-Investigation/README.md) | Rebuilding an attack from Defender XDR logs |
| [Tor Threat Hunt](Tor-Threat-Hunt/README.md) | Finding Tor Browser use on a lab machine |
| [Password Spraying Detection](Password-Spraying-Detection/README.md) | Finding one password tried on many accounts |
| [API Behavior Monitoring](API-Behavior-Monitoring/README.md) | A Python script that warns about odd responses |
| [Vulnerability Management Program](Vulnerability-Management-Program/README.md) | From policy to scans to fixes |

## Networks and help desk

| Lab | What it covers |
|---|---|
| [Azure Network Security Groups](Azure-Network-Security-Groups/README.md) | Controlling and reading traffic between machines |
| [osTicket: Installation](osTicket-1-Installation/README.md) | Building the help desk system |
| [osTicket: Setup](osTicket-2-Setup/README.md) | Roles, teams and response times |
| [osTicket: Ticket Lifecycle](osTicket-3-Ticket-Lifecycle/README.md) | Working tickets from start to finish |

## Before you try one

- **Use your own machines only.** These labs create weak settings and signs of attack on purpose. Never try them on a system that belongs to someone else.
- **Keep them closed off.** Limit remote access to your own address, choose your own passwords, and delete the machines when you finish.
- **The investigations are training exercises.** The companies and users in them are simulated.
- **Names are replaced.** Account, domain and machine names from the lab environment have been changed in the text and covered in most of the pictures.

More cloud labs are in [Cloud-Techniques](https://github.com/madebyshawnx/Cloud-Techniques).

<sub>The vulnerability management lab uses [remediation scripts by joshmadakor1](https://github.com/joshmadakor1/lognpacific-public). osTicket, Wireshark, Tor Browser and the Microsoft products belong to their owners.</sub>

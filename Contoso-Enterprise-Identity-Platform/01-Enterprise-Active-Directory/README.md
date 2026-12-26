# Enterprise Active Directory

By Shawn Thomas · [Platform overview](../readme.md) · [Previous](../00-Architecture/readme.md) · [Next](../02-Microsoft-Entra-ID/README.md)

## Overview

This project demonstrates the deployment and administration of an enterprise Active Directory Domain Services (AD DS) environment. Active Directory serves as the centralized identity provider for managing users, computers, security groups, organizational units (OUs), and Group Policy Objects (GPOs) within the Contoso Enterprise Identity Platform.

The environment was designed to simulate a production enterprise domain where identities are centrally managed before synchronizing to Microsoft Entra ID through a hybrid identity architecture.

---

## Objectives

The primary objectives of this project were to:

- Deploy Active Directory Domain Services
- Configure a domain controller
- Create Organizational Units (OUs)
- Manage enterprise users and groups
- Configure Group Policy Objects
- Configure DNS
- Prepare the environment for Hybrid Identity

---

## Enterprise Active Directory Architecture

<img width="1344" alt="Diagram: Active Directory architecture" src="pictures/01.png" />

---

## Active Directory Environment

### Infrastructure

- Windows Server 2022
- Active Directory Domain Services
- DNS Server
- Windows 11 Client

### Domain

```text
CONTOSO.LOCAL
```

---

## Organizational Unit Structure

The domain was organized using Organizational Units (OUs) to logically separate users, computers, servers, and administrative resources.

Example organizational units include:

- HR
- Finance
- Sales
- IT
- Servers
- Workstations
- Identity Management

<img width="960" alt="Active Directory Users and Computers list of OUs and containers" src="pictures/02.png" />

---

## User & Security Group Administration

Enterprise user accounts and security groups were created to simulate departmental identity management.

Administrative tasks included:

- Creating users
- Resetting passwords
- Managing memberships
- Assigning department security groups
- Delegating permissions

<img width="730" alt="Active Directory Users and Computers Groups OU with the GG_ security groups" src="pictures/03.png" />

---

## Group Policy Management

Group Policy Objects (GPOs) were configured to centrally manage security and administrative settings across the domain.

Examples include:

- Password policies (added after this screenshot was taken)
- Desktop configuration 
- Security settings 
- Administrative restrictions (added after this screenshot was taken)

<img width="854" alt="Group Policy Management, Default Domain Policy links; dept drive mapping circled" src="pictures/04.png" />

---

## DNS Configuration

Active Directory relies on DNS for authentication and domain services.

Configured components include:

- Forward Lookup Zone
- Host (A) records
- Domain controller records
- Service (SRV) records

<img width="956" alt="DNS Manager, records of the forward zone" src="pictures/05.png" />

---

## Domain-Joined Client

A Windows client was joined to the Active Directory domain to validate authentication and centralized management.

The domain-joined workstation receives authentication, Group Policy, and access permissions from the domain controller.

<img width="949" alt="Settings > About on Sales_PC01, full device name" src="pictures/06.png" />

---

## Authentication Process

Authentication follows the standard Active Directory workflow:

1. User signs into a domain-joined workstation.
2. Active Directory validates credentials.
3. Kerberos authentication is performed.
4. Security group memberships are evaluated.
5. Group Policy Objects are applied.
6. Access is granted to authorized resources.

---

## Security Principles

The Active Directory environment demonstrates the following enterprise identity concepts:

- Centralized Identity Management
- Least Privilege
- Role-Based Access Control (RBAC)
- Organizational Separation
- Group-Based Administration
- Kerberos Authentication
- Group Policy Management

---

## Technologies Used

### Identity

- Active Directory Domain Services
- DNS
- Kerberos
- Organizational Units
- Security Groups

### Administration

- Active Directory Users and Computers
- Group Policy Management Console
- DNS Manager
- Server Manager

---

## Skills Demonstrated

- Active Directory Administration
- User Management
- Organizational Unit Design
- Security Group Administration
- Group Policy Management
- DNS Administration
- Kerberos Authentication
- Enterprise Identity Management

---

## Outcome

A fully functional enterprise Active Directory environment was deployed to provide centralized identity management for the Contoso Enterprise Identity Platform.

This implementation established the on-premises identity foundation used throughout subsequent projects, including Hybrid Identity, Microsoft Entra ID, Azure RBAC, Conditional Access, Identity Governance, and PowerShell-based identity automation.

# Contoso Enterprise Identity Platform (ACHATECH)

By Shawn Thomas · [All labs](../README.md)

## Overview

The Contoso Enterprise Identity Platform is a hands-on enterprise identity and access management (IAM) lab built to simulate a modern hybrid Microsoft environment.

This project demonstrates the deployment, administration, automation, and security of enterprise identities using Active Directory, Microsoft Entra ID, Azure RBAC, Conditional Access, PowerShell, Terraform, and Microsoft Sentinel log collection. Microsoft Defender XDR is planned.

Rather than isolated labs, each section builds upon the previous one toward an enterprise identity platform that follows Microsoft's Zero Trust security principles.

---

## Project Objectives

The primary goals of this project are to:

- Build an enterprise Active Directory environment
- Implement Hybrid Identity with Microsoft Entra Connect Sync
- Secure identities using Microsoft Entra Conditional Access
- Automate Joiner-Mover-Leaver (JML) identity lifecycle management
- Implement Role-Based Access Control (RBAC)
- Deploy Infrastructure as Code using Terraform
- Demonstrate Identity Governance concepts
- Configure enterprise application identity management
- Collect Azure activity logs in Microsoft Sentinel
- Next: investigate identity-based attacks
- Next: add endpoint detection with Microsoft Defender XDR and detection rules in Microsoft Sentinel

---

## Architecture

<img width="1536" height="1024" alt="Architecture diagram of the identity platform. The parts are explained in the 00-Architecture section" src="https://github.com/user-attachments/assets/906c4a62-f284-48bf-92d8-552811720f31" />

---

## Technologies Used

### Identity

- Active Directory Domain Services
- Microsoft Entra ID
- Microsoft Entra Connect Sync
- Microsoft Identity Governance

### Azure

- Azure RBAC
- Azure Resource Groups
- Azure Virtual Machines

### Security

- Microsoft Defender XDR (planned)
- Microsoft Sentinel
- Microsoft Entra Conditional Access
- Microsoft Identity Protection

### Automation

- PowerShell
- Terraform

### Infrastructure

- Windows Server
- Windows 10/11
- Azure Virtual Machines

---

## Repository Structure

| Folder | Description |
|----------|-------------|
| [00-Architecture](00-Architecture/readme.md) | Enterprise architecture diagrams and project overview |
| [01-Enterprise-Active-Directory](01-Enterprise-Active-Directory/README.md) | Active Directory deployment, OUs, users, groups, Group Policy, and domain administration |
| [02-Microsoft-Entra-ID](02-Microsoft-Entra-ID/README.md) | Microsoft Entra ID configuration and identity management |
| [03-Hybrid-Identity](03-Hybrid-Identity/README.md) | Hybrid Identity with Microsoft Entra Connect Sync, chosen after Cloud Sync kept timing out |
| [04-Azure-RBAC](04-Azure-RBAC/README.md) | Azure Role-Based Access Control implementation using least privilege |
| [05-Conditional-Access](05-Conditional-Access/README.md) | Conditional Access policies for Zero Trust sign-in, tested in report-only mode |
| [06-Privileged-Identity-Management](06-Privileged-Identity-Management/README.md) | Just-in-time administrator access with Privileged Identity Management (PIM) |
| [07-Identity-Governance](07-Identity-Governance/README.md) | A written identity standard: joiner, mover and leaver steps, approvals, least privilege and audit rules |
| [08-Enterprise-Applications](08-Enterprise-Applications/README.md) | Enterprise application integration and Single Sign-On configuration |
| [09-PowerShell-Automation](09-PowerShell-Automation/README.md) | Joiner-Mover-Leaver (JML) automation using PowerShell |
| **10-Identity-Attack-Lab** | (COMING SOON) Identity attack simulations and detection techniques |
| [11-Microsoft-Defender-XDR](11-Microsoft-Defender-XDR/README.md) | (COMING SOON) Endpoint detection, investigation, and response workflows |
| [12-Microsoft-Sentinel](12-Microsoft-Sentinel/README.md) | Sentinel deployment and Azure activity log collection. Detection rules and incident investigation are still to come |

---

## Skills Demonstrated

### Identity & Access Management

- Identity Administration
- Hybrid Identity
- Authentication
- Authorization
- Identity Lifecycle Management
- Identity Governance

### Security

- Zero Trust
- Conditional Access
- Identity Protection
- Security log collection

### Cloud

- Microsoft Azure
- Microsoft Entra ID
- Azure RBAC
- Cloud Identity

### Automation

- PowerShell Scripting
- Terraform
- Infrastructure as Code (IaC)

---

## Key Features

- Enterprise Active Directory deployment
- Hybrid identity synchronization
- Automated Joiner-Mover-Leaver reconciliation
- Microsoft Entra Conditional Access
- Azure RBAC implementation
- Identity Governance
- Enterprise application integration
- Azure activity log collection in Microsoft Sentinel
- Zero Trust identity architecture

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

- Designing enterprise identity architectures
- Managing hybrid identity environments
- Automating identity lifecycle processes
- Implementing least-privilege access controls
- Designing risk-based sign-in policies and testing them in report-only mode
- Securing Microsoft cloud identities using Zero Trust principles

---

## Future Enhancements

Potential future enhancements include:

- Endpoint detection with Microsoft Defender XDR (module 11)
- Detection rules and incident investigation in Microsoft Sentinel (module 12)
- Switching the Conditional Access policies from report-only to on
- Microsoft Intune device compliance
- Access Reviews automation
- Lifecycle Workflows
- SCIM provisioning
- External Identities (B2B/B2C)
- Identity Protection risk policies
- Passwordless authentication (FIDO2 & Windows Hello for Business)

---

## Author

**Shawn Thomas**

Cybersecurity | Identity & Access Management | Cloud Security

---

> **Disclaimer:** This repository was created for educational and portfolio purposes to demonstrate enterprise identity and access management concepts using Microsoft technologies.

# Microsoft Entra ID

By Shawn Thomas · [Platform overview](../readme.md) · [Previous](../01-Enterprise-Active-Directory/README.md) · [Next](../03-Hybrid-Identity/README.md)

## Overview

This project demonstrates the deployment and administration of Microsoft Entra ID as the cloud identity platform within the Contoso Enterprise Identity Platform.

Microsoft Entra ID provides centralized cloud identity management, authentication, authorization, and access to Microsoft cloud services. This implementation establishes the cloud identity foundation that supports Hybrid Identity, Azure RBAC, Conditional Access, Identity Governance, and enterprise application integration.

---

## Objectives

The objectives of this project were to:

- Configure a Microsoft Entra ID tenant
- Create and manage cloud user accounts
- Configure security groups
- Manage administrative roles
- Configure licensing
- Prepare identities for Hybrid Identity integration
- Establish centralized cloud identity administration

---

## Microsoft Entra ID Architecture

The platform's diagram is on [the main page](../readme.md#architecture), and each part is explained in [00-Architecture](../00-Architecture/readme.md).

---

## Environment

### Platform

- Microsoft Entra ID
- Microsoft Azure
- Microsoft Entra Admin Center

---

## Cloud User Management

Microsoft Entra ID was configured to centrally manage cloud identities and administrative accounts.

Administrative tasks included:

- Creating cloud users
- Managing passwords
- Assigning licenses
- Managing user properties
- Enabling administrative accounts

<img width="937" alt="Entra admin center Users list (14 users)" src="pictures/01.png" />

---

## Group Management

Security groups were created to simplify permission management and administrative delegation.

Examples include:

- VM Administrators
- Break Glass Administrators
- IT Administrators
- Security Administrators

<img width="1244" alt="Entra Groups list (23 groups)" src="pictures/02.png" />

---

## Administrative Roles

Administrative roles were assigned using Microsoft Entra's built-in role-based administration model.

Examples include:

- Global Administrator
- User Administrator
- Security Administrator

Role assignments follow the principle of least privilege by granting only the permissions required for administrative tasks.

<img width="1260" alt="Entra PIM: Global Administrator active assignments" src="pictures/03.png" />

---

## Licensing

Microsoft Entra licensing enables advanced identity and security capabilities.

Configured licensing supports features such as:

- Conditional Access
- Identity Protection
- Identity Governance

<img width="800" alt="Entra Licenses, All products: Microsoft Entra ID P2 circled" src="pictures/04.png" />

---

## Authentication

Microsoft Entra ID provides centralized authentication for cloud resources.

Authentication capabilities include:

- Username and password authentication
- Multi-Factor Authentication (MFA)
- Single Sign-On (SSO)
- Risk-based authentication
- Conditional Access integration

---

## Security Principles

This implementation demonstrates:

- Cloud Identity Management
- Least Privilege
- Zero Trust
- Role-Based Administration
- Centralized Authentication
- Identity Lifecycle Management

---

## Technologies Used

- Microsoft Entra ID
- Microsoft Azure
- Microsoft Entra Admin Center
- Azure Portal

---

## Skills Demonstrated

- Cloud Identity Administration
- User Management
- Group Management
- Administrative Role Assignment
- Microsoft Entra Administration
- Identity Security

---

## Outcome

A centralized Microsoft Entra ID environment was deployed to provide cloud identity management for the Contoso Enterprise Identity Platform.

This implementation establishes the cloud identity foundation used throughout later projects, including Hybrid Identity, Azure RBAC, Conditional Access, Identity Governance, and enterprise application management.

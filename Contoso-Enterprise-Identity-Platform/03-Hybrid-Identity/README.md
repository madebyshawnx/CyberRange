# Hybrid Identity — Active Directory to Microsoft Entra ID

By Shawn Thomas · [Platform overview](../readme.md) · [Previous](../02-Microsoft-Entra-ID/README.md) · [Next](../04-Azure-RBAC/README.md)

## Overview

Implemented a hybrid identity architecture connecting the on-premises
`contoso.local` Active Directory environment to Microsoft Entra ID.

The project initially evaluated Microsoft Entra Cloud Sync as the
synchronization solution. After persistent provisioning-agent timeouts,
Microsoft Entra Connect Sync was deployed as the synchronization platform.

The final environment successfully synchronizes on-premises identities
to Microsoft Entra ID using Password Hash Synchronization (PHS).

---

## Architecture

```text
On-Premises Active Directory
        |
        v
Microsoft Entra Connect Sync
        |
        v
Microsoft Entra ID
```

### Environment

- Windows Server 2022
- Active Directory Domain Services
- `contoso.local`
- Microsoft Entra ID
- Microsoft Entra Connect Sync
- Password Hash Synchronization
- OU-based synchronization scoping

---

## 1. On-Premises Identity Source

Active Directory serves as the authoritative identity source for the
hybrid environment.

The domain contains organizational units representing departments such
as Engineering, Finance, HR, IT, Sales, and other enterprise resources.

Users are created and managed within Active Directory before being
synchronized to Microsoft Entra ID.

### Evidence — Active Directory Structure

<img width="944" alt="Active Directory Users and Computers full window with OU tree" src="pictures/01.png" />

**What this demonstrates:**  
An established on-premises Active Directory identity source with
organizational separation of enterprise identities.

---

## 2. Microsoft Entra Cloud Sync Evaluation

Microsoft Entra Cloud Sync was initially evaluated as the synchronization
architecture.

The Microsoft Entra Provisioning Agent was successfully:

- Installed on the Windows Server environment
- Registered with the Microsoft Entra tenant
- Configured to access `contoso.local`
- Configured with a group Managed Service Account (gMSA)
- Detected as active by Microsoft Entra

Provisioning attempts, however, repeatedly failed with:

`HybridIdentityServiceAgentTimeout`

and:

`ConnectorTimeout`

The Microsoft Entra provisioning service reported that it did not receive
a timely response from the on-premises provisioning environment.

### Troubleshooting Performed

The investigation included:

- Verified provisioning-agent service status
- Verified agent registration with Microsoft Entra
- Validated the provisioning-agent gMSA
- Verified Active Directory/domain-controller accessibility
- Verified outbound HTTPS connectivity over TCP 443
- Verified outbound HTTP connectivity over TCP 80
- Successfully connected to Microsoft provisioning services over HTTPS
- Verified WinHTTP was configured for direct Internet access
- Reinstalled and reconfigured the provisioning agent
- Recreated the gMSA
- Recreated the Cloud Sync configuration

Despite these checks, the provisioning-agent timeout persisted.

### Evidence — Cloud Sync Failure

<img width="865" alt="Entra Cloud sync, provision on demand failed" src="pictures/02.png" />

**What this demonstrates:**  
Identification and investigation of a persistent hybrid identity
provisioning failure before selecting an alternative synchronization
architecture.

---

## 3. Microsoft Entra Connect Sync Deployment

To satisfy the hybrid identity requirement, Microsoft Entra Connect Sync
was deployed as the synchronization platform.

The configuration connected the `contoso.local` Active Directory forest
to the Microsoft Entra tenant.

### Synchronization Configuration

The deployment included:

- Password Hash Synchronization (PHS)
- Active Directory forest integration
- Microsoft Entra tenant integration
- Selected OU synchronization
- `ms-DS-ConsistencyGuid` source anchor
- User and group synchronization

OU filtering was used to control which portions of the Active Directory
environment participate in synchronization rather than synchronizing the
entire directory indiscriminately.

### Evidence — OU Filtering

<img width="957" alt="Entra Connect Sync wizard, Domain and OU filtering" src="pictures/03.png" />

**What this demonstrates:**  
Controlled synchronization scope based on organizational requirements
rather than unrestricted directory synchronization.

---

## 4. Synchronization Validation

After configuration, Microsoft Entra Connect initiated the initial
synchronization cycle.

Synchronization Service Manager confirmed successful execution of the
identity synchronization pipeline.

The synchronization process completed:

- Full Import — **Success**
- Full Synchronization — **Success**
- Export — **Success**

### Evidence — Successful Synchronization Engine

<img width="956" alt="Synchronization Service Manager runs" src="pictures/04.png" />

**What this demonstrates:**  
Successful processing of identities through the Microsoft Entra Connect
synchronization engine from import through cloud export.

---

## 5. Microsoft Entra ID Validation

The final validation was performed directly within Microsoft Entra ID.

On-premises Active Directory identities, including departmental users,
were successfully synchronized in the Microsoft Entra tenant.

This confirmed the complete identity synchronization path:

Active Directory → Entra Connect Sync → Microsoft Entra ID

### Evidence — Synchronized Identities

<img width="778" alt="Entra Users list (13 users), on-premises sync column" src="pictures/05.png" />

**What this demonstrates:**  
On-premises identities successfully reaching Microsoft Entra ID,
confirming that the hybrid identity architecture is operational.

---

## 6. Final Architecture

The completed hybrid identity environment uses Microsoft Entra Connect
Sync to bridge the on-premises Active Directory environment with
Microsoft Entra ID.

Final identity flow:

```text
On-Premises Active Directory
        |
        |  Identity + Password Hash Synchronization
        v
Microsoft Entra Connect Sync
        |
        v
Microsoft Entra ID
        |
        +--> Conditional Access
        +--> Azure RBAC
        +--> Privileged Identity Management
        +--> Identity Governance
        +--> Enterprise Applications
```

This provides the identity foundation for implementing additional
Zero Trust and identity-security controls throughout the enterprise
environment.

---

## Key Skills Demonstrated

- Hybrid identity architecture
- Active Directory administration
- Microsoft Entra ID
- Microsoft Entra Connect Sync
- Password Hash Synchronization
- OU-based synchronization scoping
- Identity synchronization troubleshooting
- Provisioning-agent troubleshooting
- gMSA configuration and validation
- Synchronization monitoring and validation
- Hybrid identity migration/architecture decision-making

---

## Outcome

Successfully established hybrid identity between the on-premises
`contoso.local` Active Directory environment and Microsoft Entra ID.

After troubleshooting persistent Microsoft Entra Cloud Sync provisioning
timeouts, Microsoft Entra Connect Sync was implemented as the alternative
synchronization architecture.

The completed environment successfully imports, synchronizes, and exports
on-premises identities to Microsoft Entra ID, providing the hybrid identity
foundation required for subsequent access management, Conditional Access,
privileged access, and identity governance controls.

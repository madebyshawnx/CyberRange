# Enterprise Active Directory Administration

By Shawn Thomas · [All labs](../README.md)

This project documents the deployment, administration, and troubleshooting of an enterprise-style Active Directory environment built in a virtualized lab. The objective was to gain hands-on experience with identity management, authentication, access control, Group Policy, DNS, and common enterprise troubleshooting scenarios.

The lab was designed to simulate a small corporate environment and demonstrate the technologies and workflows commonly used by Help Desk, System Administration, IAM, SOC, and Cybersecurity professionals.

<img width="518" height="456" alt="VirtualBox Manager with the DC01 and Sales_PC01 virtual machines" src="https://github.com/user-attachments/assets/4550cff1-1ff3-40e4-826a-7b385d02b75f" />

---

## Lab Architecture
### Environment
- Windows Server 2022 (Domain Controller)
- Windows 10 Pro (Domain Workstation)
- VirtualBox
- Active Directory Domain Services (AD DS)
- DNS
- Group Policy
- SMB File Shares
### Domain
- Domain Name: contoso.local
- Domain Controller: DC01
- Workstation: SALES-PC01
### Technologies Used
- Active Directory Domain Services
- DNS
- Group Policy
- Kerberos
- SMB
- NTFS
- Windows Server 2022
- Windows 10 Pro
- VirtualBox
- Event Viewer
### Skills Demonstrated
- Active Directory Administration
- Identity and Access Management (IAM)
- Role-Based Access Control (RBAC)
- DNS Administration
- Group Policy Management
- Windows Administration
- Authentication Troubleshooting
- Kerberos Analysis
- Event Log Analysis
- SMB File Sharing
- NTFS Permissions Management
- Root Cause Analysis
- Enterprise Troubleshooting

--- 

## Active Directory Deployment
Configured Active Directory Domain Services and promoted the server to a Domain Controller.

## Organizational Units (OUs)

Created and organized the following OUs:

- HR
- Sales
- IT
- Finance
- Workstations
- Servers

This structure was used to logically separate users, computers, and administrative functions.

<img width="518" alt="Active Directory Users and Computers: OUs of the domain" src="pictures/01.png" />

<img width="334" alt="Active Directory Users and Computers tree with the Finance, HR, IT and Sales OUs circled" src="pictures/02.png" />

---

## Identity and Access Management

### User Administration

Created and managed domain user accounts within Active Directory.

Examples:

- Mike Davis
- Chris Walker

<img width="511" alt="Active Directory Users and Computers Sales OU with Chris Walker, Mike Davis and Sales_Users" src="pictures/03.png" />

### Security Groups

Created department-based security groups including:

- Sales_Users
- HR_Users
- IT_Admins

<img width="515" alt="Sales_Users group properties, Members tab" src="pictures/04.png" />

### Role-Based Access Control (RBAC)

Implemented RBAC by assigning permissions to security groups rather than individual users.

Benefits:

- Improved scalability
- Simplified administration
- Reduced permission misconfigurations
- Streamlined onboarding and offboarding processes

---

## DNS Configuration

Configured Active Directory-integrated DNS.

Verified:

- Forward Lookup Zones
- Internal domain name resolution
- Workstation communication with domain services

<img width="517" alt="DNS Manager forward lookup zones over Server Manager" src="pictures/05.png" />

Demonstrated the critical dependency between Active Directory and DNS.

## Enterprise Workstation Deployment

Configured a Windows 10 Pro workstation and joined it to the domain.

<img width="517" alt="Windows 10 UAC prompt on Sales_PC01 after domain join" src="pictures/06.png" />

Validated:

- Domain authentication
- Domain membership
- Communication with the Domain Controller
- Centralized identity management

## File Server and Access Control

### SMB Shares

<img width="519" alt="File Explorer Quick access with the CompanyShares folder circled" src="pictures/07.png" />

Created department-based file shares for:

- HR
- Sales
- IT
- Finance

### NTFS Permissions

<img width="521" alt="Sales folder properties, Security tab, Sales_Users permissions" src="pictures/08.png" />

Configured Read, Write, Modify and Full Control permissions using Active Directory security groups.

### Effective Permissions

Validated how SMB Share permissions and NTFS permissions combine to determine a user's effective access.

---

## Group Policy Administration

<img width="518" alt="Group Policy Management, Default Domain Policy" src="pictures/09.png" />

Implemented centralized policy management using Group Policy.

### Password Policy

<img width="520" alt="Group Policy Management Editor, Password Policy" src="pictures/10.png" />

Configured:

- Password complexity requirements
- Minimum password length
- Password history enforcement

### Account Lockout Policy

<img width="517" alt="Group Policy Management Editor, Account Lockout Policy" src="pictures/11.png" />

Configured:

- Account lockout threshold
- Lockout duration
- Reset counter settings

### Drive Mapping

Created a Group Policy Object that automatically maps drive S: to `\\DC01\Sales` for Sales department users.

<img width="522" alt="Group Policy Management, Sales Drive Mapping GPO" src="pictures/12.png" />

<img width="518" height="487" alt="Sales_PC01 This PC with the mapped Sales Share (S:)" src="https://github.com/user-attachments/assets/4b95548e-89b7-433b-be7f-1b624e47d5fc" />

## Authentication and Security Monitoring

### Event Viewer Analysis

<img width="519" alt="Event Viewer Security log on DC01, event 4634" src="pictures/13.png" />

Investigated Windows Security logs and authentication events.

### Kerberos Authentication

<img width="517" alt="Event 4771 Kerberos pre-authentication failed for Mike.D" src="pictures/14.png" />

Analyzed Event ID 4771:

- Kerberos pre-authentication failure
- Failed domain authentication attempt
- Authentication troubleshooting workflow

### Security Monitoring Concepts

Reviewed:

- Authentication telemetry
- Failed authentication events
- Kerberos authentication processes
- Event log investigation

## Troubleshooting Scenarios

### DNS Troubleshooting

#### Issue

- Group Policy failed to process after the workstation DNS server was changed from the internal Active Directory DNS server to a public DNS server.

#### Investigation

<img width="519" alt="Command prompt: ping works, nslookup and gpupdate fail" src="pictures/15.png" />

Observed:

- Failed domain name resolution
- Failed Group Policy updates
- Internal resources no longer resolving

#### Root Cause

- The workstation was configured to use Google's public DNS service instead of the internal Active Directory DNS server.

#### Resolution

- Restored the correct DNS configuration and flushed the local DNS cache.

#### Validation

Confirmed:

- Successful domain name resolution
- Successful Group Policy processing
- Restored communication with Active Directory services

### Group Policy Troubleshooting

#### Issue

Users reported the Sales mapped drive (S:) was missing.

#### Investigation

<img width="518" alt="gpresult output for Mike Davis, Sales Drive Mapping not applied" src="pictures/16.png" />

Checked:

- Network connectivity
- Authentication
- SMB share accessibility
- User permissions

Used `gpresult /r` to investigate Group Policy processing.

#### Root Cause

- The drive mapping configuration had been removed from the Group Policy Object.

#### Resolution

- Recreated the mapped drive policy.

#### Validation

<img width="517" height="478" alt="Sales_PC01 This PC with Sales Share (S:) back" src="https://github.com/user-attachments/assets/e3f5d0a3-e072-4bfc-8b0b-20035d5bb1b6" />

- Confirmed automatic restoration of the mapped drive upon policy refresh.

---

## Key Takeaways

This lab reinforced the importance of foundational enterprise technologies that support cybersecurity operations. Concepts such as DNS, Active Directory, Kerberos, Group Policy, and access control are critical to understanding how authentication, authorization, and resource access function within enterprise environments.

The project also provided practical experience troubleshooting real-world issues involving DNS resolution, Group Policy processing, authentication, and file share access.

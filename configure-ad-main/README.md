# Active Directory on Azure Virtual Machines

By Shawn Thomas · [All labs](../README.md)

![Microsoft Active Directory Logo](https://i.imgur.com/pU5A58S.png)

This tutorial outlines the implementation of on-premises Active Directory within Azure Virtual Machines.

> **Lab use only.** Do this only on machines you own, in a network made for testing. Use your own passwords, never ones printed in a guide.
>
> Limit Remote Desktop to **My IP address** in both machines' network security groups. This lab ends with every domain user allowed to sign in remotely, so a guessed password would be enough to get in.

## Environments and Technologies Used

- Microsoft Azure (Virtual Machines/Compute)
- Remote Desktop
- Active Directory Domain Services
- PowerShell

## Operating Systems Used

- Windows Server 2022
- Windows 10 (21H2)

## High-Level Deployment and Configuration Steps

- Deploy and configure a new domain controller (DC-1) with Active Directory Domain Services and create the domain (mydomain.com). 
- Create Organizational Units (OUs) for employees, admins, and clients. Add a domain admin account (jane_admin) and promote it for ongoing management.  
- Join Client-1 to the new domain, verify membership in ADUC, and organize it under the _CLIENTS OU.  
- Configure remote desktop access for domain users on Client-1, bulk-create employee accounts with a PowerShell script, and validate login with new user credentials. 

## Deployment and Configuration Steps

### 1. Start the two machines and set up the domain

![Setting up DC-1 and Client-1 in Azure](https://i.imgur.com/EQ2c2TH.png)

I began the lab by turning on the DC-1 and Client-1 virtual machines in the Azure portal. Once DC-1 was running, I logged in and installed Active Directory Domain Services, then promoted the machine to a domain controller by creating a new forest named mydomain.com. After the restart, I logged back into DC-1 using the domain account mydomain.com\labuser.

### 2. Create the units and the admin account

![Creating the organizational units and the admin account](https://i.imgur.com/f6Z268v.png)

Next, I created a domain admin account. Inside Active Directory Users and Computers (ADUC), I created an Organizational Unit (OU) named _EMPLOYEES and another OU named _ADMINS. Within the _ADMINS OU, I created a new user account called Jane Doe with the username jane_admin and a password. Choose a strong one of your own here. I added jane_admin to the Domain Admins security group, logged out of DC-1, and then logged back in as mydomain.com\jane_admin, which became my permanent administrator account.

### 3. Join Client-1 to the domain

![Joining Client-1 to the domain](https://i.imgur.com/Hv776zR.png)

I then joined Client-1 to the domain. Logging into Client-1 as the original local admin account (labuser), I changed the computer settings to join the mydomain.com domain, which forced a restart. Returning to DC-1, I verified in ADUC that Client-1 appeared as a domain member. To keep things organized, I created an OU named _CLIENTS and moved Client-1 into it. At this stage, the core domain setup was complete. If stopping for the day, I powered down the VMs from the Azure portal instead of deleting them, since they would be needed for future labs.

### 4. Allow domain users to sign in remotely

![Turning on Remote Desktop for domain users](https://i.imgur.com/lPCLBv9.png)

Next, I again turned on both DC-1 and Client-1 from the Azure portal. On Client-1, I logged in as mydomain.com\jane_admin and enabled Remote Desktop through system properties. I allowed domain users remote access, which ensured that regular, non-administrative accounts could now log into Client-1. In a real-world environment, this would typically be done with Group Policy so the setting could be applied across many systems at once.

![Remote access for domain users on Client-1](https://i.imgur.com/CUqTBlB.png)

### 5. Create many users with a script

![Creating many domain users with PowerShell](https://i.imgur.com/Asx2F1F.png)

The final step was to bulk-create domain user accounts. On DC-1, I logged in as jane_admin, opened PowerShell ISE as administrator, and pasted in a provided script. That script isn't in this repo. [Create-LabUsers.ps1](Create-LabUsers.ps1) was written later to do the same job, with made-up names and a password that you type in. Running the provided script automatically created multiple employee accounts inside the _EMPLOYEES OU. After verifying in ADUC that the accounts had been added, I tested the setup by logging into Client-1 with one of the new accounts using the password that the provided script set. This confirmed that domain users could access the machine via Remote Desktop.

To use Create-LabUsers.ps1, download it to DC-1. In PowerShell as administrator, run `Unblock-File .\Create-LabUsers.ps1`, then `.\Create-LabUsers.ps1 -Count 20`.

To finish the lab, I left the environment intact since future exercises will build on it. To save costs in Azure, I simply stopped the VMs from the portal instead of deleting them. When you no longer need the lab, delete its resource group in Azure, because stopped machines still cost money for their disks.

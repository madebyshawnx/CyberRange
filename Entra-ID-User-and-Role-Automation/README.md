# Entra ID User and Role Automation with PowerShell

By Shawn Thomas · [All labs](../README.md)

In this lab, I automated identity lifecycle tasks inside my Microsoft Entra ID (Azure AD) tenant using PowerShell 7 and the Microsoft Graph module.
The automation created users from a CSV file, organized them into security groups, assigned departments, and delegated administrative roles, simulating how IAM engineers use scripting to manage users at scale instead of relying only on the Azure portal.

This lab builds on the secure tenant created previously and focuses on PowerShell-based automation for provisioning and access management.

## Objectives

By the end of this lab, I completed the following:

- Imported user data from a .csv file into Entra ID using PowerShell

- Automatically created 10 cloud-only users with custom passwords

- Created and organized department-based security groups (HR, IT, Finance)

- Added users to their respective groups using conditional logic

- Updated user department attributes programmatically

- Created a static security group for Finance users, and tried a dynamic one

- Assigned the User Administrator role to the Helpdesk Admin account using Microsoft Graph

---

## Tools Used

- PowerShell 7

- Microsoft Graph PowerShell module

- Azure Portal (Microsoft Entra ID)

- CSV user data file

- Microsoft Graph API endpoints (via PowerShell)

---

> **The scripts aren't in this repo.** Create-Users.ps1, Create-Groups.ps1, Set-Departments.ps1 and the CSV file are described below but not included. If you write your own, don't keep real passwords in a CSV file: ask for one when the script runs, and make each user change it at first sign-in.

## Importing Users from CSV

To start, I wrote a PowerShell script (Create-Users.ps1) that reads user information from a .csv file containing DisplayName, UserPrincipalName, and Password columns.
The script loops through each record and creates Entra ID users automatically using New-MgUser.

(This step automated user provisioning instead of manually creating each account in the portal.)

<img width="682" alt="users.csv open in Notepad with the ten lab users" src="pictures/01.png" />

<img width="1048" alt="PowerShell creating the ten users from the CSV file and listing them" src="pictures/02.png" />

---

## Creating and Assigning Security Groups

Next, I created three department-based groups — HR_Team, IT_Team, and Finance_Team — using PowerShell (Create-Groups.ps1).
Each group was verified in Entra ID and populated with users automatically based on their display name patterns (User01–User03 for HR, etc.).
(This simulates how IAM engineers use automation to manage large organizational structures dynamically.)

<img width="1057" alt="PowerShell running Create-Groups.ps1, three groups made" src="pictures/03.png" />

---

## Assigning Departments

After group creation, I ran the Set-Departments.ps1 script to update each user’s Department attribute in Entra ID according to their group membership.
The script used Update-MgUser to set HR, IT, or Finance for each user. (This aligns identity metadata across the directory.)

<img width="1123" alt="PowerShell setting the department on each user" src="pictures/04.png" />

---

## Creating a Static Finance Group and Trying a Dynamic One

To explore advanced automation, I created a static Finance group and tried a dynamic one.

The static group was manually populated via PowerShell.

I also tried to set up a dynamic group that would include every user whose Department equals "Finance."

<img width="1161" alt="PowerShell listing the Finance group members" src="pictures/05.png" />

---

## Assigning Administrative Roles

Finally, I automated role delegation using Microsoft Graph PowerShell.
I retrieved the User Administrator role ID and added the Helpdesk Admin account as a member.
This simulated granting delegated administrative privileges securely and reproducibly.

<img width="961" alt="PowerShell creating the Helpdesk Admin account" src="pictures/06.png" />

The web portal confirms that the Helpdesk Admin account was created through PowerShell.

<img width="1568" alt="The User Administrator role in the Azure portal with Helpdesk Admin assigned" src="pictures/07.png" />

---

## Reflection

This lab demonstrated how identity engineers use PowerShell automation to manage users, groups, and roles efficiently.
Instead of manually creating accounts and assignments in the GUI, I leveraged Microsoft Graph PowerShell to handle much of the IAM lifecycle — provisioning, grouping, department tagging, and delegated administration.
By using scripts like Create-Users.ps1, Create-Groups.ps1, and Set-Departments.ps1, I built a repeatable and scalable IAM process, reducing manual error and preparing the tenant for enterprise-level automation workflows.

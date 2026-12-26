# Azure AD Tenant Deployment with MFA & Identity Administration

By Shawn Thomas · [All labs](../README.md)

In this lab, I created a dedicated Azure AD (Entra ID) tenant and secured it by enabling Multi-Factor Authentication (MFA) for the global admin account. I also installed and connected PowerShell 7, the Microsoft Graph module, and the Azure CLI to manage the tenant through command-line tools instead of just the GUI.

This lab simulates how IAM engineers set up a secure and manageable identity environment from scratch.

## Objectives

By the end of this lab, I completed the following:

- Created a separate Azure AD tenant
- Set up and secured a Global Administrator account with MFA
- Installed and authenticated via:
  - PowerShell 7
  - Microsoft Graph PowerShell Module
  - Azure CLI
- Verified the tenant setup using CLI commands

---

<img width="1400" height="808" alt="Microsoft Entra graphic: Azure Active Directory, Permissions Management and Verified ID" src="https://github.com/user-attachments/assets/b8bfc939-bbfb-4c12-9c53-c97d23b31919" />

## Tools Used

- Azure Portal
- PowerShell 7
- Microsoft Graph PowerShell
- Azure CLI
- Microsoft Authenticator App (for MFA)

---

## Created a brand-new Azure AD tenant

To start the lab, I signed in to the Azure Portal and created a brand-new Entra ID (Azure AD) tenant instead of using my personal account. I went to Azure Active Directory → Manage tenants → Create, selected Azure AD as the tenant type, and entered the organization name, domain (onmicrosoft.com), and region. After deployment finished, I switched into the new tenant using the “Switch tenant” option. This gave me an isolated identity environment where I could configure users, MFA, and admin settings without mixing anything with a personal account.  

<img width="963" alt="Azure tenant Overview, basic information" src="pictures/01.png" />

---

## Added a Global Administrator account

To secure and manage the new tenant properly, I created a cloud-only Global Administrator account instead of using my personal Microsoft identity. From the Entra ID portal, I went to Users → New user → Create new user, entered the name and username in the tenant’s domain, and let Azure generate a temporary password. After creating the account, I confirmed it showed up under the tenant’s user list and made sure it was recognized as a directory-native identity instead of an external account. This account became the primary admin for all future IAM configuration and security tasks.

<img width="1357" alt="Azure portal Users list with the two lab accounts" src="pictures/02.png" />

---

## Enabled MFA for the Admin Account

After creating the Global Administrator account, I immediately enabled MFA to protect high-privilege access. In the Entra ID portal, I went to Users → Per-user MFA settings, selected the admin account, and enforced MFA. When I signed in with the new credentials, Azure prompted me to register the Microsoft Authenticator app and complete verification. Enabling MFA at this stage ensures that even if someone gains the admin password, they still can’t access the tenant without the second authentication factor.

<img width="1423" alt="The per-user multifactor authentication page, with a notice that it was enabled" src="pictures/03.png" />

---

## Installed PowerShell 7 and connected with Connect-MgGraph

To start managing the tenant through the command line, I installed PowerShell 7 and set it as my default shell. After launching it, I installed the Microsoft Graph PowerShell module using Install-Module Microsoft.Graph and then authenticated with the tenant using Connect-MgGraph. This allowed me to connect directly to Entra ID from PowerShell instead of relying only on the Azure portal, which is how IAM engineers manage users, roles, and policies at scale in real environments.

<img width="1240" alt="PowerShell 7: Install-Module Microsoft.Graph and Connect-MgGraph" src="pictures/04.png" />

<img width="1144" alt="PowerShell showing the Microsoft Graph connection details (Get-MgContext)" src="pictures/05.png" />

---

## Installed and used Azure CLI (az login)

To enable command-line management of my Azure tenant, I installed the Azure CLI and authenticated using az login with my tenant ID. This allowed me to securely access and manage Azure resources from the terminal instead of relying solely on the web portal. After logging in, I confirmed the connection with az account show, which returned my tenant context and verified that the CLI was properly authenticated.

<img width="1027" height="599" alt="Browser page: signed in to the Azure command line" src="https://github.com/user-attachments/assets/3d063494-8e76-4d22-bbd0-9b515e6838ac" />

<img width="1387" alt="PowerShell: az account show output" src="pictures/06.png" />

---

## Reflection

To build a secure and isolated cloud identity environment, I first created a brand-new Azure AD tenant to separate organizational identities from any personal Microsoft accounts. I then added a dedicated Global Administrator account to manage the directory with full control, rather than relying on default or external identities. To strengthen access security from the start, I enabled MFA on the admin account so that privileged login attempts require a second factor. After that, I installed PowerShell 7 and connected using the Microsoft Graph module via Connect-MgGraph, which allowed me to verify access and prepare for scripting and automation tasks. Finally, I installed the Azure CLI and authenticated with az login to confirm command-line access to the tenant, ensuring I could manage identities and configurations using both portal and CLI-based tooling.

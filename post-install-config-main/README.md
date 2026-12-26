# osTicket: Setup

By Shawn Thomas · [All labs](../README.md)

![osTicket logo](https://i.imgur.com/Clzj7Xs.png)

This tutorial outlines the post-install configuration of the open-source help desk ticketing system osTicket.

## Environments and Technologies Used

- Microsoft Azure (Virtual Machines/Compute)
- Remote Desktop
- Internet Information Services (IIS)

## Operating Systems Used

- Windows 10 (21H2)

## Post-Install Configuration Objectives

- Configure Roles for grouping permissions 
- Set up Departments to manage ticket visibility 
- Create Teams by combining agents across departments
- Configure Agents and Users
- Define SLA Plans and Help Topics to manage ticket workflows

## Configuration Steps

### 1. Sign in to the admin panel

![The admin sign-in page](https://i.imgur.com/qpDt7XH.png)

In this part of the lab, I logged into the Admin/Analyst page at http://localhost/osTicket/scp/login.php, while end users could access the customer portal at http://localhost/osTicket. I noted the difference between the Agent Panel (where staff manage tickets) and the Admin Panel (where administrators configure the system).

### 2. Create a role and a department

![Creating a role](https://i.imgur.com/EVe3opl.png)

Next, I configured roles to group permissions by going to Admin Panel → Agents → Roles, and created a role called Supreme Admin with full permissions. After this, I set up departments (which control ticket visibility) under Admin Panel → Agents → Departments, creating a department called SysAdmins.

### 3. Create a team

![Creating a team](https://i.imgur.com/JctkFkj.png)

I then configured teams, which allow agents from different departments to be grouped together. Under Admin Panel → Agents → Teams, I created a team called Online Banking.

### 4. Set who can open tickets

![The user settings for creating tickets](https://i.imgur.com/HGSG5Zn.png)

For ticket creation settings, I went to Admin Panel → Settings → User Settings and unchecked the option that allows unregistered users to create tickets. This enforces registration and login before ticket submission.

### 5. Add agents and users

![Adding agents and users](https://i.imgur.com/efBoWh1.png)

Next, I added agents (workers) under Admin Panel → Agents → Add New. I created two agents: Jane (assigned to the SysAdmins department) and John (assigned to the Support department). Similarly, I added users (customers) under Agent Panel → Users → Add New, creating two users: Karen and Ken.

### 6. Set response times

![Creating the three response time plans (SLA)](https://i.imgur.com/zKQLM99.png)

After setting up users, I configured SLAs under Admin Panel → Manage → SLA. I created three SLA plans: Sev-A (1 hour, 24/7), Sev-B (4 hours, 24/7), and Sev-C (8 hours, business hours only). These determine response time requirements for tickets.

### 7. Add help topics

![Adding help topics](https://i.imgur.com/61tf5L4.png)

Finally, I created help topics under Admin Panel → Manage → Help Topics, adding categories such as Business Critical Outage, Personal Computer Issues, Equipment Request, Password Reset, and Other. These topics help route tickets properly when customers create them.

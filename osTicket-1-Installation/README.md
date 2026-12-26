# osTicket: Installation

By Shawn Thomas · [All labs](../README.md)

![osTicket logo](https://i.imgur.com/Clzj7Xs.png)

This tutorial outlines the prerequisites and installation of the open-source help desk ticketing system osTicket.

> **Lab use only.** This lab uses software versions that no longer get security fixes, and settings that are too open for a real server. Build it on a throwaway machine, never put real tickets or names in it, and delete the machine when you finish.
>
> - Limit Remote Desktop to **My IP address** in the machine's network security group.
> - Choose your own passwords, a different one for each account.
> - For a real help desk, follow [osTicket's own installation guide](https://docs.osticket.com/en/latest/) with supported versions of PHP and MySQL.

## Environments and Technologies Used

- Microsoft Azure (Virtual Machines/Compute)
- Remote Desktop
- Internet Information Services (IIS)

## Operating Systems Used

- Windows 10 (21H2)

## List of Prerequisites

- Download the files below from their makers. The zip that this lab was built from (osTicket-Installation-Files.zip) belongs to a training course and isn't in this repo.
  - [osTicket v1.15.8](https://github.com/osTicket/osTicket/releases/tag/v1.15.8), the version used here. The newest one needs a newer PHP
  - [PHP for Windows](https://windows.php.net/download/) and its [older versions](https://windows.php.net/downloads/releases/archives/)
  - [MySQL Community Server](https://downloads.mysql.com/archives/community/)
  - [IIS URL Rewrite](https://www.iis.net/downloads/microsoft/url-rewrite)
  - [Visual C++ runtime](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist)
  - [HeidiSQL](https://www.heidisql.com/download.php)
- Install and enable IIS in Windows with CGI
- Install PHP Manager for IIS (PHPManagerForIIS_V1.5.0.msi)
- Install the Rewrite Module (rewrite_amd64_en-US.msi)
- Create the directory C:\PHP and unzip (php-7.3.8-nts-Win32-VC15-x86.zip) into the folder
- Install VC_redist.x86.exe
- Install MySQL 5.5.62 (mysql-5.5.62-win32.msi)

## Installation Steps

### 1. Create the virtual machine

![The virtual machine for osTicket in Azure](https://i.imgur.com/SAPqiLy.png)

In this lab, I began by creating an Azure Windows 10 virtual machine named osticket-vm with 4 vCPUs, using the username labuser and a password (choose a strong one of your own), then connected to it through Remote Desktop. Allow Remote Desktop only from your own address. 

### 2. Get the installation files

![The installation files on the machine's desktop](https://i.imgur.com/f0dfIoA.png)

Once inside the VM, I downloaded and unzipped the osTicket-Installation-Files.zip to the desktop, which created a folder containing all of the required installation files.

### 3. Turn on IIS with CGI

![Turning on IIS with CGI in Windows Features](https://i.imgur.com/LP4YGVf.png)

The next step was enabling IIS with CGI by going into Windows Features and checking the CGI option under World Wide Web Services.

### 4. Install the IIS add-ons

![Installing PHP Manager for IIS and the Rewrite Module](https://i.imgur.com/A7UIdaj.png)

After IIS was installed, I installed PHP Manager for IIS and the Rewrite Module from the provided folder.

### 5. Install PHP and MySQL

![Installing PHP and MySQL and registering PHP in IIS](https://i.imgur.com/Ra92RIx.png)

Next, I created a directory at C:\PHP and unzipped PHP 7.3.8 into it, followed by installing the VC_redist.x86.exe runtime. I then installed MySQL 5.5.62 using the Typical setup option, ran the configuration wizard with a Standard configuration, and set the root user's password. Choose a strong one of your own here. With that completed, I opened IIS as Administrator, registered PHP in IIS by pointing PHP Manager to C:\PHP\php-cgi.exe, and restarted IIS to apply the changes.

### 6. Install osTicket

![The osTicket setup page and the PHP extensions](https://i.imgur.com/TFZfVu9.png)

Afterward, I unzipped osTicket v1.15.8 from the installation folder, copied the “upload” folder into C:\inetpub\wwwroot, and renamed it to “osTicket.” Reloading IIS allowed me to browse to the osTicket site, where I confirmed some extensions were missing. To fix this, I returned to IIS, opened PHP Manager, and enabled php_imap.dll, php_intl.dll, and php_opcache.dll. Once enabled, refreshing the osTicket site showed that the extensions were now active.

### 7. Set permissions and run the setup

![Setting file permissions and finishing the osTicket setup](https://i.imgur.com/oRwAiq5.png)

I then configured the osTicket files by renaming ost-sampleconfig.php to ost-config.php and changing its permissions to remove inheritance, giving Everyone full control so that the installer could write to it. That is too open to leave in place. A safer choice is to give Modify only to IUSR and IIS_IUSRS, the identities that the web server uses. Back in the browser setup, I provided the helpdesk name and a default email. I installed HeidiSQL from the folder, connected to MySQL as root with that password, and created a database called osTicket. Returning to the browser, I entered the database name along with the root credentials and clicked Install Now, completing the installation successfully.

### 8. Lock it down and finish

![osTicket after the installation](https://i.imgur.com/LSA5UQM.png)

Finally, I secured the installation by deleting the setup folder from C:\inetpub\wwwroot\osTicket and setting the ost-config.php file to read-only. Then tidy its permissions, in this order: in Properties > Security > Advanced, click Enable inheritance, remove the "Everyone" entry, and open the site again to check that it still loads. The osTicket installation is then complete, with the admin panel accessible at http://localhost/osTicket/scp/login.php and the end-user portal at http://localhost/osTicket/.

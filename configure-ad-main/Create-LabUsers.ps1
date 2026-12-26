<#
.SYNOPSIS
  Creates made-up test users in one OU of a lab domain.
.DESCRIPTION
  Run it on the lab's domain controller, as a domain administrator.
  It asks for the first password, so no password is stored in this file.
  Try it with -WhatIf first: that shows what it would do and changes nothing.
  Written in December 2026, after the lab, and not yet run on a lab domain.
.EXAMPLE
  .\Create-LabUsers.ps1 -Count 20 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateRange(1, 500)][int]$Count = 20,
    [string]$OuName = "_EMPLOYEES",
    [Parameter(Mandatory = $true)][securestring]$InitialPassword
)

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory

$domain = Get-ADDomain
$ouPath = "OU=$OuName,$($domain.DistinguishedName)"

if (-not (Get-ADOrganizationalUnit -Filter "Name -eq '$OuName'" -SearchBase $domain.DistinguishedName -SearchScope OneLevel)) {
    throw "The OU '$OuName' does not exist in $($domain.DNSRoot). Create it first."
}

foreach ($i in 1..$Count) {
    $name = "labuser{0:d3}" -f $i

    if (Get-ADUser -Filter "SamAccountName -eq '$name'") {
        Write-Host "$name already exists, skipped"
        continue
    }

    if ($PSCmdlet.ShouldProcess($name, "Create user in $ouPath")) {
        # Remote Desktop refuses accounts that must change their password first,
        # so this lab leaves that off. In real use, set ChangePasswordAtLogon to $true.
        try {
            New-ADUser -Name $name `
                -SamAccountName $name `
                -UserPrincipalName "$name@$($domain.DNSRoot)" `
                -Path $ouPath `
                -AccountPassword $InitialPassword `
                -ChangePasswordAtLogon $false `
                -Enabled $true
        }
        catch {
            # A refused password can leave a disabled account behind. Remove it, so a second run works.
            Get-ADUser -Filter "SamAccountName -eq '$name'" | Remove-ADUser -Confirm:$false
            throw
        }
        Write-Host "$name created"
    }
}

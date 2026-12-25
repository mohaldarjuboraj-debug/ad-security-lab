# Run on your own lab domain controller (domain: lab.local) as a domain admin.
#Requires -Modules ActiveDirectory
if ((Get-ADDomain).DNSRoot -ne "lab.local") { throw "Refusing to run outside lab.local" }

$password = Read-Host "Password for the test users" -AsSecureString
New-ADOrganizationalUnit -Name "LabUsers"
$ou = "OU=LabUsers,$((Get-ADDomain).DistinguishedName)"
1..5 | ForEach-Object {
    New-ADUser -Name "labuser$_" -SamAccountName "labuser$_" -Path $ou -AccountPassword $password -Enabled $true
}
auditpol /set /subcategory:"Logon" /failure:enable
auditpol /set /subcategory:"Credential Validation" /failure:enable
auditpol /set /subcategory:"Kerberos Authentication Service" /failure:enable

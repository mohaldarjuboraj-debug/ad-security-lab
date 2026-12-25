# Run on your own lab DC.
if ((Get-ADDomain).DNSRoot -ne "lab.local") { throw "Refusing to run outside lab.local" }

Set-ADDefaultDomainPasswordPolicy -Identity "lab.local" `
    -MinPasswordLength 14 `
    -LockoutThreshold 10 `
    -LockoutDuration "00:15:00" `
    -LockoutObservationWindow "00:15:00"
Get-ADDefaultDomainPasswordPolicy

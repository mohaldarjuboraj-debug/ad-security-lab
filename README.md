# Active Directory Security Lab

Build a small domain, generate failed logons, detect a password spray pattern and harden the domain.

> Status: scripts written, not yet run. Add your results and screenshots before presenting this as completed work.

## Architecture
    [Windows 11 client] --- isolated virtual network --- [Windows Server DC, lab.local]

## Steps
1. Create both VMs on a host-only network. On an Apple Silicon Mac, x86 Windows Server does not run natively, so use a cloud VM, a spare PC or slow emulation.
2. Promote the server to a domain controller for `lab.local` and join the client.
3. Run `1-setup-users.ps1` on the DC.
4. On the client, try signing in to each of `labuser1` to `labuser5` once with a wrong password.
5. Run `2-detect-spray.ps1` on the DC and take a screenshot.
6. Run `3-harden.ps1` and record what changed.

## Limitations
Simple threshold detection; a slow spray would evade it. Lockout settings can also let an attacker lock users out.

## Results
_Add your screenshots and observations here._

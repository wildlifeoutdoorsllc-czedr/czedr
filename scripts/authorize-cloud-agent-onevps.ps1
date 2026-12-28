# Add this cloud agent's SSH public key to OneVPS root authorized_keys.
# Usage (from repo root):
#   AUTHORIZE-CLOUD-AGENT-ONEVPS.cmd
#   or
#   powershell -File scripts\authorize-cloud-agent-onevps.ps1

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'Czedr-SshDefaults.ps1')

$agentPublicKey = 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGHTIrBsQeE4/iv1IFwqzemQ9pSeKSGjA80VqiJ8Yafh czedr-onevps-deploy'

if (-not (Test-Path $script:CzedrSshKey)) {
    throw 'SSH key missing on this PC. Run MAKE-VPS-WORK.cmd first so OneVPS key login is set up.'
}

if (-not (Test-CzedrSshKeyAuth)) {
    throw 'This PC cannot SSH to OneVPS with key auth yet. Run CONNECT-TO-VPS.cmd and verify login, then rerun this script.'
}

$escapedKey = $agentPublicKey -replace "'", "'\''"
$remote = @"
umask 077
mkdir -p ~/.ssh
touch ~/.ssh/authorized_keys
grep -qF '$escapedKey' ~/.ssh/authorized_keys || echo '$escapedKey' >> ~/.ssh/authorized_keys
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
echo 'Cloud agent key is authorized on OneVPS.'
"@

Write-Host 'Authorizing cloud agent key on OneVPS (max 2 minutes)...' -ForegroundColor Cyan
Invoke-CzedrSsh -RemoteCommand $remote -BatchMode -Profile Quick | ForEach-Object { Write-Host $_ }
Write-Host 'Done. Reply "done" in Cursor and the agent can deploy.' -ForegroundColor Green

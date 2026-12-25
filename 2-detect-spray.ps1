# Run on the lab DC. Flags one source failing against several accounts.
param([int]$Minutes = 15, [int]$Threshold = 4)

$events = Get-WinEvent -FilterHashtable @{
    LogName = "Security"; Id = 4625, 4771; StartTime = (Get-Date).AddMinutes(-$Minutes)
} -ErrorAction SilentlyContinue

$rows = foreach ($e in $events) {
    $data = @{}
    ([xml]$e.ToXml()).Event.EventData.Data | ForEach-Object { $data[$_.Name] = $_.'#text' }
    [pscustomobject]@{ Source = $data["IpAddress"]; User = $data["TargetUserName"] }
}

$hits = $rows | Group-Object Source | ForEach-Object {
    $users = @($_.Group.User | Sort-Object -Unique)
    if ($users.Count -ge $Threshold) {
        [pscustomobject]@{ Source = $_.Name; Accounts = $users -join ", "; Failures = $_.Count }
    }
}
if ($hits) { $hits | Format-Table -AutoSize } else { "No password spray pattern found." }

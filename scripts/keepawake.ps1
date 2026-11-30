# Keep the system awake (prevent S0 Modern Standby idle entry) WITHOUT admin rights.
# Uses SetThreadExecutionState: ES_CONTINUOUS | ES_SYSTEM_REQUIRED.
# Screen is allowed to turn off; system is not allowed to sleep.
# ASCII only.

Add-Type -Namespace EnvMon -Name Power -MemberDefinition @'
[DllImport("kernel32.dll", SetLastError = true)]
public static extern uint SetThreadExecutionState(uint esFlags);
'@

$ES_CONTINUOUS      = 0x80000000
$ES_SYSTEM_REQUIRED = 0x00000001
$flags = $ES_CONTINUOUS -bor $ES_SYSTEM_REQUIRED

Write-Host "keepawake started (Ctrl+C to stop). flags=0x{0:X8}" -f $flags

while ($true) {
    [EnvMon.Power]::SetThreadExecutionState($flags) | Out-Null
    Start-Sleep -Seconds 60
}

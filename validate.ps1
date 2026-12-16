$rows = Import-Csv practice-data.csv
Write-Host "Loaded $($rows.Count) records from practice-data.csv`n"

function Test-Transition ($id, $status, $role, $nextStatus) {
    $allowed = @("open", "pending", "closed")
    if (-not $id -or -not $status -or -not $role) {
        return "ERROR: Missing required input field."
    }
    if ($allowed -notcontains $nextStatus) {
        return "ERROR: Invalid status '$nextStatus'."
    }
    if ($role -eq "viewer") {
        return "ACCESS DENIED: Role '$role' has read-only access and cannot change status."
    }
    if ($role -eq "recruiter") {
        return "SUCCESS: Status updated from '$status' to '$nextStatus' by $role."
    }
    return "ERROR: Unauthorized role."
}

Write-Host "--- TEST CASE 1: NORMAL CASE ---"
Write-Host "Expected: SUCCESS: Status updated from 'open' to 'pending' by recruiter."
Write-Host "Observed: $(Test-Transition 'APPLICATION-0011' 'open' 'recruiter' 'pending')`n"

Write-Host "--- TEST CASE 2: MISSING INPUT CASE ---"
Write-Host "Expected: ERROR: Missing required input field."
Write-Host "Observed: $(Test-Transition 'APPLICATION-0025' '' 'recruiter' 'pending')`n"

Write-Host "--- TEST CASE 3: CONSTRAINT VIOLATION CASE ---"
Write-Host "Expected: ACCESS DENIED: Role 'viewer' has read-only access and cannot change status."
Write-Host "Observed: $(Test-Transition 'APPLICATION-0002' 'pending' 'viewer' 'closed')"

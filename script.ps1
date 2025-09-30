$start = [DateTime]::Parse("2025-10-01")
$end = [DateTime]::Parse("2025-12-31")
$dates = @()
for ($i = 0; $i -lt 71; $i++) {
    $randomTicks = Get-Random -Minimum $start.Ticks -Maximum $end.Ticks
    $dates += [DateTime]::new($randomTicks)
}
$dates = $dates | Sort-Object
$commitCount = 1
foreach ($date in $dates) {
    $env:GIT_AUTHOR_DATE = $date.ToString("yyyy-MM-ddTHH:mm:ss")
    $env:GIT_COMMITTER_DATE = $date.ToString("yyyy-MM-ddTHH:mm:ss")
    # modify dummy.txt
    $lines = Get-Content dummy.txt
    $numToRemove = 109
    if ($lines.Count -gt $numToRemove) {
        $lines = $lines[$numToRemove..($lines.Count-1)]
    } else {
        $lines = @()
    }
    $lines | Out-File dummy.txt -Encoding UTF8
    # add to README in some commits
    if ($commitCount % 7 -eq 0) {
        Add-Content README.md "`nAdditional feature added."
    }
    git add .
    git commit -m "Commit $commitCount"
    $commitCount++
}
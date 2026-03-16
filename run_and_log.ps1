$webuiDir = "F:\Projects\AI Bedroom2\stable-diffusion-webui"
$logFile  = "F:\Projects\AI Bedroom2\webui_output.log"
$outFile  = "F:\Projects\AI Bedroom2\webui_stdout.log"
$errFile  = "F:\Projects\AI Bedroom2\webui_stderr.log"

"[$(Get-Date)] Starting webui via Start-Process..." | Out-File $logFile -Encoding utf8

$proc = Start-Process `
    -FilePath "cmd.exe" `
    -ArgumentList "/c webui-user.bat" `
    -WorkingDirectory $webuiDir `
    -NoNewWindow `
    -RedirectStandardOutput $outFile `
    -RedirectStandardError  $errFile `
    -PassThru

"[$(Get-Date)] Process started PID=$($proc.Id)" | Out-File $logFile -Append -Encoding utf8

# Stream both files into the combined log while process runs
while (-not $proc.HasExited) {
    Start-Sleep -Seconds 2
    $new = Get-Content $outFile -ErrorAction SilentlyContinue
    if ($new) { $new | Out-File $logFile -Append -Encoding utf8 }
    $newErr = Get-Content $errFile -ErrorAction SilentlyContinue
    if ($newErr) { $newErr | Out-File $logFile -Append -Encoding utf8 }
}

"[$(Get-Date)] Process exited: $($proc.ExitCode)" | Out-File $logFile -Append -Encoding utf8

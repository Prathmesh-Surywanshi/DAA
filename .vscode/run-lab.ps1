param([Parameter(Mandatory)][string]$Source)

$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $Source
Set-Location -LiteralPath $file.DirectoryName
$exe = [IO.Path]::ChangeExtension($file.FullName, '.exe')
$compiler = 'D:\cn-lab-check-d20f0ffbd\mingw64\bin\g++.exe'
# A running receiver locks its .exe. A second peer can reuse the same build.
$built = Get-Item -LiteralPath $exe -ErrorAction SilentlyContinue
if (!$built -or $built.LastWriteTimeUtc -lt $file.LastWriteTimeUtc -or
    $built.LastWriteTimeUtc -lt (Get-Item -LiteralPath $PSCommandPath).LastWriteTimeUtc) {
    & $compiler -std=c++14 -pthread -static $file.FullName -o $exe -lws2_32
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

$start = New-Object System.Diagnostics.ProcessStartInfo
$start.FileName = $exe
$start.WorkingDirectory = $file.DirectoryName
$start.UseShellExecute = $false

# Line coding, DNS and the PCAP reader work with no command-line arguments.
if (($file.Directory.Name -split '_', 2)[0] -in '3','4','5','6','7','10','11','12','13','18','19') {
    $exeName = $file.BaseName + '.exe'
    & $exe | ForEach-Object { Write-Host ($_ -replace '\b[\w-]+\.exe\b', $exeName) }
    Write-Host "Start the receiver/server first. For its peer, open another terminal in $($file.DirectoryName) and run .\$exeName with the sender/client arguments."
    $start.Arguments = Read-Host 'Arguments for this terminal (omit the executable name)'
    if ([string]::IsNullOrWhiteSpace($start.Arguments)) { exit 0 }
}

$process = [Diagnostics.Process]::Start($start)
$process.WaitForExit()
exit $process.ExitCode

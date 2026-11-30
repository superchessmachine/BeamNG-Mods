# BeamNG mod downloader (Windows). Easiest: double-click download_mods.bat.
# Reads every list (*.txt starting with a number) next to this script.
# One mod per line: URL  # name | thread: <page>. Put # in front of a line (or delete it) to skip that mod.
# Re-running is safe: finished URLs are remembered in downloaded.log. Delete that file to start over.
$ErrorActionPreference = 'Continue'
if (-not (Get-Command curl.exe -ErrorAction SilentlyContinue)) {
  Write-Host 'curl.exe is missing. It ships with Windows 10 (version 1803 or newer) and Windows 11 - run Windows Update first.' -ForegroundColor Red
  Read-Host 'Press Enter to close'; exit 1
}
$here  = $PSScriptRoot
$mods  = Join-Path $env:LOCALAPPDATA 'BeamNG\BeamNG.drive\current\mods'
if (-not (Test-Path (Split-Path $mods))) {
  $mods = Join-Path $here 'mods'
  Write-Host "BeamNG user folder not found (run the game once first?). Saving to $mods - copy the zips into your BeamNG mods folder."
}
$stage = Join-Path $here '_downloading'
$notzip = Join-Path $here 'not_zip_unpack_me'
New-Item -ItemType Directory -Force $mods, $stage | Out-Null
$log  = Join-Path $here 'downloaded.log'
$seen = @{}; if (Test-Path $log) { Get-Content $log | ForEach-Object { $seen[$_] = 1 } }
$ua = 'Mozilla/5.0'
$browser = New-Object System.Collections.ArrayList

foreach ($list in Get-ChildItem $here -Filter '*.txt' | Where-Object Name -match '^\d' | Sort-Object Name) {
  Write-Host "`n######## $($list.Name)" -ForegroundColor Cyan
  foreach ($line in Get-Content $list.FullName -Encoding UTF8) {
    $url = ($line.Trim() -split '\s+')[0]
    if (-not $url.StartsWith('http') -or $seen[$url]) { continue }
    $fallback = if ($line -match 'thread: (\S+)') { $matches[1] } else { $url }
    $dl = $null
    if ($url -match 'beamng\.com/resources/') {
      # repo page -> current download link -> signed file URL (always the latest version)
      $html = (curl.exe -s -L -A $ua $url) -join "`n"
      if ($html -match 'href="(resources/[^"]+/download\?version=\d+)"') {
        $dl = curl.exe -s -o NUL -A $ua -w '%{redirect_url}' ('https://www.beamng.com/' + $matches[1])
      }
    } elseif ($url -match 'drive\.google\.com/(?:file/d/|open\?id=|uc\?(?:.*&)?id=)([\w-]+)') {
      $dl = "https://drive.usercontent.google.com/download?id=$($matches[1])&export=download&confirm=t"
    } elseif ($url -match 'mediafire\.com/file/') {
      $html = (curl.exe -s -L -A $ua $url) -join "`n"
      if ($html -match 'href="(https?://download\d*\.mediafire\.com/[^"]+)"') { $dl = $matches[1] }
    } elseif ($url -match 'beamng\.com/attachments/' -or $url -match '\.(zip|rar|7z)(\?|$)') {
      $dl = $url
    }
    if (-not $dl) { [void]$browser.Add($fallback); continue }

    Write-Host "`n== $($line.Trim())"
    Remove-Item (Join-Path $stage '*') -Force -ErrorAction SilentlyContinue
    Push-Location $stage
    curl.exe -L -J -O -A $ua --fail --retry 3 --retry-delay 5 $dl
    $ok = $LASTEXITCODE -eq 0
    Pop-Location
    $f = Get-ChildItem $stage -File | Select-Object -First 1
    if ($ok -and $f -and $f.Length -gt 500 -and $f.Extension -in '.zip', '.rar', '.7z') {
      if ($f.Extension -eq '.zip') { Move-Item $f.FullName $mods -Force }
      else { New-Item -ItemType Directory -Force $notzip | Out-Null; Move-Item $f.FullName $notzip -Force
             Write-Host "  not a .zip -> $notzip (unpack it, then zip/copy the mod into the mods folder)" -ForegroundColor Yellow }
      Add-Content $log $url
    } else {
      Write-Host "  auto-download failed, will open the page in your browser instead" -ForegroundColor Yellow
      [void]$browser.Add($fallback)
    }
  }
}

$browser = @($browser | Select-Object -Unique)
if ($browser.Count) {
  $browser | Set-Content (Join-Path $here 'open_in_browser.txt')
  Write-Host "`n$($browser.Count) mods are on Patreon/Mega/Discord/forum pages and need a click. Opening them 10 at a time."
  Write-Host "Download each one, then drop the .zip into: $mods"
  for ($i = 0; $i -lt $browser.Count; $i += 10) {
    if ((Read-Host "Press Enter to open the next batch ($i/$($browser.Count) done), or type s to stop") -eq 's') { break }
    $batch = $browser[$i..([Math]::Min($i + 9, $browser.Count - 1))]
    $batch | ForEach-Object { Start-Process $_; Add-Content $log $_ }
  }
}
Remove-Item $stage -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "`nDone. Mods folder: $mods"
Start-Process $mods
Read-Host 'Press Enter to close'

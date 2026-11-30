# BeamNG-Mods

Curated BeamNG.drive car and map mod lists (Nov 30 2026, for BeamNG 0.40) plus a one-click Windows downloader.

## How to use (Windows 10/11)
```
1. Launch BeamNG once so its user folder exists, then close it.
2. On this page click Code > Download ZIP, unzip it anywhere, and double-click  download_mods.bat
3. It downloads every mod it can straight into
      %LOCALAPPDATA%\BeamNG\BeamNG.drive\current\mods
   Then it opens the rest in your browser 10 at a time (press Enter for the next batch).
   Those are on Patreon / Gumroad / Mega / Discord / forum pages and need a click.
   Browser downloads land in your Downloads folder - drag the .zip files into the mods folder.

The script remembers what it already finished (downloaded.log), so you can close it
and run it again later; it picks up where it stopped. Delete downloaded.log to start over.

THE LISTS                                    automatic        click in browser
  1_repo_cars.txt        95 repo cars          all  (~15 GB)    -
  2_repo_maps.txt        102 repo maps         all  (~45 GB)    -
  3_real_cars_forum.txt  real cars (AE86,      ~200   (~27 GB)    62
                         R34, E30, Supra, Evo...)
  4_maps_forum.txt       Shuto Expressway,     ~100   (~44 GB)    22
                         touge, Nordschleife, Spa, Le Mans, Yakuza cities...

EVERYTHING IS ABOUT 130 GB. Make sure you have the space, or trim the lists first
(put # in front of lines, or delete a whole list file). Polish Roads is in list 2.

Don't want something? Put a # at the start of its line, or delete a whole list file.
Each line is:  URL  # name | thread: <forum page>   (the thread is the fallback if a link dies)

GOOD TO KNOW
- Repository links always grab the newest version, so they won't go stale.
- Forum direct links point at the version that was current on Nov 30 2026. If one 404s,
  the script opens the forum thread instead - grab the newest file from there.
- Anything that arrives as .rar or .7z goes into  not_zip_unpack_me  - unpack it first.
- A few forum/Patreon mods are paid or need a free account; Discord links need you to join.
- Some forum mods say "requires X" (a tire pack, a common-parts pack) - check the thread if a
  car spawns broken.
- Hundreds of mods = long load times and more RAM. Turn mods on/off in the in-game Mod Manager
  (main menu > Mods). If the game ever breaks, the BeamNG launcher's Safe Mode starts it without mods.
- Lines marked "# OLD" or "# OPTIONAL" are skipped on purpose (old files or duplicates).
  Remove the # if you want them anyway.
- Real-car forum mods are fan-made. Quality varies, and some are ports from other games.
```

## If Windows blocks it

The script is not code-signed, so Windows may be cautious the first time:

- **"Windows protected your PC" (blue box):** click **More info**, then **Run anyway**.
- **To skip that prompt entirely:** before unzipping, right-click the downloaded zip, choose **Properties**, tick **Unblock**, click **OK**, then unzip.
- **Don't run it from inside the zip.** Unzip the whole folder first; the .bat tells you if you forgot.
- PowerShell's script policy is bypassed for this one script only (no system settings are changed).
- It only uses `curl.exe`, which is built into Windows 10 (1803+) and 11, and it only writes to this folder and your BeamNG mods folder.

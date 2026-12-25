# zapret_auto

A single `.bat` file that installs [zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) 2.0.0, tests the strategies, picks the best one and registers it as an auto-start Windows service.

## Files

| File | What it does |
|---|---|
| `auto_zapret_fast.bat` | Fast test: ~1–2 seconds per strategy |
| `auto_zapret_long.bat` | Same test but ~3 seconds per strategy and longer timeouts (more accurate on a slow connection) |

Both versions do the same thing; they differ only in test speed and timeouts.

## How it works

The script shows 8 numbered steps:

1. Checks admin rights (requests UAC elevation itself if missing), `curl.exe` and `powershell.exe`.
2. Creates the `C:\zapret_auto\` folder.
3. Downloads `zapret-discord-youtube-2.0.0.zip` from the official Flowseal release and verifies its SHA256.
4. Checks for an existing zapret install — stops and removes old `zapret` / `winws*` services, `winws.exe` / `winws2.exe` processes and a stuck WinDivert service. Conflicting services (Killer, Intel Connectivity/Network, SmartByte, CheckPoint `TracSrvWrapper`/`EPWD`, `AdguardSvc.exe`) are only reported as a warning and left untouched.
5. Extracts the archive to `C:\zapret_auto\zapret-discord-youtube-2.0.0\` and deletes the zip (from `C:\zapret_auto\` and any old copy in `Downloads`).
6. Tests the strategies: each strategy is started in turn and 4 targets are probed in parallel: `www.youtube.com`, `discord.com`, `redirector.googlevideo.com`, `gateway.discord.gg`.
7. Picks the best strategy from the test results.
8. Installs the `zapret` service with auto-start (`AUTO_START`), starts it and verifies it is running.

## Security

- **Single download source.** The archive is fetched from the hardcoded URL of the official release:
  `https://github.com/Flowseal/zapret-discord-youtube/releases/download/2.0.0/zapret-discord-youtube-2.0.0.zip`
- **Mandatory integrity check (SHA256).** The script has a hardcoded hash:
  `d684dd566ff286a4c4fc5615e06455058859f01e98142e2853468a9509ac3d70`.
  After download (and before extraction) `certutil -hashfile ... SHA256` must match it. On mismatch the installation aborts and nothing is extracted.
  Verify manually: `certutil -hashfile zapret-discord-youtube-2.0.0.zip SHA256` or `Get-FileHash -Algorithm SHA256 zapret-discord-youtube-2.0.0.zip`.
- **The script runs as administrator**, because it creates a Windows service, launches `winws2.exe` (zapret uses the WinDivert driver to intercept packets) and removes old services. Run it only if you understand what that means.
- **What the script changes on your system:**
  - creates `C:\zapret_auto\` and extracts zapret there;
  - removes old `zapret` / `winws*` services and `winws.exe` / `winws2.exe` processes if found;
  - creates the `zapret` service (starts with Windows); its command line is the selected zapret strategy;
  - writes the registry value `HKLM\System\CurrentControlSet\Services\zapret` (`zapret-discord-youtube` = chosen strategy name);
  - deletes the downloaded zip.
- **What the script does NOT do:** it does not send your data or telemetry anywhere, does not install anything besides zapret, does not touch unrelated services/registry, and does not download files from other sites.
- **Network requests** made by the script and zapret itself: downloading from github.com, probe HTTP requests to youtube.com, discord.com, redirector.googlevideo.com, gateway.discord.gg, and `winws2.exe` traffic under the selected strategy.
- **Source is open.** The `.bat` embeds a PowerShell tester as base64 (`-EncodedCommand`); you can decode and read it: `[Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(...))`. The rest of the logic is plain readable batch.

## Disclaimer

- The script is provided **"as is"**, without any warranties, express or implied.
- The author of this repository is **not the author of zapret, WinDivert or zapret-discord-youtube** and is not affiliated with them. Zapret is third-party software; all rights belong to its authors, and by downloading it you accept its terms of use.
- **By running the script you accept all risks and all responsibility**, including but not limited to:
  - possible failures of network, internet, drivers, antivirus or Windows itself;
  - conflicts with other software and drivers (Killer, Intel, Adguard, etc.);
  - blocking or throttling by your ISP, websites and services;
  - any consequences for your accounts (YouTube, Discord, etc.);
  - data loss, lost profit and any direct or indirect damages;
  - compliance with the laws of your country: bypassing blocks may be illegal in some jurisdictions. The script does not encourage breaking the law and gives no legal advice — check your local law yourself.
- The author **bears no liability whatsoever** for any direct or indirect consequences of using these files. If you do not agree — do not run it.
- The script modifies system settings (service, auto-start, registry) — do that consciously and at your own risk.

## How to roll back

- The intended way: `C:\zapret_auto\zapret-discord-youtube-2.0.0\service.bat` (remove service), or manually from an admin console:
  ```
  sc stop zapret
  sc delete zapret
  ```
- Then delete `C:\zapret_auto` and, if needed, the WinDivert service if zapret installed it.

## Limitations

- The built-in test treats a target as reachable if the HEAD request returns any HTTP code 2xx–5xx; the full check set of the upstream `test zapret.ps1` is not used (it is too slow).
- Full run over 24 strategies takes about 40 seconds for `fast` and about 1.5 minutes for `long` when targets respond quickly; longer on a slow connection.
- Results depend on your ISP and the time of day; if the result is poor, re-run the script or pick a strategy manually via `service.bat`.

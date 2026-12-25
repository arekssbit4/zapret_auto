# zapret_auto

Один `.bat`-файл, который сам ставит [zapret-discord-youtube](https://github.com/Flowseal/zapret-discord-youtube) 2.0.0, тестирует стратегии, выбирает лучшую и ставит её в автозапуск как службу Windows.

---

## 🇷🇺 Русский

### Как скачать

1. Открой репозиторий https://github.com/arekssbit4/zapret_auto
2. Нажми зелёную кнопку **Code → Download ZIP**, распакуй архив.
   Либо скачай нужный файл по прямой ссылке: открой файл в репозитории → кнопка **Raw** → правый клик на странице → **Сохранить как…** и сохрани с расширением `.bat` (например `auto_zapret_fast.bat`).
3. Файлы в репозитории:
   - `auto_zapret_fast.bat` — быстрый тест, ~1–2 секунды на стратегию;
   - `auto_zapret_long.bat` — тот же тест, но ~3 секунды на стратегию и увеличенные таймауты (точнее на медленном канале).

### Как пользоваться

1. Нужна Windows 10/11, доступ в интернет, `curl.exe` и `powershell.exe` (оба уже есть в системе).
2. Запусти нужный `.bat`: двойной клик или правый клик → **Запуск от имени администратора**. Если запустить без прав админа — скрипт сам запросит UAC.
3. Скрипт покажет 8 пронумерованных шагов:
   1. Проверка прав администратора (если нет — сам вызывает UAC), наличия `curl.exe` и `powershell.exe`.
   2. Создание папки `C:\zapret_auto\`.
   3. Скачивание архива `zapret-discord-youtube-2.0.0.zip` из официального релиза Flowseal и проверка SHA256.
   4. Проверка: нет ли уже установленного zapret — останавливает и удаляет старые службы `zapret` / `winws*`, процессы `winws.exe` / `winws2.exe` и зависшую службу WinDivert. Конфликтующие службы (Killer, Intel Connectivity/Network, SmartByte, CheckPoint `TracSrvWrapper`/`EPWD`, `AdguardSvc.exe`) только показывает предупреждением — не трогает.
   5. Распаковка архива в `C:\zapret_auto\zapret-discord-youtube-2.0.0\` и удаление зипника (из `C:\zapret_auto\` и старого в `Downloads`).
   6. Тест стратегий: по очереди запускается каждая стратегия, параллельно проверяются 4 цели: `www.youtube.com`, `discord.com`, `redirector.googlevideo.com`, `gateway.discord.gg`.
   7. Выбор лучшей стратегии по результатам теста.
   8. Установка службы `zapret` с автозапуском (`AUTO_START`), запуск и контрольная проверка.
4. Дождись `[OK] Готово.` и нажми любую клавишу. После этого youtube/discord должны работать, служба `zapret` уже стоит в автозапуске.
5. Сменить стратегию или снять службу: `C:\zapret_auto\zapret-discord-youtube-2.0.0\service.bat`.
6. Если плохой результат — запусти скрипт ещё раз или попробуй другую версию (`fast` ↔ `long`).

### Безопасность

- **Источник только один.** Архив скачивается по зашитому адресу официального релиза:
  `https://github.com/Flowseal/zapret-discord-youtube/releases/download/2.0.0/zapret-discord-youtube-2.0.0.zip`
- **Проверка целостности (SHA256) обязательна.** В скрипт жёстко зашит хэш:
  `d684dd566ff286a4c4fc5615e06455058859f01e98142e2853468a9509ac3d70`.
  После скачивания (и перед распаковкой) `certutil -hashfile ... SHA256` сверяется с этим значением. Не совпало — установка прерывается, ничего не распаковывается.
  Проверить вручную: `certutil -hashfile zapret-discord-youtube-2.0.0.zip SHA256` или `Get-FileHash -Algorithm SHA256 zapret-discord-youtube-2.0.0.zip`.
- **Скрипт работает от администратора**, потому что ставит службу Windows, запускает `winws2.exe` (zapret использует драйвер WinDivert для перехвата пакетов) и удаляет старые службы. Запускай только если понимаешь, что это значит.
- **Что скрипт меняет в системе:**
  - создаёт папку `C:\zapret_auto\` и распаковывает туда zapret;
  - удаляет старые службы `zapret` / `winws*` и процессы `winws.exe` / `winws2.exe`, если находит;
  - создаёт службу `zapret` (автозапуск при старте Windows), её параметры командной строки — выбранная стратегия zapret;
  - пишет ключ реестра `HKLM\System\CurrentControlSet\Services\zapret` (`zapret-discord-youtube` = имя выбранной стратегии);
  - удаляет скачанный zip.
- **Что скрипт НЕ делает:** не отправляет твои данные и телеметрию наружу, не ставит ничего кроме zapret, не лезет в чужие службы/реестр, не скачивает файлы с других сайтов.
- **Сетевые запросы,** которые делают скрипт и сам zapret: скачивание с github.com, проверочные HTTP-запросы к youtube.com, discord.com, redirector.googlevideo.com, gateway.discord.gg и работа `winws2.exe` по выбранной стратегии.
- **Код открыт.** В `.bat` встроен тестер на PowerShell в виде base64 (`-EncodedCommand`) — его можно раскодировать и прочитать: `[Text.Encoding]::Unicode.GetString([Convert]::FromBase64String(...))`. Остальная логика — обычный читаемый bat.

### Отказ от ответственности

- Скрипт предоставляется **«как есть» (AS IS)**, без каких-либо гарантий, явных или подразумеваемых.
- Автор репозитория **не рекламирует обход блокировок, не призывает к нему и не продвигает его** — напротив, автор против обхода блокировок. Файлы опубликованы как техническая автоматизация установки стороннего ПО и не являются рекламой, пропагандой или призывом к каким-либо действиям.
- Автор этого репозитория **не является автором zapret, WinDivert и zapret-discord-youtube** и никак с ними не связан. Zapret — стороннее ПО, все права принадлежат его авторам; скачивая его, ты принимаешь его условия использования.
- **Запуская скрипт, ты принимаешь на себя все риски и всю ответственность**, включая, но не ограничиваясь:
  - возможные сбои сети, интернета, драйверов, антивируса или самой Windows;
  - конфликты с другим ПО и драйверами (Killer, Intel, Adguard и т.п.);
  - блокировку или ограничение доступа со стороны провайдера, сайтов и сервисов;
  - любые последствия для аккаунтов (YouTube, Discord и др.);
  - потерю данных, упущенную выгоду и любые прямые или косвенные убытки;
  - соблюдение законов твоей страны (подробнее ниже): в некоторых странах, в том числе в РФ, обход блокировок и связанные с ним действия могут быть ограничены законом. Скрипт не побуждает нарушать закон и не даёт юридических консультаций — проверяй законодательство сам.
- **Отсылки к законодательству РФ (справочно, не юридическая консультация):**
  - ограничение оператором связи доступа к ресурсам — ФЗ от 27.07.2006 № 149-ФЗ «Об информации, информационных технологиях и о защите информации» (ст. 15.1–15.4, Единый реестр запрещённой информации) и ФЗ от 07.07.2003 № 126-ФЗ «О связи» (ст. 64);
  - «суверенный интернет» / централизованное управление сетью — ФЗ от 01.05.2019 № 90-ФЗ;
  - реклама средств обхода блокировок и VPN запрещена — ст. 7 ФЗ «О рекламе» (поправки 2024 года), ответственность — ч. 18 ст. 14.3 КоАП РФ (введена ФЗ от 31.07.2025 № 281-ФЗ, с 01.09.2025);
  - иные последствия — по нормам КоАП РФ и УК РФ в зависимости от обстоятельств (в т.ч. гл. 13 КоАП РФ, гл. 28 УК РФ);
  - редакции законов меняются, точные формулировки и применимость к твоей ситуации проверяй в актуальных официальных источниках.
- Автор **не несёт никакой ответственности** за любые прямые или косвенные последствия использования этих файлов. Не согласен — не запускай.
- Скрипт меняет системные настройки (служба, автозапуск, реестр) — делай это осознанно и на свой страх и риск.

### Как откатить

- Штатно: `C:\zapret_auto\zapret-discord-youtube-2.0.0\service.bat` (снять службу) или вручную из админской консоли:
  ```
  sc stop zapret
  sc delete zapret
  ```
- Затем удалить папку `C:\zapret_auto` и, при необходимости, службу WinDivert, если её ставил zapret.

### Ограничения

- Тест встроенный: считает цель доступной, если на HEAD-запрос пришёл любой HTTP-код 2xx–5xx; полный набор проверок штатного `test zapret.ps1` не используется (он слишком медленный).
- Время полного прогона на 24 стратегиях: примерно 40 секунд для `fast` и около 1,5 минут для `long`, если цели отвечают быстро; на медленном канале дольше.
- Результаты зависят от провайдера и момента времени; при плохом результате можно перезапустить скрипт или выбрать стратегию вручную через `service.bat`.

---

## 🇬🇧 English

### How to download

1. Open the repository https://github.com/arekssbit4/zapret_auto
2. Click the green **Code → Download ZIP** button and unpack the archive.
   Or download the needed file directly: open the file in the repository → **Raw** button → right-click on the page → **Save as…** and save with the `.bat` extension (e.g. `auto_zapret_fast.bat`).
3. Files in the repository:
   - `auto_zapret_fast.bat` — fast test, ~1–2 seconds per strategy;
   - `auto_zapret_long.bat` — same test but ~3 seconds per strategy and longer timeouts (more accurate on a slow connection).

### How to use

1. Requires Windows 10/11, internet access, `curl.exe` and `powershell.exe` (both are already in the system).
2. Run the needed `.bat`: double-click or right-click → **Run as administrator**. If you start it without admin rights, the script requests UAC elevation itself.
3. The script shows 8 numbered steps:
   1. Checks admin rights (requests UAC elevation itself if missing), `curl.exe` and `powershell.exe`.
   2. Creates the `C:\zapret_auto\` folder.
   3. Downloads `zapret-discord-youtube-2.0.0.zip` from the official Flowseal release and verifies its SHA256.
   4. Checks for an existing zapret install — stops and removes old `zapret` / `winws*` services, `winws.exe` / `winws2.exe` processes and a stuck WinDivert service. Conflicting services (Killer, Intel Connectivity/Network, SmartByte, CheckPoint `TracSrvWrapper`/`EPWD`, `AdguardSvc.exe`) are only reported as a warning and left untouched.
   5. Extracts the archive to `C:\zapret_auto\zapret-discord-youtube-2.0.0\` and deletes the zip (from `C:\zapret_auto\` and any old copy in `Downloads`).
   6. Tests the strategies: each strategy is started in turn and 4 targets are probed in parallel: `www.youtube.com`, `discord.com`, `redirector.googlevideo.com`, `gateway.discord.gg`.
   7. Picks the best strategy from the test results.
   8. Installs the `zapret` service with auto-start (`AUTO_START`), starts it and verifies it is running.
4. Wait for `[OK] Готово.` and press any key. After that youtube/discord should work and the `zapret` service starts with Windows.
5. To change the strategy or remove the service: `C:\zapret_auto\zapret-discord-youtube-2.0.0\service.bat`.
6. If the result is poor — run the script again or try the other version (`fast` ↔ `long`).

### Security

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

### Disclaimer

- The script is provided **"as is"**, without any warranties, express or implied.
- The repository author **does not advertise, promote or encourage bypassing blocks** — on the contrary, the author is against bypassing blocks. The files are published as technical automation for installing third-party software and are not advertising, propaganda or a call to any action.
- The author of this repository is **not the author of zapret, WinDivert or zapret-discord-youtube** and is not affiliated with them. Zapret is third-party software; all rights belong to its authors, and by downloading it you accept its terms of use.
- **By running the script you accept all risks and all responsibility**, including but not limited to:
  - possible failures of network, internet, drivers, antivirus or Windows itself;
  - conflicts with other software and drivers (Killer, Intel, Adguard, etc.);
  - blocking or throttling by your ISP, websites and services;
  - any consequences for your accounts (YouTube, Discord, etc.);
  - data loss, lost profit and any direct or indirect damages;
  - compliance with the laws of your country (see below): in some countries, including Russia, bypassing blocks and related actions may be restricted by law. The script does not encourage breaking the law and gives no legal advice — check your local law yourself.
- **References to Russian legislation (for information only, not legal advice):**
  - ISP-level blocking of resources — Federal Law No. 149-FZ of 27.07.2006 "On Information, Information Technologies and Information Protection" (Art. 15.1–15.4, Unified Register of Prohibited Information) and Federal Law No. 126-FZ of 07.07.2003 "On Communications" (Art. 64);
  - "sovereign internet" / centralised network control — Federal Law No. 90-FZ of 01.05.2019;
  - advertising of VPNs and block-bypass tools is prohibited — Art. 7 of the Federal Law "On Advertising" (2024 amendments), liability under Part 18 of Art. 14.3 of the Administrative Offences Code (introduced by Federal Law No. 281-FZ of 31.07.2025, effective 01.09.2025);
  - other consequences — under the Administrative Offences Code and the Criminal Code of the Russian Federation depending on circumstances (incl. Chapter 13 of the Administrative Offences Code, Chapter 28 of the Criminal Code);
  - laws change; verify exact wording and applicability to your situation in current official sources.
- The author **bears no liability whatsoever** for any direct or indirect consequences of using these files. If you do not agree — do not run it.
- The script modifies system settings (service, auto-start, registry) — do that consciously and at your own risk.

### How to roll back

- The intended way: `C:\zapret_auto\zapret-discord-youtube-2.0.0\service.bat` (remove service), or manually from an admin console:
  ```
  sc stop zapret
  sc delete zapret
  ```
- Then delete `C:\zapret_auto` and, if needed, the WinDivert service if zapret installed it.

### Limitations

- The built-in test treats a target as reachable if the HEAD request returns any HTTP code 2xx–5xx; the full check set of the upstream `test zapret.ps1` is not used (it is too slow).
- Full run over 24 strategies takes about 40 seconds for `fast` and about 1.5 minutes for `long` when targets respond quickly; longer on a slow connection.
- Results depend on your ISP and the time of day; if the result is poor, re-run the script or pick a strategy manually via `service.bat`.

# Changelog

## [v1.7.8-480i-0.2] – fork manfredi90

### Fixed

- **PC / VGA sources (RGB with separate H/V sync) in the downscale preset**: the
  lines jumped left and right a moment after the preset was loaded. The RGBHV
  scaling setup ended the input capture window (IF_HB_ST2) at 0x08, past the
  end of the IF line; it now ends at the line end (IF_HSYNC_RST - 1).

## [v1.7.8-480i-0.1] – 480i / 576i downscale (fork manfredi90)

### Added

- **Interlaced downscale output**: the downscale preset can output 480i / 576i
  besides 240p / 288p. The frame is no longer decimated vertically, the
  playback fetches the lines of the current output field (PB_DB_FIELD_EN) and
  the VDS runs its interlaced timing (VDS_DFIELD_EN, free-running field
  index, half-line H / V counters). New preference #24
  (`downscaleInterlaced`), OLED menu items *Down-Scale 240p / 480i*, WebUI
  buttons *240p / 480i*, user command `K` (480i) next to `L` (240p).
- Serial test commands `&` (timing variant) and `%` (V total parity).

### Changed

- Horizontal position bounds (blanking, sync, shift and scale commands,
  autobesthtotal) use the line length in position units (`vdsLineHTotal()`),
  which is twice VDS_HSYNC_RST in interlaced output.
- Online updates check this fork's releases.

## [v1.7.8] – Scanline strength range widened to 0x7C, sync debug dump

### Added

- **Sync processor registers in the serial debug dump**: the PLLAD
  register dump now also prints `SP_H_PULSE_IGNOR`, `SP_DLT_REG`,
  `SP_PRE_COAST`, `SP_POST_COAST`, `STATUS_SYNC_PROC_HSACT` and
  `STATUS_SYNC_PROC_HLOW_LEN` (the measured sync pulse width, read
  three times because a single read can land in the vertical interval
  and mix a broad pulse in). Aids future sync-issue triage.

### Changed

- **Scanline strength range widened from 0x60 to 0x7C**: the 7-bit
  mixing offset register has no lines at 0x7f (where `disableScanlines()`
  parks it) and the lines are barely visible from about 0x7C onward, so
  0x7C is the practical weakest-visible ceiling. The old 0x60 cutoff
  left the range 0x60..0x7C unused. `SCANLINES_MAX_STRENGTH_VALUE` is
  now 0x7C; the boot clamp, slot restore fallback, preset trailer
  parser and writer, `/gbs/set/scanlinestrength` and the websocket
  value command all use the widened range consistently.

- **Scanline strength presets re-tuned** (all three shifted weaker,
  because the range above the old ceiling is now usable):
  Leicht 0x50 → 0x70, Mittel 0x30 → 0x48, Stark 0x10 → 0x20.
  Mittel (0x48) is now the factory default.

- **Factory default scanline strength 0x30 → 0x48** (`SCANLINES_DEFAULT_STRENGTH`).
  Only fresh installs and factory resets get the new default; existing
  users keep their stored value (the boot path reads it from
  preferencesv2.txt and only clamps to the new maximum, it does not
  re-default).

- **`SCANLINES_DEFAULT_STRENGTH` constant introduced** (0x48):
  centralizes the fallback that was previously the hardcoded literal
  0x30 in three places (`PreferencesManager` default,
  `UserCommandHandler` slot restore fallback ×2).

- **WebUI: `SCANLINES_WEAKEST` renamed to `SCANLINES_START`** (= MAX,
  the weakest step). The old name described the value the scanlines
  come on with from "Off"; the new name plus comment makes the
  symmetry explicit: "Off" sits right next to 0x7C in both directions
  (7C → Off → 7C → 78 …).

- **WebSocket status ping**: unchanged wire format. Byte 8 carries the
  low 6 bits of the strength, byte 6 bit 2 carries the 0x40 bit — the
  encoding already supported 7-bit values, the high bit is now just
  actually exercised for the range 0x40..0x7C.

- **Backward compatibility**: preferences, preset trailers and the
  websocket protocol all remain compatible with v1.7.5–v1.7.7. Old
  stored values ≤ 0x60 stay valid; values 0x61..0x7C that were
  previously clamped to 0x60 are now kept as-is.

- `FIRMWARE_VERSION` bumped to `v1.7.8`.

## [v1.7.7] – Frame-Time-Lock clock drift on 240p/480i switch

### Fixed

- **Clock drift when switching between 240p and 480i while
  Frame-Time-Lock is active**: the preset switch path reset the
  lock and re-ran the coarse clock match unconditionally, which
  stepped the external clock generator by up to ±25 kHz per switch
  and let the output rate drift further from the source rate with
  every switch. Both `FrameSync::reset()` and
  `externalClockGenSyncInOutRate()` are now skipped while the lock
  is ready (`uopt->enableFrameTimeLock && rto->extClockGenDetected
  && FrameSync::frequencyReady()`); anything else keeps the old
  behaviour. Tested on Wii in Bob mode.
  (Ported from brisma/gbsc-pro, issue #78.)

### Changed

- `FIRMWARE_VERSION` bumped to `v1.7.7`.

## [v1.7.6] – filesystem/dir backup completeness, dead code removal, comment translation

### Fixed

- **`/filesystem/dir` silently truncated the file list**: the v1.7.5
  implementation built the JSON array in a fixed 512-byte stack buffer
  and cut the list after roughly 25 names without any warning. Every
  saved preset adds one file per video mode, so a backup taken with
  many presets was missing files. The endpoint now streams the JSON
  array name by name in chunks via `beginChunkedResponse`, with the
  directory state held in a `shared_ptr<DirState>` owned by the
  response: constant memory regardless of the number of files, and
  the directory is closed even when the client disconnects before the
  last chunk was requested. File names are now JSON-escaped (`"` and
  `\`), so odd file names cannot break the response.

- **`getOutputFrameRate()` dead average branch**: the first
  two-sample averaging branch (`0.5f * (f1 + f2)`) was unreachable
  because the surrounding `else` block is only entered when `f1`/`f2`
  are not both valid and close. The branch is removed; `f1 + f3` is
  now the first real averaging option. The behavior is unchanged, the
  code states what it actually does.

- **OTA redirect resolver dead variable `String base`**: computed but
  never used in `otaResolveRedirects` and `otaFetchChunk` (the origin
  is derived from the slash index). Removed in both places.

### Changed

- **C++ source comments translated from German to English**:
  `gbs-control.ino`, `CommandQueue.h`, `ValueCommandQueue.h`,
  `options.h`, `GBSController.cpp`, `OLEDMenuImplementation.cpp`,
  `OSDManager.h`, `framesync.h`, `SerialMirror.cpp/.h`,
  `WebServer.cpp`, `WebSocketHandler.cpp/.h`, `WiFiManager.cpp`.
   No logic changes.

- **`ValueCommandQueue` documentation corrected**:
  the previous comment described the queue as "single-producer by
  design" with "the worst case is one lost value command". On the
  ESP32 the HTTP handlers run in the `async_tcp` task and the
  websocket handler in the `loop()` task, so two pushes at the very
  same moment can in fact mix an entry (cmd from one push, value from
  the other). The new comment states this as a known limitation that
  is untested without ESP32 hardware. On the ESP8266 (the target
  platform) both producers run cooperatively in one thread and the
  limitation does not apply.

- `FIRMWARE_VERSION` bumped to `v1.7.6`.

## [v1.7.5] – Sharpness & scanline steppers, heap stability root-cause fixes

### Added

- **Sharpness slider (0..32) replacing the peaking level button**: the
  old "Peaking-Stufe" button cycled through four levels
  (off/normal/strong/max). It is replaced by a real slider with `+`/`-`
  buttons in single steps plus three presets (Weich = 0, Normal = 22,
  Stark = 32). `uopt->picSharpness` (0..32) is the single source of
  truth; `wantPeaking` and `peakingLevel` are derived from it via
  `syncPeakingFromSharpness()` so the three never disagree. New
  `src/video/Sharpness.h` provides `setPictureSharpness`,
  `applyPictureSharpness`, `cyclePeakingLevel`, `togglePeaking`,
  `adoptWantPeaking`, `syncPeakingFromSharpness`,
  `sharpnessFromPeakingLevel`, and `SHARPNESS_MAX_STEP = 32`.

- **Scanline strength slider (0x00..0x60) replacing the "Intensität"
  button**: the old button stepped the strength in 0x10 increments up
  to 0x50 (which doubled as "off"). The new slider uses fine 0x04
  steps (quasi-stepless) with three presets (Leicht = 0x50, Mittel =
  0x30, Stark = 0x10). On/off is now independent of the value: `−` at
  0x60 switches the scanlines off (empty bar), `+` from "Off" switches
  them on at 0x60. 0x00 is an ordinary strength (the strongest), never
  "Off". New constants `SCANLINES_MAX_STRENGTH_VALUE = 0x60` and
  `SCANLINES_OFF_VALUE = 0x7f` (the wire marker for "off" on the value
  command). New shared function `applyScanlineState(bool on, uint8_t
  strength, bool persist)` is used by the WebUI value command, the OSD
  encoder, the preset restore, the slot restore and the serial toggle
  '7' so registers, on/off state and range clamping are identical
  everywhere.

- **Preset files carry their scanline settings**: `savePresetToLittleFS()`
  writes a trailer `S,<on>,<strength>` behind the register dump;
  `loadPresetFromLittleFS()` parses it via `parsePresetScanlineTrailer()`
  (new `src/storage/PresetTrailer.h`) and applies it when the load is a
  user action (not an automatic reload). Presets saved by older
  firmware have no trailer and fall back to the slot metadata.

- **Value command queue**: new `src/commands/ValueCommandQueue.h`
  provides an SPSC queue (with fences) for value commands, separate
  from the character command queue. Two new user commands: `'Y'` sets
  sharpness 0..32 (decimal), `'y'` sets scanline strength 0x00..0x60 or
  0x7f = off (hex). The values are handed to `handleType2Command` via
  `pendingSharpnessValue` / `pendingScanlineStrength`.

- **HTTP endpoints for the steppers**: `/gbs/set/sharpness?N`
  (decimal 0..32) and `/gbs/set/scanlinestrength?XX` (hex 00..60 or 7f).
  Both parse strictly with `strtol` + range check, queue into
  `userValueQueue`, answer 200/503.

- **WebSocket value commands**: `"Y=<0..32>"` (decimal) / `"y=<hex>"`
  over the open socket, parsed with the same base and range validation
  as the HTTP endpoints. Small frame, no free-heap gate — works when
  the HTTP guards would stand down.

- **WebSocket status ping extended from 7 to 9 bytes**: byte 7 =
  sharpness 0..32 (`'@' + value`), byte 8 = scanline strength low 6
  bits (`'@' + (strength & 0x3F)`), byte 6 bit 2 = strength bit 0x40
  (the strength 0x00..0x60 does not fit losslessly into one ASCII
  byte). The stored strength is sent whether scanlines are on or off,
  so the WebUI shows what a `+`/`−` press starts from. Older firmware
  sends fewer bytes; the WebUI steppers then keep their default.

- **Deferred preferences save**: `requestDeferredUserPrefsSave()` arms
  a 5-second timer; `pumpDeferredUserPrefsSave()` in `loop()` writes
  once after the last change; `flushDeferredUserPrefsSave()` writes
  immediately (used before a restart). `saveUserPrefs()` clears any
  pending deferred save. The `+`/`−` steppers can fire several times
  per second and every `saveUserPrefs()` was a LittleFS write — the
  deferred write turns a burst of clicks into exactly one write with
  the final values.

- **`data-i18n-attr` attribute translation**: `data-i18n-attr="title:key"`
  sets the named attribute to the translated key, used for the `+`/`−`
  button tooltips (`step_weaker` / `step_stronger`).

### Fixed

- **OLED preset selection skipped the scanline restore**:
  `presetSelectionMenuHandler` called `applyPresets()` directly instead
  of going through the "load custom preset" command. A preset that
  differed from the current one only in its scanlines looked like
  "nothing happened". The handler now calls `handleType2Command('3')`,
  which runs `applyPresets()` plus the scanline restore plus the
  preferences save — exactly what the WebUI does.

- **OLED menu item leak**: `OLEDMenuItem::clearSubItems()` freed only
  the direct children, marking them unused but leaving their own
  subtrees marked as used forever. The language entry of the System
  menu (which has children of its own) lost two items every time the
  menu was opened, until `allocItem()` ran out of the 64 items and the
  OLED menu was disabled. `clearSubItems()` now frees the whole subtree
  recursively.

- **OLED slot list held the whole 2.3 KB slot array in RAM**:
  `presetsCreationMenuHandler` read the entire `slots.bin` into a
  static `SlotMetaArray`. It now reads the file record by record into
  a small static table (16 × 25 bytes for the names plus 16 tags);
  slots beyond the first 16 valid ones are only counted.

- **Low-heap endpoint behavior (root cause of the v1.7.4 503
  workarounds)**: the slot scratch buffer was `new`/`delete` per
  request, churning 2.3 KB of heap every slot operation. After a few
  `/slot/save` round trips the small-block heap fragmented enough to
  starve the websocket log and push the free heap below the 10k guards
  of the other handlers. A static buffer in BSS (`slotsScratch`) fixes
  the fragmentation; the handlers are dispatched one at a time from
  the network stack, so no locking is needed.

- **Heap gates that blocked recovery**: `/sc` and `/uc` had a 10k heap
  gate, but the recovery commands the user reaches for when the heap
  is low all run through these endpoints. Queueing one character costs
  only stack, so the gates are removed entirely. `/bin/slots.bin` had
  the same gate and hid the slot names behind a "false" answer right
  when the WebUI reloaded them after a save — removed (static buffer,
  no heap allocation). `/slot/set` and `/slot/save` keep a floor of
  `HEAP_FLOOR_FS_WRITE = 4000` so an OOM inside the LittleFS write
  cannot reset the device.

- **`/filesystem/download` returned 5-byte placeholder files on low
  heap**: the backup button downloads every LittleFS file through
  here. The old path used `request->send(LittleFS, ...)` (an
  `AsyncFileResponse` with its own ~3 KB allocation) behind a 10k heap
  gate — when the heap was low, the handler answered the literal
  string "false" instead of the file, and the backup contained 5-byte
  placeholders. Rewritten to serve in 256-byte stack chunks via
  `beginChunkedResponse`; no large allocation, no heap gate.

- **`/filesystem/dir` fragmented the heap on low heap**: the JSON was
  built by `String` concatenation behind a 10k gate. Rewritten with a
  fixed 512-byte buffer; works on low heap, no `String` reallocations.

- **`saveUserPrefs()` called mid-way through slot field copy** (from
  v1.7.4): the slot restore path now goes through `readCurrentSlotMeta()`
  (one 32-byte record by seek instead of the whole array), restores
  scanlines through the shared `applyScanlineState()`, folds
  `wantPeaking` into `picSharpness` via `adoptWantPeaking()`, and saves
  after all fields are set.

### Changed

- **`preferencesv2.txt` field #23: `picSharpness`** (raw byte 0..32,
  not `'0' + value`, because 32 > 9). The boot path derives it from
  the older `wantPeaking` / `peakingLevel` pair when #23 is missing or
  invalid. `peakingLevel` and `wantPeaking` are kept in the struct for
  backward compatibility but are now derived from `picSharpness`.

- **Scanline strength range widened from 0x50 to 0x60**: the boot
  clamp changed from `> 0x50 → 0x30` to `> 0x60 → 0x60`. Old
  preferences with strength 0x50 (the former "off" value) migrate to
  0x60 (the weakest visible strength); since `wantScanlines` was 0 in
  that case, the scanlines stay off.

- **Slot scratch buffer moved from heap to BSS**: `SlotsScratch` now
  points to the static `slotsScratch` instead of `new`/`delete`-ing
  a `SlotMetaArray` per request.

- **`gbsicon_bits[]` declared `static const ... PROGMEM`** (was
  `static unsigned char[]`) — moves the icon to flash, frees RAM.

- **Removed UI elements**: the "Intensität" button (serial command
  `'K'`, scanline strength step) and the "Peaking-Stufe" button
  (serial command `'8'`) are gone, replaced by the steppers. The
  letter `'K'` stays reserved so a future user command cannot collide
  with the serial `'K'` (HD bypass switch). The i18n keys
  `btn_intensity`, `btn_peaking_level`, `peak_off`, `peak_normal`,
  `peak_strong`, `peak_max` are removed.

- **OSD scanline menu rewritten** to match the WebUI stepper model:
  fine 0x04 steps, `+` = stronger (value down), `−` = weaker (value
  up), `−` at 0x60 switches off, `+` from off switches on at 0x60.
  All changes go through `applyScanlineState(..., persist = false)` so
  one LittleFS write covers a burst of encoder steps.

- **`applyBestHTotal` and `doPostPresetLoadSteps` re-apply sharpness
  from `picSharpness`** (via `applyPictureSharpness()`) instead of
  from `wantPeaking`/`peakingLevel` directly.

- **`webui_html.h` regenerated** from the updated `webui.html`
  (stepper markup, new i18n keys, removed peaking-level button).

- `FIRMWARE_VERSION` bumped to `v1.7.5`.

## [v1.7.4] – WebUI & server hardening

### Fixed

- **SSID markup injection in WiFi scan results**: SSIDs from foreign
  access points in radio range were inserted into the scan result
  table via `innerHTML` without escaping — both the `gbs-ssid`
  attribute and the visible `<td>` cell. A crafted SSID could inject
  markup. A new `escapeHtml()` helper now escapes `&`, `<`, `>`, `"`,
  `'` before insertion, and the connected-SSID display uses
  `textContent` instead of `innerHTML`. Applied to webui.html,
  webui/src/index.js and webui/src/index.ts.

- **`presetSlot` WebUI parameter not validated**: the slot value
  received from the WebUI was written straight to `uopt->presetSlot`
  without checking it against the slot whitelist. An empty value or a
  `%00` would land as `slotValue[0] == 0`, which `String::indexOf()`
  matches as the terminator and would slip past a naive check. The
  handler now validates `slotParamValue.length() > 0`,
  `slotValue[0] != '\0'`, and `slotIndexMap.indexOf(slotValue[0]) >= 0`
  — the same whitelist the boot path uses — before accepting the slot.

- **`saveUserPrefs()` called mid-way through slot field copy**: in
  `handleType2Command()` the prefs were saved right after the scanline
  strength was copied, before `wantVdsLineFilter`, `wantStepResponse`
  and `wantPeaking` were set. A save at that point persisted a mix of
  old and new values. `saveUserPrefs()` now runs after all five slot
  fields are in place.

- **Low-heap endpoints left the client waiting for its timeout**:
  three WebUI endpoints (scan, save prefs, slots download) had no
  `else` branch when the scratch allocation failed, so the request
  was never answered and the browser waited until its own timeout.
  They now respond `503` (scan, save prefs) or
  `200 application/json "false"` (slots.bin download) so the client
  can react immediately.

### Changed

- `wifiStaSSID.innerHTML = …` replaced with `wifiStaSSID.textContent = …`
  (the connected SSID is text, not markup).
- `webui_html.h` regenerated from the updated `webui.html`
  (gzipped blob 184489 → 184701 bytes).
- `FIRMWARE_VERSION` bumped to `v1.7.4`.

## [v1.7.3] – 960p windowbox for progressive inputs + pinned library versions

### Added

- **960p windowbox calibration for 576p progressive PAL input
  (videoMode 4)**: the EDTV input values set by `doPostPresetLoadSteps()`
  for the 1080p preset (IF_HB_ST2 = 1216, IF_HB_SP2 = 200,
  IF_HBIN_SP = 64) belong to PLLAD_MD = 2553. At the windowbox
  PLLAD_MD = 2249 the IF line is only (2249 + 1) / 2 = 1125 units
  long, so IF_HB_ST2 = 1216 lies behind the end of the line and the
  picture breaks up. The values are now scaled by 2249 / 2553 to keep
  the stock window at the same place within the line: IF_HB_ST2 = 1071,
  IF_HB_SP2 = 176, IF_HBIN_SP = 56. Vertical: the 15 kHz values
  (VSCALE 479, IF_VB 60/62) cropped the 576p picture; VSCALE 515 and
  IF_VB 42/44 show the complete picture. An interference bar right of
  the picture is hidden by VDS_DIS_HB_ST = 1196 instead of 1258.
  Field-measured (2026-11).
- **960p windowbox calibration for 480p progressive NTSC input
  (videoMode 3)**: with PLLAD_MD = 2491 and IF_HBIN_SP = 146, the
  right ~1.2 cm of a 480p picture was missing. IF_HB_ST2 = 1190 and
  IF_HB_SP2 = 152 show the complete picture. Field-measured
  (2026-11).

### Fixed

- **`applyBestHTotal()` overwrote the 960p windowbox VDS_HB_ST**: the
  function rewrites VDS_HB_ST as 0.971 × VDS_DIS_HB_ST whenever
  VDS_HB_ST is larger than VDS_DIS_HB_ST. For preset 0x07 with 576p
  input this is deliberate — VDS_HB_ST = 1258 hides an interference
  bar that VDS_DIS_HB_ST = 1196 alone cannot suppress, and a lower
  VDS_HB_ST caused fine noise spikes and a rolling interference line.
  A `keepWindowboxHbSt` guard now skips the rewrite for preset 0x07,
  so the windowbox calibration survives `applyBestHTotal()`.

### Changed

- **Library versions pinned to exact releases** in platformio.ini for
  reproducible builds: ESPAsyncTCP 2.0.0, ESPAsyncWebServer 3.12.1,
  AsyncTCP 3.5.0, SSD1306 OLED driver 4.6.2. Previously used caret
  ranges (`^x.y.z`) which silently picked up newer minor releases.
  ESPAsyncWebServer bumped from 3.10.3 to 3.12.1, AsyncTCP from
  3.4.10 to 3.5.0.
- `FIRMWARE_VERSION` bumped to `v1.7.3`.

## [v1.7.2] – Robust OTA updates (boot updater on ESP8266)

> **Important:** the v1.7.1 release has a broken OTA implementation
> on ESP8266 (OOM during download). Updating from v1.7.1 to v1.7.2
> requires flashing via PC (PlatformIO). After v1.7.2 is installed,
> future updates work via WebUI or OLED again.

### Added

- **Boot-time update mode (ESP8266)**: an OTA request from the WebUI
  or OLED menu arms a record in RTC user memory and restarts the
  device. The download and flash then run early in `setup()` —
  before the web server, OLED menu tree and presets claim their
  memory — with the full unfragmented boot heap. Progress is shown
  on the OLED (percentage + bar) and on serial. The boot record is
  consumed on first read, so a crash during the download can never
  cause a reboot loop.
- **Chunked download with HTTP Range requests**: the firmware image
  is fetched from release-assets.githubusercontent.com in 32 KB
  chunks instead of a single streaming connection, so progress
  survives connections the CDN closes mid-transfer.
- **Cross-reboot resume**: the download position is tracked in a
  flash watermark sector. If the device loses power or reboots
  mid-download, the boot updater validates the watermark and
  resumes where it stopped, with the SHA256 computation continued
  over the already-flashed bytes.
- **TLS heap probe**: before every connect, the updater models the
  exact BearSSL/lwIP allocations of `connect()` and aborts cleanly
  instead of OOM-crashing when they do not fit. MFLN negotiation
  shrinks the record buffers where the CDN supports it.
- **WebUI boot-update state (state 7)**: bilingual message, poll
  window extended to 20 minutes, detection of a page reload during
  the boot update.
- **OLED menu integration**: the online update entry arms the boot
  update and shows a "Rebooting" notice before the restart.

### Fixed

- **Update download OOM on the ESP8266**: with all web services
  torn down, only ~15.7 KB remained free — not enough for the
  BearSSL stack plus the 4 KB updater flash buffer, so the first
  chunk aborted with an OOM exception. The download now runs in
  the boot updater where the heap suffices; the ESP32 keeps the
  direct runtime download (its heap is large enough).
- **False "Update erfolgreich! / Update successful!" in the WebUI**:
  the UI reported success at the moment the device merely *accepted*
  the update request, before a single byte had arrived. The new
  `WEB_OTA_BOOT_UPDATE_PENDING` state reports honestly what is
  happening; success is only shown after the new firmware is
  actually installed.
- **Soft WDT during in-place update checks**: after tearing the
  services down, the async TCP stack still served queued websocket
  frames and TCP close handshakes from the SYS context, churning
  lwIP pbufs on the heap the check's TLS handshake needed. A 2.5 s
  drain delay plus the heap gate that moves the check to boot fix
  this.
- **Two unnecessary heap duplications removed**: the signed CDN
  path (~800 bytes per connect) and the pre-resolved CDN URL
  (~900 bytes for the whole download) are no longer held twice on
  the heap.

### Changed

- **Progress-aware retry budget**: download attempts that made
  progress since the last boot get 24 retries, attempts without
  progress 10; every boot starts with a fresh budget.
- **OTA serial log tidied**: high-frequency download diagnostics
  (per-chunk offsets, TLS state, heap telemetry, buffer escalation)
  compile in only when `OTA_LOG_VERBOSE=1` in
  `src/menu/OTAUpdate.cpp`. The default log shows boot and release
  info, one line per 10 % progress, error paths and the SHA256
  verdict.
- **Streaming release-JSON parser**: size, SHA256 digest and
  download URL are scanned sequentially from the GitHub API stream,
  so the full JSON is never buffered (no OOM on the ESP8266).
- **README rewritten**: bilingual UI, OTA firmware updates and
  tested hardware documented.
- `FIRMWARE_VERSION` bumped to `v1.7.2`.

## [v1.7.1] – WebUI OTA feedback fixes

### Fixed

- **"Available" tile stayed empty after an "Up to date" check**: when
  the firmware was already current, the GitHub release version was
  looked up but discarded — `webOtaStatus.latestVersion` was only
  populated in the `UPDATE_AVAILABLE` branch of `webOtaProcess()`,
  not in the `UP_TO_DATE` branch. The "Available:" tile in the WebUI
  therefore kept showing "-" and the check looked like nothing had
  happened. The version is now copied in both branches.
- **OTA status messages were invisible**: the result line was
  rendered in the same muted gray as the surrounding UI, so
  success / error / hint feedback got lost. Added color-coded
  message classes in `otaRenderMessage()`:
  - success (`ota_up_to_date`, `ota_update_available`,
    `ota_reboot`, `ota_back`) — primary blue, bold
  - error (`ota_err_*`, `ota_unreachable`, `ota_no_answer`) —
    warning red, bold
  - hint (`ota_busy`, `ota_confirm`) — secondary yellow
- **OTA display tile looked clickable**: the read-only "Available:" /
  "Installed:" tiles (`.gbs-ota__tile`) inherited the button hover
  glow from `.gbs-button:hover`, which made them look interactive
  even though `cursor: default` was already set. Added an explicit
  dashed muted border and a `:hover` override that suppresses the
  glow, so the tiles read as display-only.

### Changed

- `FirmwareVersion.h` bumped to `1.7.1`.

## [v1.7.0] – WebUI Online Update + Bilingual UI + OLED

### Added
- WebUI online firmware update: a new "Online-Update" section on the
  system page lets the user check GitHub (KRLP1/gbs-control-mixed) for
  newer firmware and install it directly from the browser, with SHA256
  checksum verification. The device drops websocket clients and (on
  ESP8266) stops the HTTP server during the download to free heap for
  the SSL handshake, then restarts automatically after flashing. The
  WebUI polls /ota/status every 2.5 s during the operation, shows a
  progress bar (determinate on ESP32 where the async server keeps
  answering, indeterminate on ESP8266 where the server is stopped),
  and auto-reloads the page once the device has rebooted. A two-step
  confirmation (press "Jetzt aktualisieren" twice within 5 s) prevents
  accidental updates, mirroring the ENTER-to-confirm pattern from the
  OLED update screen.

- New WebOta module (`src/web/WebOta.cpp`, `src/web/WebOta.h`): a
  latch-based async-to-loop dispatcher, same pattern as the OLED
  update flow. `webOtaRequest()` (called from AsyncWebServer handlers)
  only latches the requested action (CHECK or UPDATE) and returns
  immediately; `webOtaProcess()` (called from `loop()`) executes it
  end to end with the web services suspended. State/progress are
  `volatile uint8_t` (atomic reads from the async web task);
  `latestVersion`/`message` are fixed-size buffers written before the
  state is updated, so a reader that observes a new state also sees
  the completed strings.

- New API endpoints: `/ota/status` (GET, returns JSON with state,
  progress, current version, latest version, message), `/ota/check`
  (GET, latches a check request), `/ota/update` (GET, latches an
  update request). `/ota/status` is served without the free-heap gate,
  like `/status/get`, because the WebUI polls it while heap is tight
  during an update.

- `OLEDMenuManager::isFrozen()` returns true while a handler owns the
  display via `freeze()` (e.g. the OLED update screen). WebOta uses
  this to refuse web-triggered updates while the OLED update flow is
  active, preventing two updaters from running at once.

### Changed
- The WebUI + OLED is now bilingual (German + English).

## [v1.6.0] – MD Plausibility Watchdog (Stuck-MD Auto-Recovery)

### Added
- MD plausibility watchdog for video modes 1..4 in `runSyncWatcher()`
  (`SyncWatcher.cpp`). After an SD/EDTV format switch the mode detect
  unit (MD) can get stuck: HSync stays active, so the HSACT-based sync
  loss detection never fires, while MD names either the old mode or no
  mode at all and the sync processor measures garbage (e.g. vt:97
  instead of 310, h:214 instead of 431). The format-change branch
  needs a differently named mode and the recovery machinery needs a
  sync loss, so nothing intervened. Over a second or two the
  measurement chain decayed completely (VTOTAL→0, HTOTAL<100), and
  only power cycling restored the picture. Observed on hardware with
  Wii, PlayStation 1, Sega Saturn, and SNES.

  The watchdog reads `STATUS_SYNC_PROC_VTOTAL` and checks the line
  count against non-overlapping bands for the four SD/EDTV mode
  families (NTSC 480i/240p: 220–288, PAL 576i/288p: 292–352, 480p:
  495–552, 576p: 595–655; below 200 is garbage). Only acts on a
  reading that is provably wrong for the loaded mode.

  Escalation in two stages:
  - Stage 1 (twice): `resetSyncProcessor` + `resetModeDetect` with
    settle delays, detection-friendly SP parameters, and a double
    pulse of the MD VS flip (`nudgeMD`). Only runs when MD is
    actively naming the loaded mode (measurement chain confused
    around a correctly loaded source).
  - Stage 2: full re-detection (`setResetParameters` +
    `prepareSyncProcessor` + `resetSyncProcessor` + `resetModeDetect`
    + `inputAndSyncDetect()`), i.e. the same teardown the RGB/HV
    branch uses. This is what power cycling does.

  Fast path: when MD names no mode (or, one attempt per episode,
  keeps misconfirming the loaded preset) and a stable reading keeps
  landing in one other mode family's band, after 8 stable passes the
  watchdog applies that family's preset directly (mirroring the
  format-change branch) instead of striking and re-detecting from
  scratch. At most one fast switch per 3 seconds; a wrong guess falls
  through to the normal escalation.

  Blackout: from 8 stable implausible (or dead) passes on, the DAC is
  blanked so the strike count, reset rounds, and re-detection all run
  behind clean black instead of unsynced garbage. Re-enabled by the
  existing output-on paths (end of `doPostPresetLoadSteps()` behind
  every preset application, the "stable again" branch) plus a new
  plausible-reading re-enable that returns the picture as soon as a
  stage-1 repair measures the loaded mode again. A `mdBlackoutOwned`
  flag keeps the source-gone handling and the watchdog from fighting
  over the DAC: only the handler that blanked the output may switch
  it back on.

  Give-up: after three stage-2 teardowns without improvement, the
  watchdog stays quiet for 10 minutes instead of fighting a source it
  cannot fix.

  Safeguards (stability of working sources is the priority):
  - Only while HS is stably active and no genuine sync loss is pending
  - Only when MD confirms the loaded mode or names no mode (a
    differently named mode belongs to the format-change branch)
  - Line count must be stable over 4 reads (±3); a jumping reading is
    skipped (neither counts nor clears)
  - 25 stable implausible passes before every strike action
    (`runSyncWatcher()` runs at most every 20 ms, so ≥0.5 s)
  - Any plausible reading clears the whole episode
  - A change of the loaded mode (new source, preset selection)
    restarts the watchdog from scratch
  - In normal operation the check is one register read per pass; the
    confirmation reads (with their delays) only happen for a reading
    that already looks wrong

- CRTC timing hold dead-vertical escape hatch (`SyncWatcher.cpp`).
  The existing CRTC hold (Block 1, for sources like Amstrad CPC PAL
  whose long lines overflow the chip's 12-bit HTOTAL register) had a
  blind spot: a stuck-MD episode looks exactly like a CRTC anomaly
  (mode 0, HS active, HTOTAL decaying below 100). Two escape hatches
  were added so the hold can no longer swallow a dying measurement
  chain:
  1. The hold only stays latched while a vertical is being measured.
     A held anomaly whose vertical goes dead (`VTOTAL=0` persisting
     for 25 passes ≈ 0.5 s) is dropped, and the source handed to the
     MD watchdog below. A genuine CRTC anomaly keeps its vertical, so
     it keeps holding.
  2. An MD watchdog episode that has already acted (stage-1 resets
     done) means the measurement chain is known-bad; such a state is
     never held. A new `mdEpisodeHot` flag tracks this.

### Fixed
- OLED firmware-update menu: the "Aktuell!" (up-to-date) result state
  previously drew both "Aktuell!" centered and the firmware version
  string at y=36, which overlapped because both landed at roughly the
  same height on the small OLED. The second draw (including its font
  and alignment setup) is now removed; the version is already shown
  in the menu itself. (`OLEDMenuImplementation.cpp`)

### Changed
- The "stable again" branch in `runSyncWatcher()` no longer re-
  enables the DAC output while an MD watchdog episode is active (it
  checks `mdImplausibleCounter < MD_BLACKOUT_PASSES && mdDeadCounter
  < MD_BLACKOUT_PASSES && mdStuckResetRounds == 0` first). This
  prevents a counter reset (from a sync blip or format-change
  counting) from flashing garbage back on behind the watchdog's back
  during the misconfirm case where MD keeps naming the loaded mode.

## [v1.5.2] – Scanline Clamp + 32-Char SSID + Dead Code Removal

### Fixed
- `scanlineStrength` clamp at boot (`gbs-control.ino`): upper bound
  corrected from `0x60` to `0x50`. `0x50` is the highest value
  representing "scanlines off"; values above are invalid and are now
  reset to the default `0x30`.
- `scanlineStrength` clamp on slot restore
  (`UserCommandHandler.cpp`): the same guard is now applied when
  loading a preset slot. `slots.bin` is a raw struct dump, so a
  corrupt or foreign file (e.g. from a different firmware version)
  could set an invalid value that would otherwise reach the scanline
  rendering code.
- 32-character SSID support: `strncpy` no longer truncates 32-
  character SSIDs to 31 characters. The ESP8266 SDK's
  `station_config.ssid[32]` does not require a null terminator — a
  32-character SSID uses all 32 bytes. The struct is zeroed with
  `memset` before the copy, so shorter SSIDs stay null-terminated.
  Fixed in both the serial/wifi setup path (`UserCommandHandler.cpp`)
  and the web form path (`WebServer.cpp`).

### Changed
- Removed dead `preset` member and unreachable per-preset zoom switch
  in `OSDManager.h`. The `preset` field was never set anywhere in the
  codebase, so the switch in `resetPosition()` always fell through to
  the default case. Replaced with fixed constants (`OSD_ZOOM_5X` /
  `OSD_ZOOM_4X`, the values the default branch already produced). No
  behavioral change.
- Removed unreachable `else if (!uopt->wantScanlines &&
  rto->scanlinesEnabled)` branches in `SyncWatcher.cpp` (two
  locations). These branches were inside `if (uopt->wantScanlines)`
  blocks, so the `!uopt->wantScanlines` condition could never be
  true. Switching scanlines off is already handled at the points
  where `wantScanlines` is cleared (serial command '7', OSD scanline
  handler). No behavioral change.

## [v1.5.1] – OSD Centering, Scanlines/Line Filter Icons, Icon Name on OLED

### Added
- OSD: the scanlines icon (3rd) and the line filter icon (4th) are
  registered again (`initOSD()`); they were parked since upstream
  ("confusing, disabled for now"). Field-tested: both work.
- OLED: while the OSD is open, the display now shows the name of the
  selected OSD icon (Helligkeit, Kontrast, Scanlines, Zeilenfilter,
  Position Y, Position X, Skalierung Y, Skalierung X) instead of the
  "OSD (n s)" countdown. The 8 s inactivity timeout is unchanged, the
  OSD just disappears without a visible countdown.
- OSD: the value bar (shown after selecting an icon) is now centered on
  its own. It is wider than the icon menu but used the same start
  position, so it sat far to the right (~1 cm at 1920x1080, ~4 cm
  before the width fix).

### Fixed
- OSD menu position (`OSDManager::resetPosition()`): the OSD zoom
  constants (`OSD_ZOOM_1X`..`OSD_ZOOM_8X`) are register values, where
  value `n` means a zoom of `(n+1)x`. The position calculation used the
  raw value as the factor, so the menu was centered with too small a
  width and sat too far right and too far down. It now uses `(zoom + 1)`.
- Scanlines OSD handler (`osdScanlines()`), now that it is active again:
  the mixing registers (`MADPT_Y_MI_OFFSET`, `MADPT_UV_MI_OFFSET`) are
  written only while scanlines are enabled, like serial command `K`.
  Before, the handler also wrote `MADPT_Y_MI_OFFSET` while scanlines
  were off, overwriting the 0x7f that `disableScanlines()` parks there.
  Selecting "off" now calls `disableScanlines()` directly (like serial
  command `7`); the SyncWatcher only switches scanlines off in bob mode.
- `VDS_GLB_NOISE` register definition in `tv5725.h`: bit offset 7 -> 0
  (`S3_51[7:0] + S3_52[2:0]`) according to the register definition
  document. The register is not used in the firmware, so no functional
  effect.

### Changed
- OSD centering uses measured element widths at 1x zoom: icon menu 136
  (programming guide: 131), value bar 162 (guide: 13 + 2 + 128 plus a
  gap). `centeredHoriStart()` clamps the start value to 0..255 instead
  of letting it wrap when an element is wider than the window.
- 960p windowbox PAL: the OSD is centered on 752 instead of the center
  of `VDS_DIS_HB` (327..1258 -> 792). In the windowbox `VDS_DIS_HB` is a
  one-sided crop mask, so its center is not the picture center; the OSD
  sat ~2 cm too far right. 752 is roughly the center of the stock 1080p
  window (252..1258). NTSC windowbox and all other modes are unchanged
  (field-checked: centered).

### Notes
- The OSD position was measured on the reference display (Loewe, 1920x1080
  and 960p windowbox PAL/NTSC). The start register moves in steps of 8
  pixels, so a residual offset of up to ~0.5 cm is normal. If it does
  not fit your display, `MENU_WIDTH` and `BAR_WIDTH` (`OSDManager.h`) and
  `centerOverride` (`applyWindowbox960()`) are the values to tune.
- The vertical OSD position sits ~25 lines closer to the bottom edge than
  the formula predicts; the cause was not determined. The OSD always
  overlays the picture and may cover HUD elements at the bottom.

## [v1.5.0] – 960p Windowbox Calibration Refinements

### Added
- `IF_HBIN_SP` is now explicitly written in both branches of
  `applyWindowbox960()` (PAL: 208, NTSC: 146). Previously the register
  kept its default value, so the left edge of the visible canvas was
  undefined. `IF_HBIN_SP` is the left edge of the visible canvas;
  everything left of it is cropped away. The PAL value 208 was
  field-measured together with the new `PLLAD_MD=2249` (2026-10):
  208 shows the complete test pattern (47.0 x 35.0 cm, centered, equal
  side bars). The NTSC value 146 was field-measured the same way: 202
  is complete but ~1.5 cm too far left; 138 is the lowest value that
  still shows everything with `VDS_DIS_HB_ST` at its maximum; 146 is
  centered (46.4 x 32.6 cm test pattern, equal bars). Re-measure
  `IF_HBIN_SP` after any `PLLAD_MD` change.

### Changed
- PAL `PLLAD_MD` in `applyWindowbox960()`: 2373 → 2249. Picture width
  is proportional to `PLLAD_MD` (2373: 49.5 cm, 2249: 47.0 cm on the
  reference display). 2249 is the lowest working value — 2248 and
  below break up, cause not determined. Note: `IF_HSYNC_RST =
  PLLAD_MD / 2` is 1124 for both 2248 and 2249 due to integer
  division, equal to `IF_HB_ST2`, i.e. no buffer left, which is
  consistent with the breakup observed at 2248.
- NTSC `VDS_DIS_HB_ST` in `applyWindowbox960()`: 1294 → 1326. With
  1294 the last tile column on the right was masked off; 1328 is the
  field-measured maximum (1329 and up shows interference pixels on
  the right edge); 1326 keeps a small safety margin while showing the
  full picture.
- Comments in `applyWindowbox960()` translated from German to English
  to match the rest of the codebase.

### Notes
- All PAL and NTSC measurements were taken on the same reference
  display (originally 46.4 x 34.8 cm active area for the stock
  preset). Users with different displays may need to re-tune
  `IF_HBIN_SP` and `PLLAD_MD` for PAL, and `IF_HBIN_SP` and
  `VDS_DIS_HB_ST` for NTSC.
- The new defaults are intentionally on the safe side (slightly
  smaller picture, full content visible, centered) rather than
  maximum size with cropping.

## [v1.4.11] – Upstream Backports (Framesync Timeout, ETag/304, WebSocket Commands)

### Added
- Framesync first-edge timeout (backport from upstream 55cd933,
  adapted): the measurement loop in `framesync.h` aborts after 120 ms
  if no first edge has arrived at the debug pin (`startTime == 0`)
  instead of spinning through the full 3,000,000 iterations (~210 ms
  at 160 MHz, ~420 ms at 80 MHz) and blocking `loop()`/WiFi while
  doing so. The check is performed only every 1024 iterations
  (`(i & 0x3ff) == 0`) so the measurement path stays as fast as
  before. Only the "no edge at all" case is affected; a measurement
  that has started runs to completion unchanged (timestamps come from
  the ISRs, not from the poll loop — measurement accuracy is
  unaffected). `MeasurePeriod::start()` explicitly resets `startTime`
  to 0 on every call, so the timeout check is armed again on every
  entry. After a timeout break the function returns `(0, 0)` and
  falls into the existing fail guard `if ((*start >= *stop) || *stop
  == 0 || *start == 0) return false;` → `runVsync → false → ino:1773`
  decrements `syncLockFailIgnore` (with wraparound guard) → orderly
  retry. No new failure path is introduced, only the "no signal" path
  becomes ~90 ms faster. The 120 ms value is tighter than upstream's
  200 ms because 200 ms would be almost ineffective against the
  ~210 ms legacy spin on the 160 MHz build; a too-tight timeout is
  harmless, a failed attempt is retried automatically on the next
  `loop()` pass.
- HTTP ETag/304 revalidation for the embedded WebUI (backport from
  upstream 55cd933, adapted): the `/` handler now sends an `ETag`
  and `Cache-Control: no-cache`, so the browser caches the ~170 kB
  page but revalidates with `If-None-Match` on every reload. On a
  match the ESP replies with an empty `304 Not Modified` instead of
  re-sending the full page (~200 bytes on air instead of ~170 kB).
  The 304 path sits intentionally in front of the
  `ESP.getFreeHeap() > 10000` gate, since a 304 costs only a few
  hundred bytes, far less than a full page response. The tag is
  built from `webui_html_len` plus the build timestamp of this
  translation unit (`__DATE__`/`__TIME__`); since `webui_html.h` is
  included only in this file, any WebUI change forces a recompile
  here and thus produces a new ETag. After a firmware update (OTA or
  USB) the browser therefore always fetches the new page, never a
  stale cached one. Spaces in the tag are replaced with `_` (RFC
  9110 forbids them inside an ETag value). Computed once at boot
  (global-ctor time, same pattern as `emptyWiFiPassword`); request
  handlers are dispatched one at a time, so no locking is needed.
- WebSocket command dispatch: the WebUI can send single-char commands
  (`'s'<cmd>` = serialCommand, `'u'<cmd>` = userCommand) over the
  already-open WebSocket instead of opening a new TCP connection +
  HTTP request per button press. Saves lwIP slots and heap on the
  ESP8266. `sendWsCommand()` in the WebUI falls back to the existing
  HTTP `/sc?`/`/uc?` endpoints when the socket is not
  `readyState === 1`, so the WebUI keeps working right after a reboot
  or while the socket is reconnecting. Server-side, the
  `WStype_TEXT` branch in `WebSocketHandler.cpp` accepts a 2-byte
  payload `'s'`/`'u'` + `<cmd>` and pushes into the same SPSC queues
  with `std::atomic_thread_fence(memory_order_release)` that the
  HTTP handlers already use; queue full → `deferLog` warning
  (async-safe). On ESP8266, WebSocket events and HTTP handlers run
  in the same non-preemptive async context → strictly SPSC. On
  ESP32, WS events arrive via `webSocket.loop()` in the `loopTask`
  and HTTP handlers in the `async_tcp` task — technically two
  producers on the same queue, but worst case is one dropped command
  (no overflow, no corruption; `head`/`tail` are atomic 8-bit stores
  and the fences order the payload). The WebUI sends exactly one path
  per click, never both, so this case does not occur in practice.
- WebUI terminal text trimming: the terminal textarea is trimmed to
  the last 20,000 characters once it exceeds 30,000. Large textareas
  make every append slow on mobile browsers (repaint becomes
  O(n²)); the trim keeps the display responsive. It is conservative:
  only the oldest data is discarded, `queuedText` itself is never
  touched.

### Changed
- `webui_html_len`: 173574 → 173883 (+309 bytes for the new JS code).
- The gzip blob in `webui_html.h` now has `MTIME=0` (deterministic
  build); the ETag uses `__DATE__`/`__TIME__` from `WebServer.cpp`
  separately and remains build-time-dependent, as intended.
- Verified twice against commit `d02d026`.

## [v1.4.10] – AP Fallback Auto-Retry

### Added
- AP fallback auto-retry: if the stored network cannot be reached and
  the device falls back to AP mode, it now retries the stored network
  in the background every 60 s while no client is connected to the
  access point (15 s connect window per attempt) and returns to
  station mode on its own as soon as the network is back. Previously
  the device stayed in AP mode until it was power-cycled. New
  `handleApRetry()`/`startStaRetry()` state machine in PersWiFiManager,
  driven by `handleWiFiRetry()` from the top level of `loop()`, so WiFi
  mode switches never run from video routines or async web server
  handlers. On a successful retry the captive-portal DNS server is
  stopped and the regular `onConnect` handler runs (mDNS), same as
  after a normal boot. First-time setup is unaffected: booting without
  stored credentials still opens AP mode directly, without a retry
  loop.
- ESP8266 flash wear protection: the retry works from a RAM copy of
  the stored credentials (kept in `attemptConnection()` before
  `WiFi.disconnect(false)` clears the station config; read from the
  flash config at boot) and runs with `WiFi.persistent(false)`, so the
  retry loop never rewrites flash. On ESP32, NVS credentials survive
  `WiFi.disconnect(false)` and are reused via `WiFi.begin()` without
  arguments, so no RAM copy is needed.

### Fixed
- OLED "Reset WiFi" (`MT_RESET_WIFI`) now also clears the fallback
  retry state (`forgetStaCredentials()`), so the firmware no longer
  retries credentials that were just erased on purpose.

## [v1.4.9] – Frame-Sync Re-Arm Fix + Documentation Corrections

### Fixed
- Frame Time Lock: the success branch of the frame-sync block in loop()
  now re-arms `syncLockFailIgnore` to 16 on every successful
  `FrameSync::run*()`, including from state 0 (`!= 16` instead of
  `> 0`). Since v1.4.6 the failure-path decrement is guarded (no more
  0 -> 255 wrap), so the old `> 0` condition could never re-arm a
  counter that had reached 0 and the 16-failure glitch tolerance stayed
  gone until the next preset load or successful `runAutoBestHTotal()`.
  Behavior for counter values 1..16 and the failure path (decrement,
  single reset at 0) are unchanged.

### Changed
- No behavior change. Corrected the v1.4.8 notes on the `VDS_HB_ST` and
  `IF_HSYNC_RST` guards: the old expressions `(read() - 5) > 0` and
  `(read() - 4) > ...` could not underflow. Both registers are 12/11 bit,
  `read()` returns `uint16_t`, and integer promotion evaluates the
  subtraction as signed `int`, so a value below the constant gave a
  negative result and a false comparison. The v1.4.8 rewrites are
  behavior-identical; they only make the lower bound explicit.
- PersWiFiManager: rewrote the comment on `WiFi.disconnect(false)`. The
  argument only controls whether station mode is switched off; the call
  always clears the configured SSID/password. On ESP8266 whether that
  reaches flash depends on `WiFi.persistent()` (true only on the
  new-credentials path, where `WiFi.begin()` overwrites it right away;
  false on the empty-SSID path, so saved credentials survive).

## [v1.4.8] – Wrap-Guard Hardening + Dead-Code Removal

### Fixed
- Guard rewrite in VideoScaling.cpp: `(GBS::VDS_HB_ST::read() - 5) > 0`
  was changed to compare the operand before the subtraction:
  `read() > 5`. Note: the old form could not underflow. VDS_HB_ST is a
  12-bit register, read() returns uint16_t, and integer promotion makes
  the subtraction a signed int operation, so for read() < 5 the result
  was negative and the comparison false — the register write never
  happened. The rewrite is behavior-identical; it makes the guard
  explicit instead of relying on integer promotion rules.
- Same guard rewrite in gbs-control.ino command '6': the added
  `IF_HSYNC_RST::read() > 4` short-circuit before
  `(IF_HSYNC_RST::read() - 4) > ...` is likewise behavior-neutral
  (uint16_t read() promotes to signed int, so read() < 4 already made
  the old comparison false); it documents the guard explicitly.
- Per-target register width validation for serial command 'Y': the
  previous flat `value < 4096` check did not cover 11-bit targets (vt,
  vs*, vb*, if*, vsstc, vsspc) or the 5-bit sog register. Now uses
  per-target valueMax (2047 for 11-bit, 31 for sog, 4095 for 12-bit).
  The 'vt' target additionally uses valueMax = 2045 because
  set_vtotal() derives VDS_VSYN_SIZE1/2 = VDS_VSYNC_RST + 2 (both
  11-bit), so 2045 + 2 = 2047 is the exact safe maximum.

### Changed
- Scanlines.cpp: `MADPT_Y_MI_OFFSET::write(0xff)` changed to `0x7f`.
  The register is 7-bit, so the mask made 0xff into 0x7f anyway — the
  new literal matches the register width and is clearer.
- Serial commands Z/T (brightness), N/M (contrast), Q/H (Pb/U gain),
  P/S (Pr/V gain): added `< 255` / `> 0` bounds checks with "limit"
  feedback instead of silently wrapping at the 8-bit boundary.
- Serial command 'n' (pll_divider increment): added `>= 4095` check
  with "limit" feedback to prevent 12-bit overflow.
- Serial commands 'x'/'X' (IF_HBIN_SP ±1): added `< 4095` / `> 0`
  bounds checks with "limit" feedback.
- SyncWatcher.cpp: `VDS_VSCALE::write(read() - 57)` now guarded with
  `>= 57` check to prevent 10-bit underflow on pathological low values.
- osd.h menuMoveCursor(): changed from `(uint8_t)(menuIndex + delta) %
  OSD_ICON_COUNT` to int16_t arithmetic with negative-wrap handling.
  The old code would jump to icon 3 instead of the last icon when
  delta was negative at index 0 (255 % 8 = 3). Parked code, not
  user-reachable, but correct now if reactivated.

### Removed
- VideoShifting.cpp: shiftHorizontalLeftIF() and shiftHorizontalRightIF()
  removed (~130 lines). These were the only real 12→11-bit truncation
  sites in the codebase (PLLAD_MD written undiminished to IF_HSYNC_RST
  for progressive sources), but the functions were never called — the
  only call sites were commented out in gbs-control.ino. Marked as
  "unused but may become useful" since upstream ramapcsx2 approximately 2017.
- VideoShifting.h: corresponding declarations removed.
- gbs-control.ino: commented-out call sites for the removed functions
  cleaned up.

## [v1.4.7] – OSD Cleanup: Dead Code Removal, Default Initializers

### Changed
- OSDManager members now have default initializers (cursor = 0,
  state = OSDState::OFF, preset = 0) instead of relying on BSS
  zero-initialization of the single global instance. Protects against
  garbage reads if the class is ever instantiated on the stack or heap.
- Comment on the parked OSD handlers (osdScanlines, osdLineFilter)
  updated to document why they are kept but not registered.

### Removed
- osdAutoGain() OSD menu handler: dead code, never registered to any
  icon in any version. The WebUI Auto-Gain button uses a completely
  separate code path (command 'T') and is unaffected.
- Unused OSDManager members curVal, curMax, displayInColumn.

No functional changes.

## [v1.4.6] – Hardening: Async Safety, Crash Fixes, WiFi Retention

### Fixed
- OTA update could crash with division by zero when Content-Length was
  less than 100 bytes. Added a guard check before the modulo operation.
- OLED preset menu loaded the wrong preset slot for indices >= 26 (slots
  beyond 'Z' in the slot map). The old code used 'A' + item->tag which
  only works for the first 26 slots; now uses slotIndexMap[item->tag]
  with a bounds-check fallback to manager->unfreeze().
- ESP32 lost WiFi credentials when the router was offline for ~45
  seconds. PersWiFiManager::startApMode() called WiFi.disconnect(true,
  true) which erases NVS credentials. Changed to WiFi.disconnect(false)
  to preserve stored credentials.
- ESP8266 WebSocket heartbeat was ineffective in ASYNC mode. The
  library's enableHeartbeat() is compiled away in ASYNC builds, so two
  dead clients could block the WebUI indefinitely. Replaced with an
  app-level heartbeat that pings every 2s and disconnects zombies after
  6s without pong.
- /gbs/restore-filters performed I2C and LittleFS operations directly in
  the async web handler, racing with the main loop. Now queues a 'V'
  command and processes it in handleType2Command() in the loop() context.
- SerialMirror WebSocket broadcasts from async handlers could corrupt
  frames by racing with the loop()-context broadcast. Added an SPSC ring
  buffer (deferLog/processDeferred) with std::atomic_thread_fence memory
  barriers.
- /slot/save used positional URL parameters which are unreliable on ESP32
  (parameter ordering, cache-buster shifting). Changed to named
  parameters (index=, name=). Added empty-name validation and moved all
  parameter validation before any LittleFS access.
- WebUI did not URL-encode preset names in /slot/save requests. Names
  with special characters (&, =, spaces) could break URL parsing. Added
  encodeURIComponent() in the savePreset fetch call.
- Si5351 serial command "w f" without a number stored freqExtClockGen=0,
  causing a division by zero in externalClockGenSyncInOutRate() and a
  CPU exception. Added input validation (1-250 MHz range) and a
  library-level freq==0 guard in Si5351mcu::setFreq.
- syncLockFailIgnore (uint8_t) underflow: the postfix decrement
  syncLockFailIgnore-- wrapped 0 to 255, delaying the next
  FrameSync::reset by ~255 failures (~7 minutes). Added a guard
  consistent with the VideoTiming.cpp pattern.
- CommandQueue had no memory barrier, making it unsafe for ESP32
  dual-core access. Added std::atomic_thread_fence release/acquire
  fences with head/tail snapshots to prevent TOCTOU.
- OTA resolveRedirect could spin without yielding on stalled connections,
  risking a watchdog reset. Added delay(1) to feed the WDT and pump the
  WiFi/TCP stack.
- Web server started early in setup() before all state was initialized,
  so handlers could access uninitialized uopt/rto. Moved startWebserver()
  to the end of setup(), gated by rto->webServerEnabled.
- userCommand direct assignment from async handlers (/wifi/connect,
  /hostname/set) raced with loop()'s read. Changed to
  userCommandQueue.push() with deferLog warning on queue full.

### Removed
- /filesystem/format GET endpoint removed (destructive operation without
  authentication, CSRF-vulnerable).

## [v1.4.5] – OLED Preset Name Filter Widening

### Fixed
- Presets with names starting with non-alphanumeric characters (e.g.
  "(Test)", "-Mario", "_backup") were hidden from the OLED preset menu
  in v1.4.4 even though they existed in the WebUI. The isValidSlotName
  check now accepts any visible ASCII character (0x21-0x7E) as the first
  character, matching the WebUI's allowed character set documented in
  slot.h. Space and control characters at the start of a name are still
  rejected as before.

## [v1.4.4] – OLED Menu Crash Fix, Custom Preset Peaking, Validation Hardening

### Fixed
- OLED preset menu crash when more than 16 presets were saved. The device
  rebooted when opening the preset menu. Root causes: SlotMetaArray (2.3 KB)
  was allocated on the ESP8266 stack, and the menu registered more items
  than OLED_MENU_MAX_SUBITEMS_NUM allows. Now uses a static BSS buffer,
  counts valid slots before registration, and filters corrupted name fields.
- Peaking settings overwritten when loading a custom preset. The firmware
  now syncs wantPeaking and peakingLevel from the saved register values
  instead of overriding them with defaults.
- Serial peaking toggle (command 'f') did not write the gain registers
  when enabling peaking, so the change was not visible. Now writes
  VDS_PK_LB_GAIN, VDS_PK_LH_GAIN, and VDS_STEP_GAIN. Defaults peakingLevel
  to 1 if it was 0.
- Duplicate sourceGoneProbeCount assignment in SyncWatcher removed.
- WebServer input validation hardened: parameter count checks, nullptr
  guards, integer range validation before uint8_t cast, push() return
  value checks.
- SlotManager now falls back to the 240p preset when a preset file is
  truncated instead of returning a stale static buffer.

## [v1.4.3] – Peaking Visual Bar, Sync Fixes, WiFi Revert

### Added
- WebUI: visual fill bar on Peaking-Stufe button showing current
  level (0=empty, 1=33%, 2=66%, 3=100%), implemented via
  gbs-peaking-level HTML attribute and CSS ::after pseudo-element

### Changed
- WiFi output power reverted from 20.5 dBm back to 18.0 dBm.
  v1.3.0 raised the power to overcome GBS-C EMI, but the increase
  didn't measurably improve stability. Returns to kwakx's original
  value of 18.0 dBm.

### Fixed
- Peaking-Stufe button label was showing the saved level (e.g.
  "Normal") even when peaking was bypassed via the 'f' command
  (Kantenanhebung). Status-ping now sends 0 when wantPeaking is
  false, so the WebUI correctly shows "Aus" with empty fill bar
  when the chip is bypassed.
- peakingLevel was not explicitly set in loadDefaultUserOptions(),
  leaving it potentially uninitialized. Now set to 1 (Normal) to
  match wantPeaking = 1 and the old-prefs-file upgrade fallback.
- scanlineStrength bounds-check bug: the validation for
  scanlineStrength > 0x60 accidentally wrote the reset value to
  enableCalibrationADC instead of scanlineStrength (copy-paste
  error). With a corrupt preferences file, scanlineStrength
  stayed at the bad value while enableCalibrationADC was
  unintentionally set to 0x30.

## [v1.4.2] - Peaking Level Sync via Status-Ping

### Added
- WebSocket status-ping now includes peakingLevel (byte 6, bits 0-1)
  as a new field alongside the existing option bytes
- WebUI onmessage handler parses byte 6 and calls
  GBSControl.setPeakingLevel() to update the Peaking-Stufe button
  label directly from firmware-side state
- GBSControl.setPeakingLevel() exposed as internal setter function
  by the Peaking IIFE in initGBSButtons()

### Changed
- WebSocketHandler.cpp: MESSAGE_LEN increased from 6 to 7 to
  accommodate the new peakingLevel byte
- Peaking-Stufe button label now auto-syncs from status-ping
  within ~3s of page load (no manual click needed to refresh)

## [v1.4.1] – Hotfix: Transition Masking Fix, Peaking Button, Code Review Fixes

### Fixed
- Transition Masking: unfreezeVideo() added before early-return in
  Custom-Bypass preset paths (NTSC + PAL) — video no longer stays
  frozen when loading a custom bypass preset
- Peaking button: querySelector now uses [gbs-message-type="user"]
  to find the correct button (was finding a slot button instead)

### Changed
- Peaking level button now auto-enables/disables wantPeaking:
  level > 0 → wantPeaking = 1, level 0 → wantPeaking = 0
- WebUI: Peaking-Stufe button shows current level as text label
- WebUI: Help text added for Peaking-Stufe button
- tw.h: empty if-block replaced with explanatory comment

## [v1.4.0] – Peaking Levels, Transition Masking, PalForce60 Fix

### Added
- Peaking/Sharpness Level 0-3 (user command '8', WebUI button "Peaking-Stufe")
  - 0=off, 1=normal, 2=strong, 3=max
  - Persisted in preferencesv2.txt as field #21
  - Re-applied per preset load via doPostPresetLoadSteps()
  - WebUI button with "tune" icon on Filter page
- FIRMWARE_VERSION logged at boot (Serial output: "firmware: vX.Y.Z")
- Transition Masking: capture frozen during applyPresets() to prevent
  visual garbage during preset switches (upstream #332)
  - freezeVideo() at start of applyPresets()
  - unfreezeVideo() in doPostPresetLoadSteps(), bypassModeSwitch_RGBHV(),
    and HD-bypass early-return path

### Fixed
- PalForce60 no longer re-synced away by Si5351 external clock generator
  (upstream #237). Added !rto->presetIsPalForce60 to extClockGenDetected
  condition in gbs-control.ino loop()

## [v1.3.0] – P0 Stability Fixes from rpf16rj nx-improvements

### Added
- New file `src/commands/CommandQueue.h`: SPSC ring buffer replacing shared
  String buffers that were mutated by AsyncWebServer callbacks (caused frozen
  UI, fork Kwakx#4)
- Bounded `serialCommandQueue` and `userCommandQueue` (64-slot each) for
  safe async->loop() command dispatch

### Changed
- WiFi output power raised from 18.0 dBm to 20.5 dBm (max) to better
  overcome GBS-C EMI on problematic PAL presets
- `webSocket.loop()` now runs on ESP8266 (was ESP32-only) — fixes WebSocket
  disconnects on ESP8266
- I2C `rawRead` in tw.h: zero-fills output buffer on failure and checks
  `endTransmission()` return value, preventing stale data being written
  to GBS8200 registers
- OTA progress calculation: divide-by-zero guard when contentLength == 0
- Cleanup: removed unused `serialCommandBuffer` and `userCommandBuffer`
  String declarations from Globals.h/.cpp

### Fixed
- Frozen WebUI caused by String buffer mutation across AsyncWebServer
  callbacks (PAL and NTSC affected; some PAL presets more than others)
- WebSocket disconnects on ESP8266 (webSocket.loop() not called)
- Corrupt WS status frame when presetSlot byte is 0xFF (EOF on short
  preferencesv2.txt) — slot now defaults to 'A' if invalid
- I2C error → stale register data being written to GBS8200
- OTA progress divide-by-zero on empty content

## [v1.2.1] – PAL 1024x768 Auto-Gain Default

### Added
- **PAL 1024x768 preset**: Auto-Gain is now enabled by default on first load.
  - Fixes ADC overdrive spikes on sharp black/white transitions
    (e.g. yellow-on-black text in sd2snes menu).
  - Hook sets `uopt->enableAutoGain = 1` and persists to LittleFS.
- New runtime flag `rto->autoGainHookEnabled` to distinguish hook-enabled
  Auto-Gain from user-enabled.

### Changed
- When switching away from PAL 1024x768 to any other preset, Auto-Gain is
  automatically disabled **only** if it was hook-enabled (marker = true).
  User-enabled Auto-Gain stays on across preset switches.
- Serial command `T` (auto gain toggle) now clears the hook marker,
  so user override is respected and survives subsequent preset loads.

### Fixed
- ADC overdrive spikes on B/W transitions in PAL 1024x768 mode.

## v1.2.0 – 1024x768 Output Resolution

### Added
- **1024x768 output resolution for NTSC and PAL**
  - New preset IDs 0x08 (NTSC) / 0x18 (PAL)
  - Available via OLED menu, web interface and serial command `G`
  - PalForce60 exclusion added for this preset — like Windowbox, it's a native
    dual-timing design and must not go through the NTSC-conversion path
  - NTSC: direct port; vertical centering (IF_VB_ST/SP) recalibrated on real
    hardware (SNES RGB, 60 Hz) — the inherited values left the picture
    offset. Also excluded this preset from the generic SNES-NTSC auto
    vertical-offset (`VPERIOD_IF == 523` → `IF_VB +4`) in `GBSController.cpp`,
    since that correction would otherwise double up on this preset's own
    calibrated values
  - PAL: active window (HB/DIS_HB) recalibrated on real hardware (SNES RGB,
    50 Hz)
    
## v1.1.2 – WiFi Reconnect Cleanup

### Fixed
- Removed redundant third WiFi reconnect timer (10s) from main loop;
  it could interfere with the ESP8266 SDK auto-reconnect and
  PersWiFiManager's own reconnect logic. The two existing mechanisms
  are sufficient.

## v1.1.1 – WebUI Windowbox Button Fix

### Fixed
- Web UI: the "1080p 4:3" button now persists the preset selection
  (survives resync and restart) and shows as active; previously it only
  switched once without saving. New user command 'W'; serial 'B' remains
  a non-persistent test command.

## v1.1.0 – 960p Windowbox Release

### Added
- **960p Windowbox ("1080p 4:3") preset for PAL and NTSC** – 240p/288p sources
  are integer-scaled (4x) to 960 lines in a 1080p frame
  - Automatic PAL/NTSC detection on format change and at startup
  - Available via OLED menu, web interface and serial command `B`
  - Custom preset slots can store the full windowbox state (Preset-ID 0x07)
  - PAL: 4:3 geometry via PLLAD_MD 2373 – **only change PLLAD_MD together
    with the PLLAD_VCORST reset sequence (1/20ms/0/100ms), otherwise the
    output turns green**
  - IF_VB fixed at 60/62, independent of the Full Height option
  - Tested with SNES 240p/288p (RGB); 480i/576i untested
  - Window geometry calibrated on a 32" display

### Fixed
- Web UI: deleting custom presets did not work in v1.0.1; deletion now works

## v1.0.1

- Completed the German translation of the web UI: 9 remaining English help texts
  (output resolution, ADC gain, full-height, low-resolution scaling, PAL 50->60 Hz,
  external clock generator, FrameTime-Lock method)
- No functional changes

## v1.0.0

First release of gbs-control-mixed.

- Base: [Kwakx/gbs-control-nx](https://github.com/Kwakx/gbs-control-nx) **v1.4.0** (94f8979)
- Fixes ported from [JuergenLeber/gbs-control](https://github.com/JuergenLeber/gbs-control) @ 7bfb9b3
  (common ancestor of both lines: ramapcsx2/gbs-control e4e317ab)
- German OLED menu and German web interface

All of Leber's fixes were ported as far as reasonably possible — the only exceptions are
listed under "Not ported" at the end.

### Video / sync stability

- csync RGB sources: SP_H_PULSE_IGNOR handling, true sync-loss detection via HSACT instead
  of IF mode bits, higher deinterlacer stability threshold for csync SD sources (50f3f43)
- CRTC timing change detection (e.g. Amstrad CPC): recovery machinery pauses until the line
  frequency stabilizes (87cd8b7)
- Screen blanks on source power-off instead of freezing the last, often corrupt, frame (bdbfcb7)
- Debouncing (3 samples) against pixel artifacts caused by a flickering sync-on-green
  signal (fb6342c)
- Black level no longer drifts to gray on csync SD sources — clamp release with stable
  sync in mode 0 (7389708)
- Sync watcher correctly classifies csync SD sources as stable, enabling clamp
  re-adjustment and auto-gain (b17442a)
- Display can enter standby when the source is powered off — sync output is stopped in
  addition to video (680f036)
- Atari ST 71 Hz high-res monochrome mode: new `probeDiscreteVSync()` helper with 9-sample
  median and fallback preset handling (46cc3db, 09471e9, cb4a0bd, d1517fb, 7bfb9b3)

### Presets / storage

- Preset slot save corruption fixed: shared slot buffer instead of stack allocation,
  protection against short/missing slot files, RGB/HV upscale presets saved under the
  correct file names (f04ff71)
- Slot metadata buffer (2.3 KB) allocated on demand instead of permanently occupying RAM
  (3c3915d)
- External clock generator (Si5351) reliably restored after a preset switch — retry every
  5 s instead of a single attempt (a68d124)
- Picture stays dark until the clamp position has been measured after loading a preset —
  retry loop up to 500 ms (92f484d)
- Clamp position flag correctly reset when a source disappears (3201025)
- RGB/HV upscale SD<->EDTV format change detection via band comparison instead of pairwise
  thresholds (partial, 9a415d0)

### WiFi / web interface

- ESP8266 WiFi crash fix: /wifi/connect no longer calls WiFi.begin() directly inside an
  AsyncWebServer callback — connection setup and persistence moved to the main loop (80d0d97)
- Custom runtime hostname from /hostname.txt, new endpoints /hostname/get and /hostname/set
  (270c6f0)
- New diagnostics command (clamp/gain/sync/SOG status) via serial and web — command letter
  Q (9b662bf, b863fa9)
- Serial log heap threshold replaced with a hysteresis (disable below 8000, re-enable above
  12000 bytes) to avoid flickering debug output

### Translations

- German OLED menu: live text rendering with the existing DejaVu Sans Mono fonts (umlauts
  and eszett supported natively)
- German web interface: webui sources translated and rebuilt, webui_html.h regenerated

### Not ported (from Leber's tree)

- ENABLE_WIFI compile-time flag for builds without WiFi/web/OTA (2fb1fde, fa71bf6) — would
  require invasive #ifdef changes across two platforms for an uncommon use case
- Leber's alternative /status/get implementation — the existing implementation with proper
  ESP8266/ESP32 handling was kept instead

# M5Stack Tab5 projects

[![Tab5 factory demo: the interactive hardware map](projects/tab5-factory-demo/images/cover.png)](projects/tab5-factory-demo/)

EspHub projects and firmware examples for the [M5Stack Tab5](https://esphub.ai/boards/m5stack/tab5). [EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex and Cursor MCP tools to build, wirelessly OTA-flash, roll back and remotely access ESP32 boards. The projects here are published to the EspHub catalog and can be installed over the air.

## Supported Boards

| Board ID | Hardware | SoC | Flash | PSRAM |
|---|---|---|---|---|
| [m5stack/tab5](https://esphub.ai/boards/m5stack/tab5) | M5Stack Tab5 (ESP32-P4 v1.x, ESP32-C6 for Wi-Fi) | ESP32-P4 | 16 MiB quad | 32 MiB |

Tab5's ESP32-P4 has no radio. Wi-Fi runs on the on-board ESP32-C6 through ESP-Hosted over 4-bit SDIO (CLK 12, CMD 13, D0-D3 11/10/9/8, C6 enable GPIO15), so a project adds `espressif/esp_hosted` and `espressif/esp_wifi_remote` and powers the C6 (`WLAN_PWR_EN`, P0 of the PI4IOE5V6408 at 0x44). Tab5X (ESP32-P4 v3.x) is a different board and is not supported here.

## Choose a Tab5 project on EspHub

- Check the camera, microphones and sensors with [Tab5 Factory Demo](https://esphub.ai/projects/tab5-factory-demo).
- Try [TinkerTab](https://esphub.ai/projects/tinkertab) for a voice assistant or [Tab5 AIO Box](https://esphub.ai/projects/tab5-aio-box) for file management and an SSH terminal.
- For a cyberdeck, [DECK//OS](https://esphub.ai/projects/deck-os-cyberdeck) has a touchscreen launcher. [devOS](https://esphub.ai/projects/devos) requires the Tab5 Keyboard and supports multiple SSH sessions.
- Practice chords with [M5MusicTab5](https://esphub.ai/projects/m5musictab5) or stream stations with [Web Radio](https://esphub.ai/projects/web-radio).
- Navigate offline with [GPS Navigator](https://esphub.ai/projects/gps-navigator). It requires the M5Stack GPS Module v2.1. For maps, load tiles onto a microSD card.

## Projects (8)

| Project | Slug | Board | EspHub project ID |
|---|---|---|---|
| [Tab5 AIO Box](projects/aio-box/) | aio-box | m5stack/tab5 | `95974b60-4109-4a5d-af27-7ec32130c590` |
| [DECK//OS Cyberdeck](projects/cyberdeck/) | cyberdeck | m5stack/tab5 | `b104e789-7fe8-4c4d-844d-19db9ef707d2` |
| [devOS](projects/devos/) | devos | m5stack/tab5 | `3d5451b8-9412-4f0f-890c-d16585f41087` |
| [GPS Navigator](projects/gps-navigator/) | gps-navigator | m5stack/tab5 | `bbfeafc8-5fd9-4105-8527-7fb0c97c5e36` |
| [M5MusicTab5](projects/m5music/) | m5music | m5stack/tab5 | `e8319708-f288-4e2b-8422-2bc50c45c5c1` |
| [Tab5 Factory Demo](projects/tab5-factory-demo/) | tab5-factory-demo | m5stack/tab5 | `33bc0f6e-40ad-4b66-b74c-42c3c7f9869c` |
| [TinkerTab](projects/tinkertab/) | tinkertab | m5stack/tab5 | `9da34f5b-723f-494d-aa10-a14dcf6b8d2d` |
| [Web Radio](projects/webradio/) | webradio | m5stack/tab5 | `6b3582ee-860c-4751-88e4-4bbf178b1812` |

## Build the EspHub app

Use Node.js 24 and an ESP-IDF v5.5.4 shell. The build script fetches the EspHub SDK version pinned in [sdk.version](sdk.version).

```sh
npm run validate
npm test
python3 scripts/build.py --project tab5-factory-demo --out dist
cd dist/tab5-factory-demo/m5stack_tab5
sha256sum -c app.sha256
```

The resulting `app.bin` needs an EspHub Bootloader installation. It contains no bootloader or partition table. Use EspHub to install it.

By default a project gets an 8 MiB app slot followed by a LittleFS `data` partition. A project that needs a larger app slot or its own data partitions declares them in `projects/<slug>/partitions.json`: `app_slot_size` (a multiple of 64 KiB) and up to 15 data partitions (`label`, `subtype`, `size` in multiples of 4 KiB, and `"image": true` for a partition whose image the build generates with `FLASH_IN_PROJECT`). Together they replace the tail from `0x220000`, so they must fit in its 14,548,992 bytes. The build then also writes the partition images to `partitions/<label>.bin` next to `app.bin`, and EspHub installs them with the app.

## Return to EspHub Bootloader

Tab5 has no button the application samples at startup. While the device is online, send `bootloader_enter` through EspHub to return to the Bootloader. For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds.

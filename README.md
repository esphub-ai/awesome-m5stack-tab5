# M5Stack Tab5 projects

[![Tab5 factory demo: the interactive hardware map](projects/tab5-factory-demo/images/cover.png)](projects/tab5-factory-demo/)

EspHub projects and firmware examples for the [M5Stack Tab5](https://esphub.ai/boards/m5stack/tab5). [EspHub](https://esphub.ai) gives coding agents such as Claude Code, Codex and Cursor MCP tools to build, wirelessly OTA-flash, roll back and remotely access ESP32 boards. The projects here are published to the EspHub catalog and can be installed over the air.

## Supported Boards

| Board ID | Hardware | SoC | Flash | PSRAM |
|---|---|---|---|---|
| [m5stack/tab5](https://esphub.ai/boards/m5stack/tab5) | M5Stack Tab5 (ESP32-P4 v1.x, ESP32-C6 for Wi-Fi) | ESP32-P4 | 16 MiB quad | 32 MiB |

Tab5's ESP32-P4 has no radio. Wi-Fi runs on the on-board ESP32-C6 through ESP-Hosted over 4-bit SDIO (CLK 12, CMD 13, D0-D3 11/10/9/8, C6 enable GPIO15), so a project adds `espressif/esp_hosted` and `espressif/esp_wifi_remote` and powers the C6 (`WLAN_PWR_EN`, P0 of the PI4IOE5V6408 at 0x44). Tab5X (ESP32-P4 v3.x) is a different board and is not supported here.

## Projects (2)

| Project | Slug | Board | EspHub project ID |
|---|---|---|---|
| [DECK//OS Cyberdeck](projects/cyberdeck/) | cyberdeck | m5stack/tab5 | `4ee57007-098b-436f-8fb1-15e58b990b23` |
| [Tab5 Factory Demo](projects/tab5-factory-demo/) | tab5-factory-demo | m5stack/tab5 | `33bc0f6e-40ad-4b66-b74c-42c3c7f9869c` |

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

## Return to EspHub Bootloader

Tab5 has no button the application samples at startup. While the device is online, send `bootloader_enter` through EspHub to return to the Bootloader. For an in-app **Return to EspHub Bootloader** action, include `eh_agent.h` and call `eh_enter_bootloader()` after `eh_agent_start()` succeeds.

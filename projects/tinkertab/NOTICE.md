# Upstream attribution

Copyright (c) 2026 TinkerClaw. The upstream repository is licensed under the MIT License. Its
vendored third-party components in `components/` retain their original notices and licenses.

This project builds TinkerTab, the M5Stack Tab5 firmware of the Tinker stack, from the repository
root at commit `29bbc6067b03528a69cb357f9ef26581eb4ccab9`:

https://github.com/lorcan35/TinkerTab/tree/29bbc6067b03528a69cb357f9ef26581eb4ccab9

It needs the companion TinkerBox server, a separate project: https://github.com/lorcan35/TinkerBox

The build applies TinkerTab's own LVGL patch (`patches/lvgl-get-next-line-bounds.patch`, TinkerTab
#158) to the managed LVGL component, as its `tools/apply_patches.sh` does. Managed components are
pinned to these versions in `esphub.patch`:

| Component | Version | License |
|---|---|---|
| [lvgl/lvgl](https://components.espressif.com/components/lvgl/lvgl) | 9.2.2 | MIT |
| [espressif/esp_websocket_client](https://components.espressif.com/components/espressif/esp_websocket_client) | 1.9.0 | Apache-2.0 |
| [espressif/esp_audio_codec](https://components.espressif.com/components/espressif/esp_audio_codec) | 2.7.0 | Espressif Modified MIT |
| [espressif/usb_host_uac](https://components.espressif.com/components/espressif/usb_host_uac) | 1.1.0 | Apache-2.0 |
| [espressif/esp_h264](https://components.espressif.com/components/espressif/esp_h264) | 1.5.2 | Apache-2.0 |
| [espressif/cmake_utilities](https://components.espressif.com/components/espressif/cmake_utilities) | 0.5.3 | Apache-2.0 |

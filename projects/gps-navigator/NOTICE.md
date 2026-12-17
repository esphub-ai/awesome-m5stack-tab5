# Upstream attribution

Copyright 2025-2026 David M. King. The upstream repository is licensed under the Apache License
2.0. Its vendored components (the Espressif `esp_lcd_st7123` panel driver and the Terminus bitmap
font) retain their original notices and licenses.

This project builds the M5Stack Tab5 GPS handheld from the repository root at commit
`238d8b9ec3e90967a06da42ce4e6cc9f23b9ce2a`:

https://github.com/dmatking/m5stack-tab5-gps/tree/238d8b9ec3e90967a06da42ce4e6cc9f23b9ce2a

Its `components/wifi_prov` submodule is pinned to the commit the app references:

| Dependency | Commit | License |
|---|---|---|
| [dmatking/esp32-wifi-prov](https://github.com/dmatking/esp32-wifi-prov) | `0ddc6310e6c77bcb94b912194d0bd3e3fd21ecb1` | MIT, Copyright 2026 David M. King. Its bundled `nordesems__esp-captive-portal` is MIT, Copyright 2026 Ahmed Al-Tameemi, Nordes Sp. z o. o. |

`esphub.patch` modifies the upstream sources as permitted by the Apache License 2.0: it builds the
app's `main` component as `gps_navigator` and renames its `app_main`, keeps EspHub's NVS instead of
erasing it, joins the most recently used EspHub network when the device has none saved, builds
the DPI panel with ESP-IDF 5.5's `use_dma2d` flag, and turns off the USB screen-capture developer
tool.

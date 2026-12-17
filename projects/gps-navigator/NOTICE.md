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

Tab5 panel detection, timings and touch set-up follow M5Stack's Tab5 BSP in
[m5stack/M5Tab5-UserDemo](https://github.com/m5stack/M5Tab5-UserDemo/tree/47f05d01d677fab15d5df884feae57b3e4642dca)
at commit `47f05d01d677fab15d5df884feae57b3e4642dca`
(`platforms/tab5/components/m5stack_tab5/m5stack_tab5.c`). The repository is MIT, Copyright (c) 2025
M5Stack Technology CO LTD. Its `m5stack_tab5` BSP component is Apache-2.0 (its `LICENSE`; sources
marked Copyright Espressif Systems (Shanghai) CO LTD, with M5Stack changes). The build takes two
pieces from that commit unchanged:

- the ST7121 panel driver, `platforms/tab5/components/esp_lcd_st7121`
  (Apache-2.0, Copyright 2024 Espressif Systems (Shanghai) CO LTD)
- the ILI9881C init sequence, `platforms/tab5/components/m5stack_tab5/include/bsp/ili9881_init_data.c`
  (part of the Apache-2.0 `m5stack_tab5` component)

The ILI9881C panel and GT911 touch drivers are Espressif's `esp_lcd_ili9881c` and
`esp_lcd_touch_gt911` components (Apache-2.0).

`esphub.patch` modifies the upstream sources as permitted by the Apache License 2.0: it builds the
app's `main` component as `gps_navigator` and renames its `app_main`, keeps EspHub's NVS instead of
erasing it, joins the most recently used EspHub network when the device has none saved, builds
the DPI panel with ESP-IDF 5.5's `use_dma2d` flag, detects the Tab5 panel at boot and drives the
ILI9881C (with GT911 touch) and ST7121 panels besides the ST7123, and turns off the USB screen-capture developer
tool.

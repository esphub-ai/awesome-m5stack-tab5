# Upstream attribution

Copyright (c) 2026 David M. King. The upstream repository is licensed under the MIT License (its
`LICENSE` file); some of its source files carry `SPDX-License-Identifier: Apache-2.0` headers.

This project builds the M5Stack Tab5 variant (`BOARD=tab5`) of the ESP32-P4 web radio at commit
`d3b791e416e9916b91e02744bf74c7c89a9783ac`:

https://github.com/dmatking/esp32-p4-webradio/tree/d3b791e416e9916b91e02744bf74c7c89a9783ac

Its `components/wifi_prov` submodule is pinned to the commit the radio points to:

| Dependency | Commit | License |
|---|---|---|
| [dmatking/esp32-wifi-prov](https://github.com/dmatking/esp32-wifi-prov) | `0e08274ce0059ac617b9860db23d0387b2139ad8` | MIT, Copyright (c) 2026 David M. King |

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

`esp32-wifi-prov` bundles `nordesems__esp-captive-portal` (MIT, Copyright (c) 2026 Ahmed
Al-Tameemi, Nordes Sp. z o. o.). The radio's managed components (ESP-Hosted, esp_wifi_remote,
esp-dsp, esp_codec_dev, esp_lcd_touch_st7123 and chmorgan/esp-libhelix-mp3) retain their original
notices and licenses. The ESP32-C6 firmware image in the radio's `slave_fw/` folder is not used.

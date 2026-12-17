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

`esp32-wifi-prov` bundles `nordesems__esp-captive-portal` (MIT, Copyright (c) 2026 Ahmed
Al-Tameemi, Nordes Sp. z o. o.). The radio's managed components (ESP-Hosted, esp_wifi_remote,
esp-dsp, esp_codec_dev, esp_lcd_touch_st7123 and chmorgan/esp-libhelix-mp3) retain their original
notices and licenses. The ESP32-C6 firmware image in the radio's `slave_fw/` folder is not used.

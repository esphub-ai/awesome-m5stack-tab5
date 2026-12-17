# Upstream attribution

Copyright (c) 2026 Fangbrbr. The upstream repository is licensed under the MIT License. Its
third-party code and assets retain their original notices and licenses.

This project builds M5MusicTab5 v3.2.0 from the repository root at commit
`79e752b6e8f919c8b0cca42819581f110b477fff`:

https://github.com/Fangbrbr/M5MusicTab5/tree/79e752b6e8f919c8b0cca42819581f110b477fff

As credited in its README, it bundles:

| Component | Use | License |
|---|---|---|
| [copych/ESP32_SF2_Sampler_Synthesizer](https://github.com/copych/ESP32_SF2_Sampler_Synthesizer) | SF2 sampler engine (`components/engine_sf2/upstream`) | MIT |
| [OPN48/cnlunar](https://github.com/OPN48/cnlunar) | Lunar calendar (`components/app_clock_calendar/cnlunar`) | MIT |
| Florestan Basic GM GS | Built-in soundfont (`spiffs_image/soundfonts`) | Public domain |
| AlimamaFangYuanTi | Chinese UI font | Free for commercial use |
| Font Awesome 6 Free | UI icon font | CC BY 4.0 / SIL OFL 1.1 |

Its managed ESP-IDF components (LVGL, esp-sr, ESP-Hosted, micro-mp3 and others) are fetched from
the ESP Component Registry at the versions pinned in `esphub.patch`.

The ST7121 panel support follows M5Stack's Tab5 BSP in
[m5stack/M5Tab5-UserDemo](https://github.com/m5stack/M5Tab5-UserDemo/tree/47f05d01d677fab15d5df884feae57b3e4642dca)
at commit `47f05d01d677fab15d5df884feae57b3e4642dca`
(`platforms/tab5/components/m5stack_tab5/m5stack_tab5.c`: panel detection and ST7121 settings). The
repository is MIT, Copyright (c) 2025 M5Stack Technology CO LTD; its `m5stack_tab5` BSP component is
Apache-2.0. The build takes its ST7121 panel driver, `platforms/tab5/components/esp_lcd_st7121`
(Apache-2.0, Copyright 2024 Espressif Systems (Shanghai) CO LTD), from that commit unchanged.

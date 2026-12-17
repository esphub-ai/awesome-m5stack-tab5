# Upstream attribution

Copyright (c) 2025 M5Stack Technology CO LTD. The upstream repository is licensed under the MIT
License. Its third-party components retain their original notices and licenses.

This project builds the M5Stack Tab5 user demo (the Tab5 factory firmware) from
`platforms/tab5` at commit `47f05d01d677fab15d5df884feae57b3e4642dca`:

https://github.com/m5stack/M5Tab5-UserDemo/tree/47f05d01d677fab15d5df884feae57b3e4642dca

Its `repos.json` dependencies are pinned to the commits of the tags it names:

| Dependency | Tag | Commit | License |
|---|---|---|---|
| [lvgl/lvgl](https://github.com/lvgl/lvgl) | v9.5.0 | `85aa60d18b3d5e5588d7b247abf90198f07c8a63` | MIT |
| [Forairaaaaa/mooncake](https://github.com/Forairaaaaa/mooncake) | v2.1.0 | `0dfc177b72fcc55095fd222b0bdc69595b001d9f` | MIT |
| [Forairaaaaa/mooncake_log](https://github.com/Forairaaaaa/mooncake_log) | v1.0.0 | `41d00d9d7209668215cea09dbfb0cbac36b5a1c0` | MIT |
| [Forairaaaaa/smooth_ui_toolkit](https://github.com/Forairaaaaa/smooth_ui_toolkit) | v2.14.0 | `3cfe6a373edee2e325b8490491f921ecc71b29e6` | MIT |

The build applies the demo's bundled ESP-IDF PPA rotation fix
(`Patch/esp-idf-e106b16-ppa-rotation.patch`, ESP-IDF commit `e106b16`, Apache-2.0, Copyright
Espressif Systems) to a copy of ESP-IDF's `esp_driver_ppa` component.

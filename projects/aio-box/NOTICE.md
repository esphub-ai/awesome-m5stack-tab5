# Upstream attribution

M5Stack Tab5 AIO Box, Copyright 2026 Zhaoker. The upstream firmware's own source code and
documentation are licensed under the Apache License, Version 2.0. Its bundled third-party
components keep their own licenses and notices (see the upstream `NOTICE` and
`THIRD_PARTY_LICENSES.md`), among them LVGL 9.2.2 (MIT), esp_lvgl_port (Apache-2.0), the M5Stack
Tab5 BSP (Apache-2.0), esp_lcd_st7121 (Apache-2.0), libssh / libssh_esp32 (LGPL-2.1, some files
BSD-2-Clause) and FatFs (FatFs license). The embedded font glyph arrays were generated from MiSans,
JetBrains Mono, Font Awesome 5 Free and CodexMono-Hermes.

This project builds the firmware's `main_app` (the `main/` application with the vendored
`components/`) at commit `f052e25b189ea76b2138fabc0e066162c06603ac`:

https://github.com/zhaoker/M5stack_Tab5_AIO_box/tree/f052e25b189ea76b2138fabc0e066162c06603ac

The factory updater (`Update_project/`), the upstream partition table and its OTA flow are not
built. `esphub.patch` lists every change made to the upstream sources. libssh is distributed under
LGPL-2.1; its complete corresponding source is in the upstream repository at the commit above, so
the app can be rebuilt or relinked with a modified libssh.

M5Stack and Tab5 are trademarks of their respective owners.

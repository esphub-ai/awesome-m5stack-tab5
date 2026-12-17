# Upstream attribution

This project builds DECK//OS by Brian Meyer (GitHub `hey-its-brian`) from the root of
`hey-its-brian/tab5-cyberdeck` at commit `7560222382311bed3201a55595d1ceb1ad13f65b`:

https://github.com/hey-its-brian/tab5-cyberdeck/tree/7560222382311bed3201a55595d1ceb1ad13f65b

Its `external/rf-sentinel` submodule (the `sentinel_core` library) is pinned to the commit the
DECK//OS commit records, `a30ff652d70a20e6752943d14e7c9dcdb891520d`:

https://github.com/hey-its-brian/rf-sentinel/tree/a30ff652d70a20e6752943d14e7c9dcdb891520d/sentinel_core

Neither repository has a `LICENSE` file, and neither the README nor the source files carry a
copyright line or a license statement. The original copyright remains with the author, Brian
Meyer. EspHub fetches the sources from the upstream repositories at build time and does not copy
them into this repository; `esphub.patch` holds the EspHub changes.

The third-party components DECK//OS vendors or pulls from the ESP-IDF component registry keep their
own notices and licenses, as listed in its `THIRD_PARTY.md`: the M5Stack Tab5 BSP and Tab5
Keyboard driver (MIT), md4c (MIT), minimp3 (CC0 1.0), libvterm (MIT), esp_codec_dev (Apache 2.0),
LVGL (MIT), the Orbitron, Share Tech Mono and JetBrains Mono fonts (SIL OFL 1.1) and a Material
Design Icons subset (Pictogrammers Free License, icons Apache 2.0).

# Upstream attribution

Copyright (c) 2026 domgrimm. The upstream repository is licensed under the MIT License. Its
third-party components retain their original notices and licenses.

This project builds devOS for the M5Stack Tab5 from the repository root at commit
`2cec6ece6d2d43ec21a9b7329d3070e34d75b7ec`:

https://github.com/domgrimm/tab5-devos/tree/2cec6ece6d2d43ec21a9b7329d3070e34d75b7ec

devOS bundles, among others, MicroLink (`components/microlink`, MIT, Copyright (c) 2025-2026
Cameron Malone), WireGuard for lwIP (`components/wireguard_lwip`, BSD-3-Clause, Copyright (c)
2021 Daniel Hope) and quirc (`components/quirc`, ISC, Copyright (C) 2010-2012 Daniel Beer).

LVGL is not vendored upstream. As in its `tools/fetch_lvgl.sh`, the build fetches
[lvgl/lvgl](https://github.com/lvgl/lvgl) at commit `933b2352bfec08b231e289546286aa0ef63d5ef8`
(release/v9.2, MIT).

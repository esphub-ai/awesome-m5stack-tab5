include(FetchContent)

# TinkerTab (lorcan35/TinkerTab), pinned, with the EspHub patch.
FetchContent_Declare(tinkertab_upstream
    URL https://codeload.github.com/lorcan35/TinkerTab/tar.gz/29bbc6067b03528a69cb357f9ef26581eb4ccab9
    URL_HASH SHA256=da60c530287e856fa8f652ef9cd31e3ee2136665cc2f1969ec32c15bd8fe5acd
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/tinkertab_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(tinkertab_upstream)
if(NOT tinkertab_upstream_POPULATED)
    FetchContent_Populate(tinkertab_upstream)
endif()
# project(tinkertab) later sets tinkertab_SOURCE_DIR to the app, so keep the upstream path apart.
set(tinkertab_upstream_dir "${tinkertab_upstream_SOURCE_DIR}")

# M5Stack's Tab5 user demo, pinned as in tab5-factory-demo, for two pieces of its Tab5 BSP that
# TinkerTab lacks: the ST7121 panel driver and the ILI9881C init sequence (see the EspHub patch).
FetchContent_Declare(tinkertab_m5stack_bsp
    URL https://codeload.github.com/m5stack/M5Tab5-UserDemo/tar.gz/47f05d01d677fab15d5df884feae57b3e4642dca
    URL_HASH SHA256=7c293dbb43a0318602d87d3f2c8f6ad506cca4292bb6128165d58e69c129493f
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/tinkertab_m5stack_bsp")
FetchContent_GetProperties(tinkertab_m5stack_bsp)
if(NOT tinkertab_m5stack_bsp_POPULATED)
    FetchContent_Populate(tinkertab_m5stack_bsp)
endif()
set(tinkertab_m5_components "${tinkertab_m5stack_bsp_SOURCE_DIR}/platforms/tab5/components")
configure_file("${tinkertab_m5_components}/m5stack_tab5/include/bsp/ili9881_init_data.c"
    "${tinkertab_upstream_dir}/bsp/tab5/tab5_ili9881_init_data.c" COPYONLY)

# Build TinkerTab's main component under its own name, next to its bsp/ and components/ folders
# (the vendored, partly patched ESP-Hosted 1.4.0, esp_wifi_remote 0.8.5, esp_video and others).
if(NOT EXISTS "${tinkertab_upstream_dir}/tinkertab")
    file(CREATE_LINK "${tinkertab_upstream_dir}/main" "${tinkertab_upstream_dir}/tinkertab" SYMBOLIC)
endif()
list(APPEND EXTRA_COMPONENT_DIRS
    "${tinkertab_upstream_dir}/tinkertab"
    "${tinkertab_upstream_dir}/bsp"
    "${tinkertab_upstream_dir}/components"
    "${tinkertab_m5_components}/esp_lcd_st7121")

function(eh_configure_upstream_targets)
    # As TinkerTab's tools/apply_patches.sh does after the component manager fetched LVGL: add its
    # NULL guards to LVGL's software mask (TinkerTab #158).
    if(TARGET __idf_lvgl__lvgl)
        idf_component_get_property(lvgl_dir lvgl__lvgl COMPONENT_DIR)
        set(lvgl_mask "${lvgl_dir}/src/draw/sw/lv_draw_sw_mask.c")
        file(READ "${lvgl_mask}" lvgl_mask_src)
        string(FIND "${lvgl_mask_src}" "TinkerTab #158" lvgl_mask_patched)
        if(lvgl_mask_patched EQUAL -1)
            execute_process(
                COMMAND git apply --no-index --whitespace=nowarn
                    "${tinkertab_upstream_dir}/patches/lvgl-get-next-line-bounds.patch"
                WORKING_DIRECTORY "${lvgl_dir}"
                RESULT_VARIABLE lvgl_patch_result)
            if(NOT lvgl_patch_result EQUAL 0)
                message(FATAL_ERROR "Could not apply TinkerTab's LVGL patch to ${lvgl_dir}")
            endif()
        endif()
    endif()
endfunction()
cmake_language(DEFER CALL eh_configure_upstream_targets)

include(FetchContent)

# zhaoker's M5Stack Tab5 AIO Box (main_app only), pinned, with the EspHub patch. Its factory
# updater (Update_project/), partition table and OTA flow are not used: EspHub installs the app.
FetchContent_Declare(aio_box
    URL https://codeload.github.com/zhaoker/M5stack_Tab5_AIO_box/tar.gz/f052e25b189ea76b2138fabc0e066162c06603ac
    URL_HASH SHA256=74a64031f311e8d7816d763df3d774c28903d8782eab92619d535d85c2da9732
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/aio_box_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(aio_box)
if(NOT aio_box_POPULATED)
    FetchContent_Populate(aio_box)
endif()

# Build the firmware's main component under its own name, next to its components/ folder so the
# relative path entries in its idf_component.yml still resolve. components/ holds its vendored
# LVGL 9.2.2, esp_lvgl_port, Tab5 BSP, libssh_esp32 and FatFs.
if(NOT EXISTS "${aio_box_SOURCE_DIR}/aio_box")
    file(CREATE_LINK "${aio_box_SOURCE_DIR}/main" "${aio_box_SOURCE_DIR}/aio_box" SYMBOLIC)
endif()
list(APPEND EXTRA_COMPONENT_DIRS
    "${aio_box_SOURCE_DIR}/aio_box"
    "${aio_box_SOURCE_DIR}/components")

function(eh_configure_upstream_targets)
    # Upstream builds at -O2. At EspHub's -Os, GCC's truncation and overflow analysis reports more
    # snprintf/strncpy cases; keep them as warnings instead of failing the build.
    if(TARGET __idf_aio_box)
        target_compile_options(__idf_aio_box PRIVATE
            "-Wno-error=format-truncation"
            "-Wno-error=format-overflow"
            "-Wno-error=stringop-truncation"
            "-Wno-error=stringop-overflow"
            "-Wno-error=maybe-uninitialized")
    endif()
endfunction()
cmake_language(DEFER CALL eh_configure_upstream_targets)

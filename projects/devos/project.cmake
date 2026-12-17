include(FetchContent)

# devOS (domgrimm/tab5-devos), pinned, with the EspHub patch.
FetchContent_Declare(devos
    URL https://codeload.github.com/domgrimm/tab5-devos/tar.gz/2cec6ece6d2d43ec21a9b7329d3070e34d75b7ec
    URL_HASH SHA256=665fd50036e16043fcdd16e024a6399a6f8e0aa44175ee4bb7e99dec3bdab15b
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/devos_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")

# LVGL is not vendored upstream: tools/fetch_lvgl.sh puts this commit (release/v9.2) in
# components/lvgl.
FetchContent_Declare(devos_lvgl
    URL https://codeload.github.com/lvgl/lvgl/tar.gz/933b2352bfec08b231e289546286aa0ef63d5ef8
    URL_HASH SHA256=3d3d719f8d83cc9fdff7fc958bff0a1c7f16ff177239b2a1d23f8118c9028282
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/devos_src/components/lvgl")
foreach(dependency devos devos_lvgl)
    FetchContent_GetProperties(${dependency})
    if(NOT ${dependency}_POPULATED)
        FetchContent_Populate(${dependency})
    endif()
endforeach()

# Build devOS's main component under its own name, next to its components/ folder.
if(NOT EXISTS "${devos_SOURCE_DIR}/tab5_devos")
    file(CREATE_LINK "${devos_SOURCE_DIR}/main" "${devos_SOURCE_DIR}/tab5_devos" SYMBOLIC)
endif()

list(APPEND EXTRA_COMPONENT_DIRS
    "${devos_SOURCE_DIR}/tab5_devos"
    "${devos_SOURCE_DIR}/components")

include(FetchContent)

# M5Stack's Tab5 user demo (the factory firmware), pinned, with the EspHub patch.
FetchContent_Declare(tab5_userdemo
    URL https://codeload.github.com/m5stack/M5Tab5-UserDemo/tar.gz/47f05d01d677fab15d5df884feae57b3e4642dca
    URL_HASH SHA256=7c293dbb43a0318602d87d3f2c8f6ad506cca4292bb6128165d58e69c129493f
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/tab5_userdemo_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")

# The demo's repos.json dependencies at the commits its tags point to. Their directory names are
# their ESP-IDF component names, as in the demo's dependencies/ folder.
set(tab5_deps "${CMAKE_BINARY_DIR}/tab5_userdemo_deps")
FetchContent_Declare(tab5_lvgl
    URL https://codeload.github.com/lvgl/lvgl/tar.gz/85aa60d18b3d5e5588d7b247abf90198f07c8a63
    URL_HASH SHA256=b32747cf6568d86a5cb9d30f53970bec1c7a322cb624c4158d4b0e348324146b
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${tab5_deps}/lvgl")
FetchContent_Declare(tab5_mooncake
    URL https://codeload.github.com/Forairaaaaa/mooncake/tar.gz/0dfc177b72fcc55095fd222b0bdc69595b001d9f
    URL_HASH SHA256=4d570264f1dfb72d48a65176ae9639ee708457c3431743c33b3b7f2455713755
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${tab5_deps}/mooncake")
FetchContent_Declare(tab5_mooncake_log
    URL https://codeload.github.com/Forairaaaaa/mooncake_log/tar.gz/41d00d9d7209668215cea09dbfb0cbac36b5a1c0
    URL_HASH SHA256=79bf89b676f053334dd3c99c00ead3cd77a992448ad49c1bb0753053575d7895
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${tab5_deps}/mooncake_log")
FetchContent_Declare(tab5_smooth_ui_toolkit
    URL https://codeload.github.com/Forairaaaaa/smooth_ui_toolkit/tar.gz/3cfe6a373edee2e325b8490491f921ecc71b29e6
    URL_HASH SHA256=f7d2a1cd73f2e3ac2709deeb5078e95ec46e0f019c6fc68cfca7a53b3304565d
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${tab5_deps}/smooth_ui_toolkit")
foreach(dependency tab5_userdemo tab5_lvgl tab5_mooncake tab5_mooncake_log tab5_smooth_ui_toolkit)
    FetchContent_GetProperties(${dependency})
    if(NOT ${dependency}_POPULATED)
        FetchContent_Populate(${dependency})
    endif()
endforeach()

# Build the demo's main component under its own name, next to its components/ folder so the
# relative override_path entries in its idf_component.yml still resolve.
set(tab5_platform "${tab5_userdemo_SOURCE_DIR}/platforms/tab5")
if(NOT EXISTS "${tab5_platform}/tab5_userdemo")
    file(CREATE_LINK "${tab5_platform}/main" "${tab5_platform}/tab5_userdemo" SYMBOLIC)
endif()

# The demo needs ESP-IDF's PPA rotation fix (esp-idf commit e106b16, in its Patch/ folder) with
# LVGL's PPA rotation on. ESP-IDF 5.5.4 lacks it, so build a patched copy of esp_driver_ppa, which
# takes precedence over the ESP-IDF component of the same name.
set(tab5_idf_overrides "${CMAKE_BINARY_DIR}/tab5_idf_overrides")
if(NOT EXISTS "${tab5_idf_overrides}/esp_driver_ppa/CMakeLists.txt")
    file(COPY "$ENV{IDF_PATH}/components/esp_driver_ppa" DESTINATION "${tab5_idf_overrides}")
    execute_process(
        COMMAND git apply --no-index --whitespace=nowarn -p2
            --include=esp_driver_ppa/src/ppa_srm.c
            "${tab5_userdemo_SOURCE_DIR}/Patch/esp-idf-e106b16-ppa-rotation.patch"
        WORKING_DIRECTORY "${tab5_idf_overrides}"
        RESULT_VARIABLE tab5_ppa_patch_result)
    if(NOT tab5_ppa_patch_result EQUAL 0)
        file(REMOVE_RECURSE "${tab5_idf_overrides}/esp_driver_ppa")
        message(FATAL_ERROR "Could not apply the PPA rotation fix to esp_driver_ppa")
    endif()
endif()

list(APPEND EXTRA_COMPONENT_DIRS
    "${tab5_platform}/tab5_userdemo"
    "${tab5_platform}/components"
    "${tab5_deps}"
    "${tab5_idf_overrides}/esp_driver_ppa")

function(eh_configure_upstream_targets)
    # As in the demo's top-level CMakeLists.txt: with GCC 14, repeated LVGL IRAM declarations can get
    # distinct section names; keep the warning without failing the build.
    if(TARGET __idf_lvgl AND CMAKE_C_COMPILER_ID STREQUAL "GNU")
        target_compile_options(__idf_lvgl PRIVATE "-Wno-error=attributes")
    endif()
endfunction()
cmake_language(DEFER CALL eh_configure_upstream_targets)

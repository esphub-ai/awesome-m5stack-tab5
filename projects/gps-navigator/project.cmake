include(FetchContent)

# dmatking/m5stack-tab5-gps, pinned, with the EspHub patch.
FetchContent_Declare(gps_navigator
    URL https://codeload.github.com/dmatking/m5stack-tab5-gps/tar.gz/238d8b9ec3e90967a06da42ce4e6cc9f23b9ce2a
    URL_HASH SHA256=32ac8b373fdfd8d30ed0d3f3a5a6a0991ef22600edb4e6eb4e8c5052af63ea2d
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/gps_navigator_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")

# Its components/wifi_prov submodule (dmatking/esp32-wifi-prov) at the commit the app pins.
set(gps_navigator_deps "${CMAKE_BINARY_DIR}/gps_navigator_deps")
FetchContent_Declare(gps_navigator_wifi_prov
    URL https://codeload.github.com/dmatking/esp32-wifi-prov/tar.gz/0ddc6310e6c77bcb94b912194d0bd3e3fd21ecb1
    URL_HASH SHA256=a80fee0c98a9947f5318ae0fdf0f2a3ca32099a2ad2a085fc0583216d13a5d37
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${gps_navigator_deps}/wifi_prov")
# M5Stack's Tab5 user demo, pinned as in tab5-factory-demo, for two pieces of its Tab5 BSP the app
# lacks: the ST7121 panel driver and the ILI9881C init sequence (see the EspHub patch).
FetchContent_Declare(gps_navigator_m5stack_bsp
    URL https://codeload.github.com/m5stack/M5Tab5-UserDemo/tar.gz/47f05d01d677fab15d5df884feae57b3e4642dca
    URL_HASH SHA256=7c293dbb43a0318602d87d3f2c8f6ad506cca4292bb6128165d58e69c129493f
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/gps_navigator_m5stack_bsp")
foreach(dependency gps_navigator gps_navigator_wifi_prov gps_navigator_m5stack_bsp)
    FetchContent_GetProperties(${dependency})
    if(NOT ${dependency}_POPULATED)
        FetchContent_Populate(${dependency})
    endif()
endforeach()

# wifi_prov nests its captive-portal component; as in the app's top-level CMakeLists.txt, copy it
# next to wifi_prov so the component scan finds it.
if(NOT EXISTS "${gps_navigator_deps}/nordesems__esp-captive-portal/CMakeLists.txt")
    file(COPY "${gps_navigator_deps}/wifi_prov/nordesems__esp-captive-portal"
         DESTINATION "${gps_navigator_deps}")
endif()

set(gps_navigator_m5_components "${gps_navigator_m5stack_bsp_SOURCE_DIR}/platforms/tab5/components")
configure_file("${gps_navigator_m5_components}/m5stack_tab5/include/bsp/ili9881_init_data.c"
    "${gps_navigator_SOURCE_DIR}/main/tab5_ili9881_init_data.c" COPYONLY)

# Build the app's main component under its own name.
if(NOT EXISTS "${gps_navigator_SOURCE_DIR}/gps_navigator")
    file(CREATE_LINK "${gps_navigator_SOURCE_DIR}/main" "${gps_navigator_SOURCE_DIR}/gps_navigator" SYMBOLIC)
endif()

list(APPEND EXTRA_COMPONENT_DIRS
    "${gps_navigator_SOURCE_DIR}/gps_navigator"
    "${gps_navigator_SOURCE_DIR}/components/esp_lcd_st7123"
    "${gps_navigator_deps}"
    "${gps_navigator_m5_components}/esp_lcd_st7121")

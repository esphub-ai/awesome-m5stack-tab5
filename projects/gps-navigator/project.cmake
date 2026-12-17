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
foreach(dependency gps_navigator gps_navigator_wifi_prov)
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

# Build the app's main component under its own name.
if(NOT EXISTS "${gps_navigator_SOURCE_DIR}/gps_navigator")
    file(CREATE_LINK "${gps_navigator_SOURCE_DIR}/main" "${gps_navigator_SOURCE_DIR}/gps_navigator" SYMBOLIC)
endif()

list(APPEND EXTRA_COMPONENT_DIRS
    "${gps_navigator_SOURCE_DIR}/gps_navigator"
    "${gps_navigator_SOURCE_DIR}/components/esp_lcd_st7123"
    "${gps_navigator_deps}")

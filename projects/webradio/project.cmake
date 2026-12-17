include(FetchContent)

# dmatking/esp32-p4-webradio, pinned, and its components/wifi_prov submodule
# (dmatking/esp32-wifi-prov) at the commit the submodule points to, in the submodule's place.
set(webradio_src "${CMAKE_BINARY_DIR}/webradio_src")
FetchContent_Declare(webradio
    URL https://codeload.github.com/dmatking/esp32-p4-webradio/tar.gz/d3b791e416e9916b91e02744bf74c7c89a9783ac
    URL_HASH SHA256=1752ac029e34c95cadd56acf51e2f77ec019fefe2cfc9e8d77729a88c6707680
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${webradio_src}")
# The EspHub patch covers both trees, so it is applied from the radio's root once the submodule is in.
FetchContent_Declare(webradio_wifi_prov
    URL https://codeload.github.com/dmatking/esp32-wifi-prov/tar.gz/0e08274ce0059ac617b9860db23d0387b2139ad8
    URL_HASH SHA256=0355b3abac2fc6c3545cbb68b0801d93dc27ff23c06011487838c10549cf6f47
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${webradio_src}/components/wifi_prov"
    PATCH_COMMAND "${CMAKE_COMMAND}" -E chdir "${webradio_src}"
        git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
foreach(dependency webradio webradio_wifi_prov)
    FetchContent_GetProperties(${dependency})
    if(NOT ${dependency}_POPULATED)
        FetchContent_Populate(${dependency})
    endif()
endforeach()

# As the radio's top-level CMakeLists.txt does for BOARD=tab5: use the Tab5 component manifest.
# Its main component is built under its project name, p4_radio.
configure_file("${webradio_src}/main/idf_component.tab5.yml" "${webradio_src}/main/idf_component.yml" COPYONLY)
if(NOT EXISTS "${webradio_src}/p4_radio")
    file(CREATE_LINK "${webradio_src}/main" "${webradio_src}/p4_radio" SYMBOLIC)
endif()

list(APPEND EXTRA_COMPONENT_DIRS
    "${webradio_src}/p4_radio"
    "${webradio_src}/components/esp_lcd_st7123"
    "${webradio_src}/components/wifi_prov"
    "${webradio_src}/components/wifi_prov/nordesems__esp-captive-portal")

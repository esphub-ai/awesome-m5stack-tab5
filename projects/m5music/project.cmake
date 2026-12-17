include(FetchContent)

# M5MusicTab5 (v3.2.0), pinned, with the EspHub patch.
FetchContent_Declare(m5music
    URL https://codeload.github.com/Fangbrbr/M5MusicTab5/tar.gz/79e752b6e8f919c8b0cca42819581f110b477fff
    URL_HASH SHA256=e6964af299743d4cca1609ec39e8a43a2347ab605437745e3c429c30df03d343
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/m5music_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")
FetchContent_GetProperties(m5music)
if(NOT m5music_POPULATED)
    FetchContent_Populate(m5music)
endif()

# Build the firmware's main component under its own name. Its idf_component.yml carries the
# firmware's managed dependencies.
if(NOT EXISTS "${m5music_SOURCE_DIR}/m5music_main")
    file(CREATE_LINK "${m5music_SOURCE_DIR}/main" "${m5music_SOURCE_DIR}/m5music_main" SYMBOLIC)
endif()
list(APPEND EXTRA_COMPONENT_DIRS
    "${m5music_SOURCE_DIR}/m5music_main"
    "${m5music_SOURCE_DIR}/components")

# The firmware's top-level CMakeLists.txt derives this from its git tag; the pinned commit is v3.2.0.
set(FW_VERSION "v3.2.0" CACHE INTERNAL "Firmware version shown on the About page")
set(M5MUSIC_SPIFFS_IMAGE_DIR "${m5music_SOURCE_DIR}/spiffs_image" CACHE INTERNAL "Storage partition image source")

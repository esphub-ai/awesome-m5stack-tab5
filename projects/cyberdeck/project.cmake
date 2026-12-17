include(FetchContent)

# DECK//OS (hey-its-brian/tab5-cyberdeck), pinned, with the EspHub patch.
FetchContent_Declare(cyberdeck
    URL https://codeload.github.com/hey-its-brian/tab5-cyberdeck/tar.gz/7560222382311bed3201a55595d1ceb1ad13f65b
    URL_HASH SHA256=5ea073ee2c97a58323d72e99af397cded9ec779ffae2b92839a9befac86955a8
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/cyberdeck_src"
    PATCH_COMMAND git apply --no-index --whitespace=nowarn "${CMAKE_CURRENT_LIST_DIR}/esphub.patch")

# Its external/rf-sentinel submodule (sentinel_core, the RF Sentinel board library) at the commit
# the pinned DECK//OS commit records.
FetchContent_Declare(rf_sentinel
    URL https://codeload.github.com/hey-its-brian/rf-sentinel/tar.gz/a30ff652d70a20e6752943d14e7c9dcdb891520d
    URL_HASH SHA256=50ef52b83d9d9007a9c8643fa157f3daa2aa262f34975d0e70e1e653187d430a
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
    SOURCE_DIR "${CMAKE_BINARY_DIR}/rf_sentinel_src")

foreach(dependency cyberdeck rf_sentinel)
    FetchContent_GetProperties(${dependency})
    if(NOT ${dependency}_POPULATED)
        FetchContent_Populate(${dependency})
    endif()
endforeach()

# Build DECK//OS's main component under its own name, next to its components/ folder.
if(NOT EXISTS "${cyberdeck_SOURCE_DIR}/cyberdeck_main")
    file(CREATE_LINK "${cyberdeck_SOURCE_DIR}/main" "${cyberdeck_SOURCE_DIR}/cyberdeck_main" SYMBOLIC)
endif()

# As in DECK//OS's top-level CMakeLists.txt: one component per module under apps/, plus sentinel_core.
list(APPEND EXTRA_COMPONENT_DIRS
    "${cyberdeck_SOURCE_DIR}/cyberdeck_main"
    "${cyberdeck_SOURCE_DIR}/components"
    "${cyberdeck_SOURCE_DIR}/apps"
    "${rf_sentinel_SOURCE_DIR}/sentinel_core")

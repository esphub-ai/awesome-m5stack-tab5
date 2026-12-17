idf_component_register(SRC_DIRS "${EH_PROJECT_DIR}"
    INCLUDE_DIRS "${EH_PROJECT_DIR}"
    REQUIRES eh_agent esp_timer esp_hw_support nvs_flash)
if(EXISTS "${EH_PROJECT_DIR}/main.cmake")
    include("${EH_PROJECT_DIR}/main.cmake")
endif()

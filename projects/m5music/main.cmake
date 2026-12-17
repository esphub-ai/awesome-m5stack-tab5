idf_component_get_property(m5music_main_lib m5music_main COMPONENT_LIB)
idf_component_get_property(m5music_nvs_lib service_nvs COMPONENT_LIB)
target_link_libraries(${COMPONENT_LIB} PRIVATE ${m5music_main_lib} ${m5music_nvs_lib})

# As in the firmware's top-level CMakeLists.txt: the storage partition image holds the built-in
# SF2 soundfont. esp-sr generates the model partition image itself.
spiffs_create_partition_image(storage "${M5MUSIC_SPIFFS_IMAGE_DIR}" FLASH_IN_PROJECT)

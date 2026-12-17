idf_component_get_property(cyberdeck_lib cyberdeck_main COMPONENT_LIB)
target_link_libraries(${COMPONENT_LIB} PRIVATE ${cyberdeck_lib})

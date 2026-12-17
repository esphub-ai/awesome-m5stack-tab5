idf_component_get_property(gps_navigator_lib gps_navigator COMPONENT_LIB)
target_link_libraries(${COMPONENT_LIB} PRIVATE ${gps_navigator_lib})

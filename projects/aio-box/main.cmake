idf_component_get_property(aio_box_lib aio_box COMPONENT_LIB)
target_link_libraries(${COMPONENT_LIB} PRIVATE ${aio_box_lib})

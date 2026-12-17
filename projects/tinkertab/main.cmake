idf_component_get_property(tinkertab_lib tinkertab COMPONENT_LIB)
target_link_libraries(${COMPONENT_LIB} PRIVATE ${tinkertab_lib})

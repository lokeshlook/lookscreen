# Add one file to the packaged server without patching its pinned source.
set(LOOKSCREEN_PARENT "${CMAKE_CURRENT_LIST_DIR}/parent.cpp")
cmake_language(DEFER DIRECTORY "${CMAKE_SOURCE_DIR}" CALL target_sources
  ${LOOKSCREEN_TARGET} PRIVATE "${LOOKSCREEN_PARENT}")

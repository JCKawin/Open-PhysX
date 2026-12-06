# SPDX-FileCopyrightText: 2024 Blender Authors
#
# SPDX-License-Identifier: GPL-2.0-or-later

# Copy the bundled asset library (the "Essentials" library) into the runtime
# resources directory so the asset system can resolve `<datafiles>/assets` at
# startup.
#
# Without this the Essentials library is missing at runtime and every
# asset-based feature fails silently: the asset-based Array modifier,
# brush assets, geometry node assets, the pose library, and the compositor
# essentials. Development builds read resources from
# `<binary_dir>/bin/<version>/datafiles`, matching `BKE_appdir_folder_id`
# (BLENDER_SYSTEM_DATAFILES).

set(ASSET_SRC_DIR "${CMAKE_SOURCE_DIR}/assets")
set(ASSET_RUNTIME_DATA_DIR "${CMAKE_BINARY_DIR}/bin/${BLENDER_VERSION}/datafiles")

if(NOT EXISTS "${ASSET_SRC_DIR}")
  message(WARNING "Bundled asset library not found: ${ASSET_SRC_DIR}")
  return()
endif()

add_custom_target(assets ALL
  COMMAND ${CMAKE_COMMAND} -E make_directory "${ASSET_RUNTIME_DATA_DIR}"
  COMMAND ${CMAKE_COMMAND} -E copy_directory "${ASSET_SRC_DIR}" "${ASSET_RUNTIME_DATA_DIR}/assets"
  COMMENT "Syncing bundled assets to ${ASSET_RUNTIME_DATA_DIR}/assets"
  VERBATIM
)

# Make sure a plain `ninja blender` produces a runnable application.
if(TARGET blender)
  add_dependencies(blender assets)
endif()

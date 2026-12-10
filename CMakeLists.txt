cmake_minimum_required(VERSION 3.13...3.31)

project(
  LabCompass
  VERSION 1.5.0
  DESCRIPTION
    "An overlay aiming to improve the quality of life when running labyrinths in Path of Exile."
  HOMEPAGE_URL https://github.com/fragoulin/LabCompass
  LANGUAGES CXX)

set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/archive")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/library")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/runtime")
option(BUILD_SHARED_LIBS "Build using shared libraries" OFF)

set(CMAKE_POSITION_INDEPENDENT_CODE ${BUILD_SHARED_LIBS})

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTORCC TRUE)

include(CompilerWarnings.cmake)

# Ignore warnings related to private modules
set(QT_NO_PRIVATE_MODULE_WARNING ON)

find_package(
  Qt6
  REQUIRED
  LinguistTools
  QuickWidgets
  QuickControls2
  Test
  CorePrivate
  GuiPrivate
  QuickPrivate)

qt_standard_project_setup(REQUIRES 6.12 I18N_TRANSLATED_LANGUAGES en pt ru th de fr es ja ko)

# Require out-of-source builds
file(TO_CMAKE_PATH "${PROJECT_BINARY_DIR}/CMakeLists.txt" LOC_PATH)
if(EXISTS "${LOC_PATH}")
  message(
    FATAL_ERROR
      "You cannot build in a source directory (or any directory with a CMakeLists.txt file). Please make a build subdirectory. Feel free to remove CMakeCache.txt and CMakeFiles."
  )
endif()

set(default_build_type "Release")
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  message(
    STATUS
      "Setting build type to '${default_build_type}' as none was specified.")
  set(CMAKE_BUILD_TYPE
      "${default_build_type}"
      CACHE STRING "Choose the type of build." FORCE)
  # Set the possible values of build type for cmake-gui
  set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS "Debug" "Release"
                                               "MinSizeRel" "RelWithDebInfo")
endif()

add_subdirectory(common)
add_subdirectory(app labcompass)
add_subdirectory(logsimulator)
add_subdirectory(tests)

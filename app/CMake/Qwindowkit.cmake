include(FetchContent)

set(TARGET_WINDOW_KIT WindowKit)
set(QWINDOWKIT_BUILD_QUICK
    ON
    CACHE INTERNAL BOOL "")
set(QWINDOWKIT_BUILD_STATIC
    ${BUILD_SHARED_LIBS}
    CACHE INTERNAL BOOL "")

FetchContent_Declare(
  ${TARGET_WINDOW_KIT}
  GIT_REPOSITORY https://github.com/stdware/qwindowkit
  GIT_TAG 28d474f225fda46e5455e9bc1a4090db3cac0b8a)
FetchContent_MakeAvailable(${TARGET_WINDOW_KIT})

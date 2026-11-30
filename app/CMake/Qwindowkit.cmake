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
  GIT_TAG a5728ca73d3b0d25a622e6f96130a8ec9ac3a875)
FetchContent_MakeAvailable(${TARGET_WINDOW_KIT})

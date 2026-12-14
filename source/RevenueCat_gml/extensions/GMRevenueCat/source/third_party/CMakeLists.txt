cmake_minimum_required(VERSION 3.18)

# Usage requirements the main target links to
add_library(ext_third_party INTERFACE)
set(_EXT_TP_RUNTIME_DLLS "")

# =============================================================================
# iOS: compile against RevenueCat's Objective-C interface (RevenueCat-Swift.h).
# The xcframework is NOT linked or shipped here: a game gets RevenueCat from CocoaPods (the extension's
# <YYIosCocoaPods> injection, pod 'RevenueCat' pinned to the same version). Only the headers / module are needed.
# Get it with tools/mac/fetch_revenuecat_ios.sh (RevenueCat.xcframework.zip from the purchases-ios GitHub release).
# =============================================================================
if(APPLE AND CMAKE_OSX_SYSROOT MATCHES "iphone")
  set(EXT_TP_REVENUECAT_XCFRAMEWORK "${CMAKE_CURRENT_LIST_DIR}/RevenueCat.xcframework"
      CACHE PATH "RevenueCat.xcframework (purchases-ios release asset), used for its headers only")
  if(CMAKE_OSX_SYSROOT MATCHES "simulator")
    set(_rc_slices "ios-arm64_x86_64-simulator;ios-arm64-simulator")
  else()
    set(_rc_slices "ios-arm64")
  endif()
  set(_rc_slice "")
  foreach(_s IN LISTS _rc_slices)
    if(EXISTS "${EXT_TP_REVENUECAT_XCFRAMEWORK}/${_s}/RevenueCat.framework/Headers/RevenueCat-Swift.h")
      set(_rc_slice "${EXT_TP_REVENUECAT_XCFRAMEWORK}/${_s}")
      break()
    endif()
  endforeach()
  if(NOT _rc_slice)
    message(FATAL_ERROR
      "[third_party] RevenueCat.framework not found for ${CMAKE_OSX_SYSROOT}.\n"
      "Searched: ${EXT_TP_REVENUECAT_XCFRAMEWORK}/{${_rc_slices}}/RevenueCat.framework\n"
      "Run tools/mac/fetch_revenuecat_ios.sh, or set EXT_TP_REVENUECAT_XCFRAMEWORK to a RevenueCat.xcframework.")
  endif()
  message(STATUS "[third_party] RevenueCat headers: ${_rc_slice}")
  target_compile_options(ext_third_party INTERFACE "-F${_rc_slice}")
endif()

set(EXT_TP_RUNTIME_DLLS "${_EXT_TP_RUNTIME_DLLS}" PARENT_SCOPE)

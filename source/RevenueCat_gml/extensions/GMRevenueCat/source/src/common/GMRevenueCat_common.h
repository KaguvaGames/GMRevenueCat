// GMRevenueCat: helpers shared by the desktop stubs (src/native) and the iOS implementation (src/ios).
// Include it after the generated header (it uses gm::wire from code_gen/core).
#pragma once

#include <cstdint>
#include <mutex>
#include <string>
#include <utility>

#include "core/GMExtWire.h"

#define GMREVENUECAT_VERSION "1.0.0"

namespace gmrc
{
    // RevenueCatStatus / RevenueCatErrorCode values (the generated enums, as plain ints for the payload structs)
    constexpr std::int32_t kOk = 0;
    constexpr std::int32_t kNotConfigured = -1;
    constexpr std::int32_t kNotSupported = -2;
    constexpr std::int32_t kInvalidArgument = -3;
    constexpr std::int32_t kBusy = -4;
    constexpr std::int32_t kNoActivity = -5;
    constexpr std::int32_t kAlreadyConfigured = -6;
    constexpr std::int32_t kUnknownPackage = -7;
    constexpr std::int32_t kUnknownProduct = -8;
    constexpr std::int32_t kSdkError = -100;
    constexpr std::int32_t kErrorNone = -1;

    // The text revenuecat_get_last_error returns. Written by every call (cleared on success)
    inline std::mutex& last_error_mutex()
    {
        static std::mutex m;
        return m;
    }

    inline std::string& last_error_storage()
    {
        static std::string s;
        return s;
    }

    inline void set_last_error(std::string text)
    {
        std::lock_guard<std::mutex> lock(last_error_mutex());
        last_error_storage() = std::move(text);
    }

    inline std::string last_error()
    {
        std::lock_guard<std::mutex> lock(last_error_mutex());
        return last_error_storage();
    }

    // The five fields every callback result starts with
    inline gm::wire::StructStream make_result(std::int32_t status, std::int32_t error_code, const std::string& message,
                                              const std::string& underlying = std::string())
    {
        gm::wire::StructStream s;
        s.add("success", status == kOk);
        s.add("status", status);
        s.add("error_code", error_code);
        s.add("error_message", message);
        s.add("underlying_message", underlying);
        return s;
    }

    inline gm::wire::StructStream ok_result() { return make_result(kOk, kErrorNone, std::string()); }

    // Records the error and returns a failure result for it (status != Ok, no RevenueCat error code)
    inline gm::wire::StructStream fail_result(std::int32_t status, const std::string& message)
    {
        set_last_error(message);
        return make_result(status, kErrorNone, message);
    }
}

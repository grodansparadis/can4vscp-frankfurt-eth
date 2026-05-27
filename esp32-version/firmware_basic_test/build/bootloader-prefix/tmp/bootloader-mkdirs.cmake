# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/akhe/development/esp/esp-idf/components/bootloader/subproject")
  file(MAKE_DIRECTORY "/home/akhe/development/esp/esp-idf/components/bootloader/subproject")
endif()
file(MAKE_DIRECTORY
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader"
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix"
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/tmp"
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/src/bootloader-stamp"
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/src"
  "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/src/bootloader-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/src/bootloader-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/akhe/development/VSCP/can4vscp-frankfurt-eth/esp32-version/firmware_basic_test/build/bootloader-prefix/src/bootloader-stamp${cfgdir}") # cfgdir has leading slash
endif()

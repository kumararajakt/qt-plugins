cmake_minimum_required(VERSION 3.16)

project(cutefish-qt-plugins)

option(BUILD_PLATFORMTHEME "Build Qt platformtheme plugin" ON)
option(BUILD_WIDGETSTYLE "Build Qt widget style plugin" ON)
option(BUILD_QQC2STYLE "Build Qt Quick Controls 2 style" ON)
option(BUILD_KIRIGAMI "Build KDE Kirigami 6 platform theme plugin" ON)

set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${CMAKE_CURRENT_SOURCE_DIR}/cmake")

if(BUILD_PLATFORMTHEME)
    add_subdirectory(platformtheme)
endif()
if(BUILD_WIDGETSTYLE)
    add_subdirectory(widgetstyle)
endif()
if(BUILD_QQC2STYLE)
    add_subdirectory(qqc2style)
endif()
if(BUILD_KIRIGAMI)
    add_subdirectory(kirigami)
endif()

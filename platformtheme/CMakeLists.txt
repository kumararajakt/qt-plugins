project(platformthemeplugin)

set(CMAKE_AUTOMOC ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(ECM REQUIRED NO_MODULE)
set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR})
set(QT_MAJOR_VERSION 6)
include(KDEInstallDirs6)

find_package(Qt6 REQUIRED COMPONENTS Core Widgets QuickControls2 DBus GuiPrivate)
find_package(KF6 REQUIRED COMPONENTS WindowSystem)
find_package(PkgConfig REQUIRED)
pkg_check_modules(XCB_EWMH REQUIRED IMPORTED_TARGET xcb xcb-ewmh x11)

find_package(dbusmenu-qt6 QUIET)

# qdbusmenubar uses them
remove_definitions(-DQT_NO_SIGNALS_SLOTS_KEYWORDS)

set(SRCS
    main.cpp
    platformtheme.h
    platformtheme.cpp
    hintsettings.h
    hintsettings.cpp
    qdbusmenubar_p.h
    qdbusmenubar.cpp
    x11integration.h
    x11integration.cpp
)

if(dbusmenu-qt6_FOUND)
    list(APPEND SRCS
        systemtrayicon.h
        systemtrayicon.cpp
        statusnotifier/dbustypes.h
        statusnotifier/dbustypes.cpp
        statusnotifier/statusnotifieritem.h
        statusnotifier/statusnotifieritem.cpp
    )
    qt6_add_dbus_interface(SRCS org.kde.StatusNotifierWatcher.xml statusnotifierwatcher_interface)
    qt6_add_dbus_adaptor(SRCS
        statusnotifier/org.kde.StatusNotifierItem.xml
        statusnotifier/statusnotifieritem.h
        StatusNotifierItem
    )
endif()

add_library(cutefishplatformtheme MODULE ${SRCS})

target_compile_definitions(cutefishplatformtheme
    PRIVATE
        "QT_NO_FOREACH"
        "LIB_FM_QT_SONAME=\"${LIB_FM_QT_SONAME}\""
)

if(dbusmenu-qt6_FOUND)
    target_compile_definitions(cutefishplatformtheme PRIVATE CUTEFISH_ENABLE_STATUSNOTIFIER)
endif()

target_link_libraries(cutefishplatformtheme PRIVATE
    Qt6::GuiPrivate
    Qt6::Widgets
    Qt6::QuickControls2
    Qt6::Core
    Qt6::DBus
    KF6::WindowSystem
    PkgConfig::XCB_EWMH
)

if(dbusmenu-qt6_FOUND)
    target_link_libraries(cutefishplatformtheme PRIVATE dbusmenu-qt6)
endif()

install(TARGETS cutefishplatformtheme LIBRARY DESTINATION "${KDE_INSTALL_QTPLUGINDIR}/platformthemes")

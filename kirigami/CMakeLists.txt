project(cutefish-kirigami-style)

set(CMAKE_AUTOMOC ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(ECM REQUIRED NO_MODULE)
set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR})
set(QT_MAJOR_VERSION 6)
include(KDEInstallDirs6)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick)
find_package(KF6 REQUIRED COMPONENTS KirigamiPlatform)

add_library(CutefishKirigami MODULE
    cutefishkirigamiplugin.h
    cutefishkirigamiplugin.cpp
    cutefishplatformtheme.h
    cutefishplatformtheme.cpp
)

set_target_properties(CutefishKirigami PROPERTIES
    OUTPUT_NAME "Cutefish"
    PREFIX ""
)

target_link_libraries(CutefishKirigami PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    KF6::KirigamiPlatform
)

install(TARGETS CutefishKirigami DESTINATION "${KDE_INSTALL_QTPLUGINDIR}/kf6/kirigami/platform")

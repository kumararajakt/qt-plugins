project(cutefish-qqc2-style)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(ECM REQUIRED NO_MODULE)
set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR})
set(QT_MAJOR_VERSION 6)
include(KDEInstallDirs6)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick QuickControls2 QuickTemplates2)

set_source_files_properties(CutefishTheme.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(CutefishStyle
    URI "Cutefish"
    VERSION 6.0
    PLUGIN_TARGET CutefishStyle
    OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/Cutefish"
    IMPORTS
        QtQuick.Controls.Basic
    QML_FILES
        CutefishTheme.qml
        ApplicationWindow.qml
        Button.qml
        CheckBox.qml
        CheckDelegate.qml
        ComboBox.qml
        Dialog.qml
        Frame.qml
        GroupBox.qml
        ItemDelegate.qml
        Menu.qml
        MenuItem.qml
        Page.qml
        Pane.qml
        Popup.qml
        ProgressBar.qml
        RadioButton.qml
        RadioDelegate.qml
        ScrollBar.qml
        Slider.qml
        SpinBox.qml
        Switch.qml
        SwitchDelegate.qml
        TabBar.qml
        TabButton.qml
        TextArea.qml
        TextField.qml
        ToolBar.qml
        ToolButton.qml
        ToolTip.qml
)

target_link_libraries(CutefishStyle PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::QuickTemplates2
)

install(TARGETS CutefishStyle
    LIBRARY DESTINATION "${KDE_INSTALL_QMLDIR}/Cutefish"
    RUNTIME DESTINATION "${KDE_INSTALL_QMLDIR}/Cutefish"
)
install(FILES
    "${CMAKE_CURRENT_BINARY_DIR}/Cutefish/qmldir"
    "${CMAKE_CURRENT_BINARY_DIR}/Cutefish/CutefishStyle.qmltypes"
    DESTINATION "${KDE_INSTALL_QMLDIR}/Cutefish"
)
install(FILES
    CutefishTheme.qml
    ApplicationWindow.qml
    Button.qml
    CheckBox.qml
    CheckDelegate.qml
    ComboBox.qml
    Dialog.qml
    Frame.qml
    GroupBox.qml
    ItemDelegate.qml
    Menu.qml
    MenuItem.qml
    Page.qml
    Pane.qml
    Popup.qml
    ProgressBar.qml
    RadioButton.qml
    RadioDelegate.qml
    ScrollBar.qml
    Slider.qml
    SpinBox.qml
    Switch.qml
    SwitchDelegate.qml
    TabBar.qml
    TabButton.qml
    TextArea.qml
    TextField.qml
    ToolBar.qml
    ToolButton.qml
    ToolTip.qml
    DESTINATION "${KDE_INSTALL_QMLDIR}/Cutefish"
)

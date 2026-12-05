#include "cutefishkirigamiplugin.h"
#include "cutefishplatformtheme.h"

CutefishUnits::CutefishUnits(QObject *parent)
    : Kirigami::Platform::Units(parent)
{
    setcornerRadius(8);
}

CutefishKirigamiPlugin::CutefishKirigamiPlugin(QObject *parent)
    : Kirigami::Platform::PlatformPluginFactory(parent)
{
}

Kirigami::Platform::PlatformTheme *CutefishKirigamiPlugin::createPlatformTheme(QObject *parent)
{
    return new CutefishPlatformTheme(parent);
}

Kirigami::Platform::Units *CutefishKirigamiPlugin::createUnits(QObject *parent)
{
    return new CutefishUnits(parent);
}

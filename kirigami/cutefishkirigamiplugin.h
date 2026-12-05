#ifndef CUTEFISHKIRIGAMIPLUGIN_H
#define CUTEFISHKIRIGAMIPLUGIN_H

#include <Kirigami/Platform/PlatformPluginFactory>
#include <Kirigami/Platform/Units>

class CutefishUnits : public Kirigami::Platform::Units
{
    Q_OBJECT
public:
    explicit CutefishUnits(QObject *parent = nullptr);
};

class CutefishKirigamiPlugin : public Kirigami::Platform::PlatformPluginFactory
{
    Q_OBJECT
    Q_PLUGIN_METADATA(IID PlatformPluginFactory_iid FILE "cutefishkirigami.json")
    Q_INTERFACES(Kirigami::Platform::PlatformPluginFactory)

public:
    explicit CutefishKirigamiPlugin(QObject *parent = nullptr);

    Kirigami::Platform::PlatformTheme *createPlatformTheme(QObject *parent) override;
    Kirigami::Platform::Units *createUnits(QObject *parent) override;
};

#endif // CUTEFISHKIRIGAMIPLUGIN_H

#ifndef CUTEFISHPLATFORMTHEME_H
#define CUTEFISHPLATFORMTHEME_H

#include <Kirigami/Platform/PlatformTheme>

class CutefishPlatformTheme : public Kirigami::Platform::PlatformTheme
{
    Q_OBJECT

public:
    explicit CutefishPlatformTheme(QObject *parent = nullptr);

protected:
    bool event(QEvent *event) override;

private:
    void syncColors();
    void syncFonts();
};

#endif // CUTEFISHPLATFORMTHEME_H

#ifndef PLATFORMTHEME_H
#define PLATFORMTHEME_H

#include <qpa/qplatformtheme.h>
#include "hintsettings.h"
#ifdef CUTEFISH_ENABLE_STATUSNOTIFIER
#include "systemtrayicon.h"
#endif

#include <QHash>
#include <QKeySequence>

class QIconEngine;
class QWindow;
class X11Integration;

class PlatformTheme : public QObject, public QPlatformTheme
{
    Q_OBJECT

public:
    PlatformTheme();
    ~PlatformTheme() override;

    QVariant themeHint(ThemeHint hint) const override;
    const QFont *font(Font type) const override;

    QPlatformMenuBar *createPlatformMenuBar() const override;

#ifdef CUTEFISH_ENABLE_STATUSNOTIFIER
    QPlatformSystemTrayIcon *createPlatformSystemTrayIcon() const override {
        auto trayIcon = new SystemTrayIcon;
        if (trayIcon->isSystemTrayAvailable())
            return trayIcon;
        else {
            delete trayIcon;
            return nullptr;
        }
    }
#endif

private:
    void onFontChanged();
    void onIconThemeChanged();
    void setQtQuickControlsTheme();

private:
    HintsSettings *m_hints;
    QScopedPointer<X11Integration> m_x11Integration;
};

#endif // PLATFORMTHEME_H

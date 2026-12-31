#include "cutefishplatformtheme.h"

#include <QFontDatabase>
#include <QGuiApplication>
#include <QPalette>

CutefishPlatformTheme::CutefishPlatformTheme(QObject *parent)
    : Kirigami::Platform::PlatformTheme(parent)
{
    setSupportsIconColoring(true);
    syncColors();
    syncFonts();

    if (qGuiApp) {
        connect(qGuiApp, &QGuiApplication::paletteChanged, this, &CutefishPlatformTheme::syncColors);
        connect(qGuiApp, &QGuiApplication::fontChanged, this, &CutefishPlatformTheme::syncFonts);
    }
}

bool CutefishPlatformTheme::event(QEvent *event)
{
    if (event->type() == Kirigami::Platform::PlatformThemeEvents::ColorSetChangedEvent::type
        || event->type() == Kirigami::Platform::PlatformThemeEvents::ColorGroupChangedEvent::type) {
        syncColors();
    }
    return Kirigami::Platform::PlatformTheme::event(event);
}

void CutefishPlatformTheme::syncFonts()
{
    if (!qGuiApp)
        return;

    const QFont baseFont = qGuiApp->font();
    setDefaultFont(baseFont);

    QFont small = baseFont;
    if (small.pointSizeF() > 0) {
        small.setPointSizeF(qMax(7.0, small.pointSizeF() - 1.5));
    } else if (small.pixelSize() > 0) {
        small.setPixelSize(qMax(9, small.pixelSize() - 2));
    }
    setSmallFont(small);
    trySetFixedWidthFont(this, QFontDatabase::systemFont(QFontDatabase::FixedFont), 0);
}

void CutefishPlatformTheme::syncColors()
{
    const QPalette pal = qGuiApp ? qGuiApp->palette() : QPalette();
    const bool dark = pal.color(QPalette::Window).lightnessF() < 0.5;
    const QPalette::ColorGroup group = static_cast<QPalette::ColorGroup>(colorGroup());

    QColor bg;
    QColor altBg;
    QColor text = pal.color(group, QPalette::WindowText);
    QColor disabledText = pal.color(QPalette::Disabled, QPalette::WindowText);
    QColor highlight = pal.color(group, QPalette::Highlight);
    QColor highlightedText = pal.color(group, QPalette::HighlightedText);

    switch (colorSet()) {
    case View:
        bg = pal.color(group, QPalette::Base);
        altBg = pal.color(group, QPalette::AlternateBase);
        text = pal.color(group, QPalette::Text);
        disabledText = pal.color(QPalette::Disabled, QPalette::Text);
        break;
    case Button:
        bg = pal.color(group, QPalette::Button);
        altBg = dark ? bg.lighter(115) : bg.darker(105);
        text = pal.color(group, QPalette::ButtonText);
        disabledText = pal.color(QPalette::Disabled, QPalette::ButtonText);
        break;
    case Selection:
        bg = highlight;
        altBg = highlight.darker(110);
        text = highlightedText;
        disabledText = pal.color(QPalette::Disabled, QPalette::HighlightedText);
        break;
    case Tooltip:
        bg = pal.color(group, QPalette::ToolTipBase);
        altBg = bg;
        text = pal.color(group, QPalette::ToolTipText);
        break;
    case Complementary:
        bg = dark ? QColor(QStringLiteral("#1E1E1E")) : QColor(QStringLiteral("#2B2B2B"));
        altBg = QColor(QStringLiteral("#353535"));
        text = QColor(QStringLiteral("#F5F5F5"));
        disabledText = QColor(QStringLiteral("#8E8E93"));
        break;
    case Header:
    case Window:
    default:
        bg = pal.color(group, QPalette::Window);
        altBg = dark ? bg.lighter(110) : bg.darker(104);
        break;
    }

    QColor hover = highlight;
    hover.setAlphaF(0.16);
    QColor focus = highlight;

    setBackgroundColor(bg);
    setAlternateBackgroundColor(altBg);
    setTextColor(text);
    setDisabledTextColor(disabledText);
    setHighlightColor(highlight);
    setHighlightedTextColor(highlightedText);
    setFocusColor(focus);
    setHoverColor(hover);
    setLinkColor(pal.color(group, QPalette::Link));
    setVisitedLinkColor(pal.color(group, QPalette::LinkVisited));
    setActiveTextColor(highlight);
    setActiveBackgroundColor(hover);
    setNegativeTextColor(QColor(dark ? QStringLiteral("#FF453A") : QStringLiteral("#FF3B30")));
    setNegativeBackgroundColor(QColor(255, 59, 48, 36));
    setNeutralTextColor(QColor(dark ? QStringLiteral("#FF9F0A") : QStringLiteral("#FF9500")));
    setNeutralBackgroundColor(QColor(255, 149, 0, 36));
    setPositiveTextColor(QColor(dark ? QStringLiteral("#30D158") : QStringLiteral("#34C759")));
    setPositiveBackgroundColor(QColor(52, 199, 89, 36));
    trySetFrameContrast(this, dark ? 0.14 : 0.10, 0);
}

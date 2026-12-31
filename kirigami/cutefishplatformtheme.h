#ifndef CUTEFISHPLATFORMTHEME_H
#define CUTEFISHPLATFORMTHEME_H

#include <Kirigami/Platform/PlatformTheme>
#include <QFont>

class CutefishPlatformTheme : public Kirigami::Platform::PlatformTheme
{
    Q_OBJECT

public:
    explicit CutefishPlatformTheme(QObject *parent = nullptr);

protected:
    bool event(QEvent *event) override;

private:
    template <typename T>
    static auto trySetFixedWidthFont(T *self, const QFont &font, int)
        -> decltype(self->setFixedWidthFont(font), void())
    {
        self->setFixedWidthFont(font);
    }
    template <typename T>
    static void trySetFixedWidthFont(T *, const QFont &, long)
    {
    }

    template <typename T>
    static auto trySetFrameContrast(T *self, qreal contrast, int)
        -> decltype(self->setFrameContrast(contrast), void())
    {
        self->setFrameContrast(contrast);
    }
    template <typename T>
    static void trySetFrameContrast(T *, qreal, long)
    {
    }

    void syncColors();
    void syncFonts();
};

#endif // CUTEFISHPLATFORMTHEME_H

#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include "CSpiret.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    CSpiret spiret;
    engine.rootContext()->setContextProperty("spiret", &spiret);

    engine.load(QUrl(QStringLiteral("qrc:/main.qml")));
    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}

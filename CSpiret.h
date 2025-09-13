#include <QObject>
#include <QString>
#include <QDebug>
#include <QTimer>
#include <QColor>

class CSpiret : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QColor backgroundColor READ backgroundColor WRITE setBackgroundColor NOTIFY backgroundColorChanged)

public:
    explicit CSpiret(QObject *parent = nullptr) : QObject(parent), counter(1), m_backgroundColor("#ffffff") {
        // Initialize the timer
        connect(&timer, &QTimer::timeout, this, &CSpiret::updateTextField);
        timer.start(3000); // 3 seconds interval

        connect(&timer, &QTimer::timeout, this, [this](){
            static int i = 0;
            emit dysignal(QString("%1").arg(i++));
        });
    }

    Q_INVOKABLE void OnMsg(const QString &message) {
        qDebug() << "Received message from QML:" << message;
    }

    QColor backgroundColor() const {
        return m_backgroundColor;
    }

    Q_INVOKABLE void setBackgroundColor(const QColor &color) { // Mark as Q_INVOKABLE
        if (m_backgroundColor != color) {
            m_backgroundColor = color;
            emit backgroundColorChanged();
        }
    }

signals:
    void textFieldUpdated(const QString &newText); // Signal to update TextField in QML
    void dysignal(const QString &dyMsg);
    void backgroundColorChanged();

private slots:
    void updateTextField() {
        emit textFieldUpdated(QString::number(counter++)); // Emit the updated value
    }

private:
    QTimer timer; // Timer for periodic updates
    int counter;  // Counter to increment the value
    QColor m_backgroundColor;
};

import QtQuick.Layouts 1.12
import QtQuick 2.12
import QtQuick.Controls 2.12

RowLayout {
    spacing: 10
    Rectangle {
        width: 50; height: 50; color: "red"
        Layout.alignment: Qt.AlignLeft
    }
    Rectangle {
        width: 50; height: 50; color: "green"
//        Layout.alignment: Qt.AlignHCenter
    }
    Rectangle {
        width: 50; height: 50; color: "blue"
        Layout.alignment: Qt.AlignRight
    }
}

import QtQuick 2.12
import QtQuick.Controls 2.12

Rectangle {
//        anchors.fill: parent
        color: "#f5f5f5" // 背景颜色

        Column {
            anchors.centerIn: parent
            spacing: 20

            Text {
                text: "请输入内容："
                font.pixelSize: 18
                color: "#333333"
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }

            TextField {
                id: inputField
                placeholderText: "在此输入..."
                width: 300
                height: 40
                font.pixelSize: 16
                background: Rectangle {
                    color: "#ffffff"
                    border.color: "#cccccc"
                    radius: 5
                }
            }

            Rectangle {
                id: dynamicRect
                width: 300
                height: 200
                color: spiret.backgroundColor // Bind to CSpiret's backgroundColor property
                radius: 10
                border.color: "#cccccc"
                border.width: 2
            }

            Rectangle {
                width: 400
                height: 300
                color: "#110044"

                Rectangle {

                    anchors.fill: parent
                    color: "#FFFF00"
                    anchors.margins: 20

                    Button {
                        text: "change color"
                        onClicked: {
                            dynamicRect.color = "#FF2244"
                        }
                    }
                }
            }

            Button {
                text: "更改颜色"
                width: 100
                height: 40
                font.pixelSize: 16
                background: Rectangle {
                    color: "#4CAF50" // 按钮背景色
                    radius: 5
                }
                contentItem: Text {
                    text: qsTr("更改颜色")
                    color: "#ffffff"
                    font.pixelSize: 16
                    anchors.centerIn: parent
                }
                onClicked: {
                    dynamicRect.color = "#FF00FF"
//                    spiret.setBackgroundColor("lightblue"); // Change the background color dynamically
                }
            }
        }
    }

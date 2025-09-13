import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12

Rectangle {
    width: 400
    height: 300
    color: "#f5f5f5" // Background color

    Column {
        anchors.fill: parent
        spacing: 10

        // Navigation Buttons
        Row {
            spacing: 2
//            anchors.horizontalCenter: parent.horizontalCenter
            anchors.left: parent.left

            Button {
                text: "User 1"
                onClicked: stackView.currentIndex = 0 // Switch to User 1
            }
            Button {
                text: "User 2"
                onClicked: stackView.currentIndex = 1 // Switch to User 2
            }
            Button {
                text: "User 3"
                onClicked: stackView.currentIndex = 2 // Switch to User 3
            }
        }

        // StackLayout to display user information
        StackLayout {
            id: stackView
            anchors.fill: parent
            anchors.topMargin: 50

            // User 1 Information
            Rectangle {
                color: "#ffffff"
                border.color: "#cccccc"
                border.width: 1
                anchors.fill: parent

                Column {
                    anchors.centerIn: parent
                    spacing: 10

                    Text {
                        text: "Name: Alice"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Age: 25"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Email: alice@example.com"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                }
            }

            // User 2 Information
            Rectangle {
                color: "#ffffff"
                border.color: "#cccccc"
                border.width: 1
                anchors.fill: parent

                Column {
                    anchors.centerIn: parent
                    spacing: 10

                    Text {
                        text: "Name: Bob"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Age: 30"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Email: bob@example.com"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                }
            }

            // User 3 Information
            Rectangle
            {
//                Layout.padding: 8
            Rectangle {
                color: "#ffffff"
                border.color: "#cccccc"
                border.width: 1
                anchors.fill: parent

                Column {
                    anchors.centerIn: parent
                    spacing: 10

                    Text {
                        text: "Name: Charlie"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Age: 26"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                    Text {
                        text: "Email: charlie@example.com"
                        font.pixelSize: 16
                        color: "#333333"
                    }
                }
            }
            }
        }
    }
}

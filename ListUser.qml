import QtQuick 2.12
import QtQuick.Controls 2.12

Rectangle {
    width: 400
    height: 300
    color: "#f5f5f5" // Background color

    ListView {
        id: userList
        width: parent.width
        height: parent.height - 60 // Adjust height to leave space for buttons
        anchors.top: parent.top
        spacing: 10
        model: userModel

        delegate: Rectangle {
            width: parent.width
            height: 50
            color: index % 2 === 0 ? "#ffffff" : "#eeeeee" // Alternate row colors
            border.color: "#cccccc"
            border.width: 1

            Row {
                spacing: 10
                anchors.fill: parent
                anchors.margins: 10

                Column {
                    spacing: 2
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width - 100 // Leave space for the button
                    Text {
                        text: name
                        font.pixelSize: 16
                        color: "#333333"
                    }

                    Text {
                        text: "(" + age + " years old)"
                        font.pixelSize: 14
                        color: "#666666"
                    }
                }

                Button {
                    text: "Delete"
                    width: 80
                    height: 30
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        // Remove the current item from the model
                        userModel.remove(index);
                    }
                }
            }
        }
    }

    ListModel {
        id: userModel
        ListElement { name: "Alice"; age: 25 }
        ListElement { name: "Bob"; age: 30 }
        ListElement { name: "Charlie"; age: 22 }
    }

    Rectangle {
        id: buttonContainer
        width: parent.width
        height: 50
        anchors.bottom: parent.bottom
        color: "#e0e0e0" // Background color for the button container

        Row {
            anchors.centerIn: parent
            spacing: 10

            Button {
                text: "Add"
                onClicked: {
                    // Add a new item to the model
                    userModel.append({ name: "New User", age: Math.floor(Math.random() * 50) + 20 });
                }
            }

            Button {
                text: "Remove Last"
                onClicked: {
                    // Remove the last item from the model if it exists
                    if (userModel.count > 0) {
                        userModel.remove(userModel.count - 1);
                    }
                }
            }
        }
    }
}

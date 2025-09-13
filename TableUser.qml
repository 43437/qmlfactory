import QtQuick 2.12
import QtQuick.Controls 2.12

Rectangle {
    width: 600
    height: 400
    color: "#f5f5f5" // Background color

    Column {
        anchors.fill: parent

        // Custom Header Row
        Row {
            width: parent.width
            height: 40
            spacing: 2
            Rectangle {
                width: 200
                height: parent.height
                color: "#4CAF50" // Header background color
                Text {
                    anchors.centerIn: parent
                    text: "Name" // Column header for Name
                    font.pixelSize: 16
                    color: "#ffffff"
                }
            }
            Rectangle {
                width: 100
                height: parent.height
                color: "#4CAF50"
                Text {
                    anchors.centerIn: parent
                    text: "Age" // Column header for Age
                    font.pixelSize: 16
                    color: "#ffffff"
                }
            }
            Rectangle {
                width: 300
                height: parent.height
                color: "#4CAF50"
                Text {
                    anchors.centerIn: parent
                    text: "Email" // Column header for Email
                    font.pixelSize: 16
                    color: "#ffffff"
                }
            }
        }

        // TableView for Data
        TableView {
            id: userTable
            width: parent.width
            height: parent.height - 40 // Adjust height to leave space for the header
            clip: true // Ensure content stays within bounds

            model: ListModel {
                ListElement { name: "Alice"; age: 25; email: "alice@example.com" }
                ListElement { name: "Bob"; age: 30; email: "bob@example.com" }
                ListElement { name: "Charlie"; age: 22; email: "charlie@example.com" }
                ListElement { name: "Alice"; age: 25; email: "alice@example.com" }
                ListElement { name: "Bob"; age: 30; email: "bob@example.com" }
                ListElement { name: "Charlie"; age: 22; email: "charlie@example.com" }
                ListElement { name: "Alice"; age: 25; email: "alice@example.com" }
                ListElement { name: "Bob"; age: 30; email: "bob@example.com" }
                ListElement { name: "Charlie"; age: 22; email: "charlie@example.com" }
                ListElement { name: "Alice"; age: 25; email: "alice@example.com" }
                ListElement { name: "Bob"; age: 30; email: "bob@example.com" }
                ListElement { name: "Charlie"; age: 22; email: "charlie@example.com" }
            }

            columnSpacing: 2
            rowSpacing: 2

            // Define columns using roles in the model
            delegate: Row {
                width: userTable.width
                height: 40

                Rectangle {
                    width: 200
                    height: parent.height
                    color: index % 2 === 0 ? "#ffffff" : "#eeeeee" // Alternate row colors
                    border.color: "#cccccc"
                    Text {
                        anchors.centerIn: parent
                        text: model.name // Display the name
                        font.pixelSize: 14
                        color: "#333333"
                    }
                }

                Rectangle {
                    width: 100
                    height: parent.height
                    color: index % 2 === 0 ? "#ffffff" : "#eeeeee"
                    border.color: "#cccccc"
                    Text {
                        anchors.centerIn: parent
                        text: model.age // Display the age
                        font.pixelSize: 14
                        color: "#333333"
                    }
                }

                Rectangle {
                    width: 300
                    height: parent.height
                    color: index % 2 === 0 ? "#ffffff" : "#eeeeee"
                    border.color: "#cccccc"
                    Text {
                        anchors.centerIn: parent
                        text: model.email // Display the email
                        font.pixelSize: 14
                        color: "#333333"
                    }
                }
            }
        }
    }
}

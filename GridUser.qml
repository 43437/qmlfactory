import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12

Rectangle {
    width: 400
    height: 400
    color: "#f5f5f5" // Background color

    GridLayout {
        id: userForm
        anchors.centerIn: parent
        columns: 2
        rowSpacing: 10
        columnSpacing: 10

        // Name Field
        Label {
            text: "Name:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: nameField
            placeholderText: "Enter your name"
            font.pixelSize: 14
        }

        // Age Field
        Label {
            text: "Age:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: ageField
            placeholderText: "Enter your age"
            font.pixelSize: 14
            inputMethodHints: Qt.ImhDigitsOnly // Restrict input to digits
        }

        // Account Field
        Label {
            text: "Account:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: accountField
            placeholderText: "Enter your account"
            font.pixelSize: 14
        }

        // Password Field
        Label {
            text: "Password:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: passwordField
            placeholderText: "Enter your password"
            echoMode: TextInput.Password // Hide password input
            font.pixelSize: 14
        }

        // Address Field
        Label {
            text: "Address:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: addressField
            placeholderText: "Enter your address"
            font.pixelSize: 14
        }

        // Contact Field
        Label {
            text: "Contact:"
            font.pixelSize: 14
            horizontalAlignment: Text.AlignRight
        }
        TextField {
            id: contactField
            placeholderText: "Enter your contact"
            font.pixelSize: 14
            inputMethodHints: Qt.ImhPhoneNumbersOnly // Restrict input to phone numbers
        }

        // Submit Button
        Button {
            id: submitButton
            text: "Submit"
            Layout.columnSpan: 2 // Span across both columns
            Layout.alignment: Qt.AlignHCenter
            onClicked: {
                console.log("Name:", nameField.text)
                console.log("Age:", ageField.text)
                console.log("Account:", accountField.text)
                console.log("Password:", passwordField.text)
                console.log("Address:", addressField.text)
                console.log("Contact:", contactField.text)
            }
        }
    }
}

import QtQuick 2.12
import QtQuick.Controls 2.12

Rectangle {
    width: 400
    height: 300
    color: "#f5f5f5" // Background color

    Rectangle {
        id: animatedRect
        width: 100
        height: 100
        color: "blue"
        radius: 10
        anchors.verticalCenter: parent.verticalCenter

        // Combined Animation
        SequentialAnimation {
            id: combinedAnimation
            loops: Animation.Infinite // Infinite loop
            running: animatedRect.visible

            // First Animation: Move horizontally
            PropertyAnimation {
                target: animatedRect
                property: "x"
                from: 0
                to: parent.width - animatedRect.width
                duration: 2000 // 2 seconds
            }

            // Second Animation: Change color
            ColorAnimation {
                target: animatedRect
                property: "color"
                from: "blue"
                to: "green"
                duration: 1000 // 1 second
            }

            // Third Animation: Resize
            ParallelAnimation {
                NumberAnimation {
                    target: animatedRect
                    property: "width"
                    from: 100
                    to: 200
                    duration: 1500 // 1.5 seconds
                }
                NumberAnimation {
                    target: animatedRect
                    property: "height"
                    from: 100
                    to: 50
                    duration: 1500 // 1.5 seconds
                }
            }

            // Fourth Animation: Move back to the starting position
            PropertyAnimation {
                target: animatedRect
                property: "x"
                from: parent.width - animatedRect.width
                to: 0
                duration: 2000 // 2 seconds
            }
        }

        Component.onCompleted: {
            // Start the combined animation after the component is initialized
            combinedAnimation.start();
        }

        Component.onDestruction: {
            console.log("Animate component is being destroyed, stopping animation...");
            combinedAnimation.stop(); // 显式停止动画
        }
    }

    // Add a Slider to control the width of the animatedRect
    Slider {
        id: widthSlider
        width: parent.width - 40
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        from: 50
        to: 300
        value: animatedRect.width // Bind the slider value to the rectangle's width
        onValueChanged: {
            animatedRect.width = value; // Update the rectangle's width dynamically
        }
    }
}

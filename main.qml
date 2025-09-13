import QtQuick 2.12
import QtQuick.Controls 2.12

ApplicationWindow {
    id: appWindow
    visible: true
    width: 800
    height: 450
    title: "美化后的输入界面"

    // 1. 定义所有可切换的组件标识列表
    property var componentList: ["BaseCtr", "ListUser", "Animate", "TableUser", "GridUser", "RowLayoutUser", "StackUser"]
    // 2. 当前显示的组件在列表中的索引
    property int currentIndex: 0
    // 3. 当前组件标识，由索引决定
    property string currentComponent: componentList[currentIndex]
    property var currentObject: null

    function createDynamicComponent() {
        if (currentObject) {
            currentObject.destroy();
            currentObject = null;
        }
        var componentUrl = currentComponent + ".qml"; // 直接拼接.qml后缀
        var component = Qt.createComponent(componentUrl);
        if (component.status === Component.Ready) {
            currentObject = component.createObject(container); // 注意：父项是container
            if (currentObject) {
                currentObject.anchors.fill = container;
            }
        } else {
            console.error("Error loading component:", component.errorString());
        }
    }

    Component.onCompleted: createDynamicComponent()
    onCurrentComponentChanged: createDynamicComponent()

    Column {
        id: mainLayout
        anchors.fill: parent
        spacing: 10

        Item {
            id: container
            width: parent.width
            height: parent.height - switchButton.height - parent.spacing
        }

        Button {
            id: switchButton
            text: "切换组件 (" + (currentIndex + 1) + "/" + componentList.length + ")" // 显示当前序号和总数
            width: 150
            height: 40
            anchors.horizontalCenter: parent.horizontalCenter

            onClicked: {
                // 4. 核心：索引循环增加，取模实现循环
                currentIndex = (currentIndex + 1) % componentList.length;
                // currentComponent 会自动更新，进而触发 onCurrentComponentChanged
            }
        }
    }
}

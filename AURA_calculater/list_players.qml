import QtQuick
import QtQuick.Controls

Page {
    id:list
    background: Rectangle { Image {
                id: back
                source: "images/artistic-blurry-colorful-wallpaper-background.jpg"
                width: parent.width *1
                height: parent.height*1
            } }


    Item {
        id: colorManager1
        property var colors: ["#006ed5", "#d9800d", "#006ed5"]

        function change_color(index,color){
            let tmp = colors.slice()
            tmp[index]=color
            colors=tmp

        }

    }


    Text {
        id: name
        color: "#ffffff"
        text:"you are "+backend.player_name+" : "+backend.aura
        font.family: "Castellar"
        font.bold: true
        font.pointSize: 25
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.05

    }


    Rectangle{
        width: parent.width *0.7
        height: parent.height*0.7
        color: "#800d5ed1"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: parent.height*0.1
        radius: 20
    Column {
        spacing: 10
        anchors.centerIn: parent
        width: parent.width *0.9
        height: parent.height*0.9


        Repeater {
            model: backend.players.split("\n") // كيدير لوب قد عدد اللاعبين

            delegate: Text {
                // ما تخليش الواحد يصوت على راسو
                visible:modelData.trim()!== ""
                text: modelData
                font.family: "Arial Rounded MT"
                font.pointSize: 15

            }
        }
    }
}


    Rectangle{
            id:back_button
            width: parent.width *0.05
            height: parent.height*0.05
            //color: "black"
            radius:10
            clip: true

            Text {
                id: back_txt
                text: qsTr("back")
                font.family: "Stencil"
                font.pointSize: 15
                anchors.centerIn: parent
            }
            gradient: Gradient {
                GradientStop {
                    position: 0.69;
                    color: colorManager1.colors[1];
                    Behavior on color {
                        ColorAnimation { duration: 200 }
                    }
                }
                GradientStop {
                    position: 1.00;
                    color: "#ffffff";
                }
            }
            x:parent.width*0.01
            y:parent.height*0.01
            MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true

                    onEntered: {
                        colorManager1.change_color(1,"#ff3d00")

                    }
                    onExited: {
                        colorManager1.change_color(1,"#d9800d")

                    }

                    onPressed: {
                        colorManager1.change_color(1,"#ff0000")

                    }
                    onReleased:{
                        colorManager1.change_color(1,"#d9800d")
                        list.StackView.view.pop()
                    }
                }

        }

}

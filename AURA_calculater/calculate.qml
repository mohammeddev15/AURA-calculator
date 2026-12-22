import QtQuick
import QtQuick.Controls

Page {
    id:calculate1
    background: Rectangle { Image {
                id: back
                source: "images/artistic-blurry-colorful-wallpaper-background.jpg"
                width: parent.width *1
                height: parent.height*1
            } }

    Text {
        id: aura1
        color: "#ffffff"
        text: backend.chat+" AURA"
        font.family: "Castellar"
        font.pointSize: 20
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.02

    }





    Text {
        id: aura2
        color: "#ffffff"
        text: backend.aura+" AURA"
        font.family: "Castellar"
        font.bold: true
        font.pointSize: 50
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.15

    }


    TextArea {
        id:story
        height: parent.height*0.6
        width:parent.width*0.8
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: parent.height*0.13
        background: Rectangle {
                radius: 20
                color: "#800d5ed1"
        }
    }



    BusyIndicator {
        id:laod
        running: false
        visible: running && backend.loading === 0
        anchors.centerIn: parent
        width: parent.width*0.1
        height: parent.height*0.1


    }

    Item {
        id: colorManager1
        property var colors: ["#006ed5", "#d9800d", "#006ed5"]

        function change_color(index,color){
            let tmp = colors.slice()
            tmp[index]=color
            colors=tmp

        }

    }

    Rectangle{
        id:send
        width: parent.width *0.40
        height: parent.height*0.05
        //color: "black"
        radius:10
        clip: true

        Text {
            id: text1
            text: qsTr("send...")
            font.family: "Stencil"
            font.pointSize: 15
            anchors.centerIn: parent
        }
        gradient: Gradient {
            GradientStop {
                position: 0.69;
                color: colorManager1.colors[0];
                Behavior on color {
                    ColorAnimation { duration: 200 }
                }
            }
            GradientStop {
                position: 1.00;
                color: "#ffffff";
            }
        }
        x:parent.width*0.3
        y:parent.height*0.9
        MouseArea {
                anchors.fill: parent
                hoverEnabled: true

                onEntered: {
                    colorManager1.change_color(0,"#001e78")

                }
                onExited: {
                    colorManager1.change_color(0,"#006ed5")

                }

                onPressed: {
                    colorManager1.change_color(0,"#000c48")

                }
                onReleased:{
                    colorManager1.change_color(0,"#006ed5")
                    backend.chatai(story.text)
                    laod.running="true"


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
                        calculate1.StackView.view.pop()
                    }
                }

        }
}

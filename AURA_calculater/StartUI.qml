import QtQuick
import QtQuick.Controls

Page {
    id : startui
    background: Rectangle { Image {
            id: back
            source: "images/artistic-blurry-colorful-wallpaper-background.jpg"
            width: parent.width *1
            height: parent.height*1
        } }

    //start code javascript

    property string playerName: backend.player_name
    property int error : backend.error
    function isItFirstStart(){
        if(!playerName||error===1){
            startui.StackView.view.push("first_start.qml")
        }
    }

    StackView.onActivated: {
            isItFirstStart()
        }

    //end code javascript


    Text {
        id: name
        color: "#ffffff"
        text:"Hello "+backend.full_name+" !!!"
        font.family: "Castellar"
        font.bold: true
        font.pointSize: 25
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.05

    }


    Text {
        id: aura
        color: "#ffffff"
        text:backend.aura+ " AURA"
        font.family: "Castellar"
        font.bold: true
        font.pointSize: 50
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.20

    }


    Item {
        id: colorManager
        property var colors: ["#006ed5", "#006ed5", "#006ed5"]

        function change_color(index,color){
            let tmp = colors.slice()
            tmp[index]=color
            colors=tmp

        }

    }




    Rectangle{
        id:myBox1
        width: parent.width *0.40
        height: parent.height*0.1
        //color: "black"
        radius:10
        clip: true

        Text {
            id: text1
            text: qsTr("the list of palers")
            font.family: "Stencil"
            font.pointSize: 15
            anchors.centerIn: parent
        }
        gradient: Gradient {
            GradientStop {
                position: 0.69;
                color: colorManager.colors[0];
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
        y:parent.height*0.4
        MouseArea {
                anchors.fill: parent
                hoverEnabled: true

                onEntered: {
                    colorManager.change_color(0,"#001e78")

                }
                onExited: {
                    colorManager.change_color(0,"#006ed5")

                }

                onPressed: {
                    colorManager.change_color(0,"#000c48")

                }
                onReleased:{
                    colorManager.change_color(0,"#006ed5")
                    backend.show_list()
                    startui.StackView.view.push("list_players.qml")
                }
            }


    }



    Rectangle{
        id:myBox2
        width: parent.width *0.40
        height: parent.height*0.1
        color: "black"
        radius:10
        clip: true

        Text {
            id: text2
            text: qsTr("the calculater")
            font.family: "Stencil"
            font.pointSize: 15
            anchors.centerIn: parent
        }
        gradient: Gradient {
            GradientStop {
                position: 0.69;
                color: colorManager.colors[1];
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
        y:parent.height*0.6
        MouseArea {
                anchors.fill: parent
                hoverEnabled: true // هادي ضروري باش يخدم onEntered و onExited

                onEntered: {
                    colorManager.change_color(1,"#001e78")

                }
                onExited: {
                    colorManager.change_color(1,"#006ed5")

                }

                onPressed: {
                    colorManager.change_color(1,"#000c48")

                }
                onReleased:{
                    startui.StackView.view.push("calculate.qml")
                }
            }

    }




    Rectangle{
        id:myBox3
        width: parent.width *0.40
        height: parent.height*0.1
        color: "black"
        radius:10
        clip: true

        Text {
            id: text3
            text: qsTr("about")
            font.family: "Stencil"
            font.pointSize: 15
            anchors.centerIn: parent
        }
        gradient: Gradient {
            GradientStop {
                position: 0.69;
                color: colorManager.colors[2];
                Behavior on color {
                    ColorAnimation { duration: 200 }
                }
            }
            GradientStop {
                position: 1.00;
                color: "#ffffff";
            }
        }
        x:parent.width*0.30
        y:parent.height*0.8
        MouseArea {
                anchors.fill: parent
                hoverEnabled: true // هادي ضروري باش يخدم onEntered و onExited

                onEntered: {
                    colorManager.change_color(2,"#001e78")

                }
                onExited: {
                    colorManager.change_color(2,"#006ed5")

                }

                onPressed: {
                    colorManager.change_color(2,"#000c48")

                }
                onReleased:{
                    startui.StackView.view.push("about.qml")
                }
            }

    }
}

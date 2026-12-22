import QtQuick
import QtQuick.Controls

Page {
    id: first_start1
    background: Rectangle { Image {
            id: back
            source: "images/artistic-blurry-colorful-wallpaper-background.jpg"
            width: parent.width *1
            height: parent.height*1
        } }

    Text {
        id: error_message
        color: "#ff0000"
        visible: backend.error===1
        text: qsTr("تعذر إرسال بياناتك بسبب مشكلة في اتصالك بالإنترنت، وقد سُمح لك بالدخول في المرة الأولى\nلأنها كانت تجربة أولى. المرجو التحقق من اتصالك بالإنترنت وإعادة إدخال بياناتك.\nYour data could not be sent due to an issue with your internet connection. You were allowed to enter the first time\nbecause it was your first trial. Please check your internet connection and re-enter your data.")
        font.family: "Franklin Gothic"
        font.bold: true
        font.pointSize: 12
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.10

    }

    Text {
        id: title1
        color: "#ffffff"
        text: qsTr("loug in")
        font.family: "Stencil"
        font.pointSize: 30
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 20
    }

    Text {
        id: title2
        color: "#ffffff"
        text: qsTr("your full name")
        font.family: "Stencil"
        font.pointSize: 15
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.25

    }
    TextField{
                id:fullName
                width: parent.width *0.7
                height: parent.height*0.1
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: parent.height*0.35
                font.family: "Impact"
                font.pointSize: 15
                background: Rectangle {
                        radius: 20
                        color: "white"
                        border.color: "#999999"
                    }
            }

    Text {
        id: title3
        color: "#ffffff"
        text: qsTr("your user name")
        font.family: "Stencil"
        font.pointSize: 15
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: parent.height*0.55
    }

    TextField{
                id:userName
                width: parent.width *0.7
                height: parent.height*0.1
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.topMargin: parent.height*0.65
                font.family: "Impact"
                font.pointSize: 15
                background: Rectangle {
                        radius: 20
                        color: "white"
                        border.color: "#999999"
                    }
            }

    BusyIndicator {
        id:laod1
        running: false
        visible: running && backend.loading === 0
        anchors.centerIn: parent
        width: parent.width*0.1
        height: parent.height*0.1


    }


    Item {
            id: colorManager2
            property var colors: ["#006ed5", "#d9800d", "#006ed5"]

            function change_color(index,color){
                let tmp = colors.slice()
                tmp[index]=color
                colors=tmp

            }

        }


    Rectangle{
        id:myBox
        width: parent.width *0.20
        height: parent.height*0.1
        color: "black"
        radius:10
        clip: true
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
        Text {
            id: text3
            text: qsTr("loug in")
            font.family: "Stencil"
            font.pointSize: 15
            anchors.centerIn: parent
        }
        gradient: Gradient {
            GradientStop {
                position: 0.69;
                color: colorManager2.colors[0];
            }
            GradientStop {
                position: 1.00;
                color: "#ffffff";
            }
        }
        MouseArea {
                anchors.fill: parent
                hoverEnabled: true // هادي ضروري باش يخدم onEntered و onExited

                onEntered: {
                    colorManager2.change_color(0,"#001e78")

                }
                onExited: {
                    colorManager2.change_color(0,"#006ed5")

                }

                onPressed: {
                    colorManager2.change_color(0,"#000c48")

                }
                onReleased:{
                    backend.lougIn(userName.text,fullName.text)
                    //first_start1.StackView.view.pop()
                    laod1.running="true"
                    colorManager2.change_color(0,"#006ed5")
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
                visible:backend.loading === 1
                Text {
                    id: back_txt
                    text: qsTr("")
                    font.family: "Stencil"
                    font.pointSize: 15
                    anchors.centerIn: parent
                }
                gradient: Gradient {
                    GradientStop {
                        position: 0.69;
                        color: colorManager2.colors[1];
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
                            colorManager2.change_color(1,"#ff3d00")

                        }
                        onExited: {
                            colorManager2.change_color(1,"#d9800d")

                        }

                        onPressed: {
                            colorManager2.change_color(1,"#ff0000")

                        }
                        onReleased:{
                            colorManager2.change_color(1,"#d9800d")
                            first_start1.StackView.view.pop()
                        }
                    }

            }

}

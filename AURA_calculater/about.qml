import QtQuick

import QtQuick.Controls
Page{
    id: about1
    background: Rectangle { Image {
                id: back
                source: "images/artistic-blurry-colorful-wallpaper-background.jpg"
                width: parent.width *1
                height: parent.height*1
            } }

    title: qsTr("ٌRules")

    Text {
        id: title

        color: "#a37afb"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.topMargin: 5
        text: qsTr("About")
        font.family: "Arial Rounded MT"
        font.pointSize: 35

    }


    Rectangle {
        //width: myText.width + 20
        //height: myText.height + 10
        color: "#0883dbd1" // هذا هو لون الخلفية
        radius: 5
        width: parent.width * 0.9
        height: parent.height * 0.8
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottomMargin: 20
        clip: true // ضروري

        Flickable {
            id: flick
            anchors.fill: parent
            anchors.margins: 10
            contentWidth: width // هادي كتمنع السكرول الأفقي
            contentHeight: myText.implicitHeight
            ScrollBar.vertical: ScrollBar {}

            Text {
                id: myText
                width: flick.width*0.90 // عرض النص هو عرض المنطقة
                anchors.horizontalCenter: parent.horizontalCenter
                text: "ABOUT AURA\nYour reputation, measured.\n\nAura is a social ranking game that turns everyday moments into a measurable reputation. Describe something you did, and Aura evaluates the moment and decides how much aura you gained or lost.\n\nEvery action has consequences. A confident, clever, or unforgettable moment can raise your aura and push your rank higher. An embarrassing, fake, or poorly judged moment can send it falling.\n\nTHE EXPERIENCE\n\nAura does not judge your words alone. It considers the situation itself, the place, the people around you, their reaction, and what happened afterwards. Honest moments are rewarded, while exaggeration and attempts to cheat the system are punished.\n\nYour aura also changes how the app presents you. As your score rises or falls, your rank and personality image change with it. Compete with your friends, climb the leaderboard, and discover where you stand among players around the world.\n\nTECHNOLOGY\n\nAura was built with Qt Quick and QML for a fluid and responsive interface, while C++ handles the core logic and network communication.\n\nThe evaluation system uses artificial intelligence through multiple providers, including Groq, Cerebras, and Mistral, with automatic fallback to keep the experience available when one service cannot respond.\n\nFirebase Realtime Database powers the player leaderboard, while QSettings stores essential profile data locally on the device, allowing your aura to remain visible even without an internet connection.\n\nTHE DEVELOPER\n\nAura was designed and developed by Mohammed Amine Taqbilte, a C++ / Qt / QML developer focused on building interactive applications that combine polished interfaces, real-time data, and artificial intelligence.\n\nCONTACT\n\nFor feedback, suggestions, or collaboration opportunities, contact the developer at:\n\nmohamedprogrammer783@gmail.com\n\nVersion 1.0"
                color: "#ffffff"
                wrapMode: Text.WrapAtWordBoundaryOrAnywhere
            }
        }
    }

    Button {
            id:btn0
            width: parent.width *0.1
            height: parent.height*0.05
            x:parent.width*0.01
            //y:parent.height*0.25
            text: "back"


            onClicked: about1.StackView.view.pop()
            background: Rectangle {
                    color: "red" // هذا هو لون الزر
                    radius: 10
                    border.color: "red"
                }

                contentItem: Text {
                    text: parent.text
                    color: "black" // هذا لون الكتابة
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
        }

}

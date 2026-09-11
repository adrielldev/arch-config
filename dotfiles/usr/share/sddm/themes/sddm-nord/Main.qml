import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "Components"

Item {
    id: root

    property color mainColor:      config.MainColor      != "" ? config.MainColor      : "#d8dee9"
    property color accentColor:    config.AccentColor    != "" ? config.AccentColor    : "#88c0d0"
    property color accentAltColor: config.AccentColorAlt != "" ? config.AccentColorAlt : "#8fbcbb"
    property color criticalColor:  config.CriticalColor  != "" ? config.CriticalColor  : "#bf616a"
    property color warningColor:   config.WarningColor   != "" ? config.WarningColor   : "#ebcb8b"
    property color formBackground: config.FormBackground != "" ? config.FormBackground : "#3b4252"
    property color cardBorder:     config.CardBorder     != "" ? config.CardBorder     : "#4c566a"
    property color dimCover:       config.DimCover       != "" ? config.DimCover       : "#2e3440"
    property real dimOpacity:      config.DimOpacity     != "" ? parseFloat(config.DimOpacity) : 0.72
    property int roundCorners:     config.RoundCorners   != "" ? parseInt(config.RoundCorners) : 14

    anchors.fill: parent

    Image {
        id: backgroundImage
        anchors.fill: parent
        source: config.Background
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        cache: true
        clip: true
        mipmap: true
    }

    Rectangle {
        id: dimLayer
        anchors.fill: parent
        color: root.dimCover
        opacity: root.dimOpacity
    }

    ColumnLayout {
        id: mainLayout
        anchors.centerIn: parent
        width: Math.min(root.width * 0.9, 420)
        spacing: 12

        Clock {
            id: clock
            Layout.alignment: Qt.AlignHCenter
            Layout.bottomMargin: 20
        }

        UserInput {
            id: userInput
            Layout.fillWidth: true
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: mainLayout.forceActiveFocus()
    }
}
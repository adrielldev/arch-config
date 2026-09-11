import QtQuick 2.15
import QtQuick.Controls 2.15

Column {
    id: clock
    spacing: 4
    width: parent.width

    Label {
        id: headerLabel
        anchors.horizontalCenter: parent.horizontalCenter
        text: config.HeaderText
        visible: config.HeaderText != ""
        font.pointSize: 18
        color: root.accentAltColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignTop
        renderType: Text.QtRendering
    }

    Label {
        id: timeLabel
        anchors.horizontalCenter: parent.horizontalCenter
        font.pointSize: 72
        font.weight: Font.Light
        color: root.mainColor
        horizontalAlignment: Text.AlignHCenter
        renderType: Text.QtRendering
    }

    Label {
        id: dateLabel
        anchors.horizontalCenter: parent.horizontalCenter
        font.pointSize: 18
        font.capitalization: Font.Capitalize
        color: root.accentColor
        horizontalAlignment: Text.AlignHCenter
        renderType: Text.QtRendering
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        onTriggered: clock.updateTime()
    }

    function updateTime() {
        timeLabel.text = new Date().toLocaleTimeString(Qt.locale(), config.HourFormat != "" ? config.HourFormat : Locale.ShortFormat)
        dateLabel.text = new Date().toLocaleDateString(Qt.locale(), config.DateFormat != "" ? config.DateFormat : Locale.LongFormat)
        headerLabel.text = config.HeaderText
    }

    Component.onCompleted: updateTime()
}
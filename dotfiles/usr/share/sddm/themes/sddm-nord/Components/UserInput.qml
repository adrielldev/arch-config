import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import SddmComponents 2.0 as SDDM

ColumnLayout {
    id: inputContainer

    property bool failed: false

    SDDM.TextConstants { id: textConstants }

    TextField {
        id: username
        Layout.fillWidth: true
        Layout.preferredHeight: 52
        text: userModel.lastUser
        selectByMouse: true
        placeholderText: config.TranslateUsername != "" ? config.TranslateUsername : textConstants.userName
        placeholderTextColor: root.accentColor
        horizontalAlignment: TextInput.AlignHCenter
        color: root.mainColor
        font.pointSize: 12
        Keys.onReturnPressed: password.forceActiveFocus()
        background: Rectangle {
            radius: root.roundCorners
            color: root.formBackground
            border.color: username.activeFocus ? root.accentColor : root.cardBorder
            border.width: username.activeFocus ? 2 : 1
        }
    }

    TextField {
        id: password
        Layout.fillWidth: true
        Layout.preferredHeight: 52
        focus: true
        selectByMouse: true
        echoMode: showPassword.checked ? TextInput.Normal : TextInput.Password
        passwordCharacter: "•"
        placeholderText: config.TranslatePassword != "" ? config.TranslatePassword : textConstants.password
        placeholderTextColor: root.accentColor
        horizontalAlignment: TextInput.AlignHCenter
        color: root.mainColor
        font.pointSize: 12
        Keys.onReturnPressed: loginButton.clicked()
        background: Rectangle {
            radius: root.roundCorners
            color: root.formBackground
            border.color: password.activeFocus ? root.accentColor : root.cardBorder
            border.width: password.activeFocus ? 2 : 1
        }
    }

    RowLayout {
        Layout.fillWidth: true

        CheckBox {
            id: showPassword
            Layout.fillWidth: true
            text: config.TranslateShowPassword != "" ? config.TranslateShowPassword : "Mostrar senha"
            enabled: password.text.length > 0
            indicator: Rectangle {
                implicitWidth: 16
                implicitHeight: 16
                x: showPassword.leftPadding
                y: parent.height / 2 - height / 2
                radius: 3
                color: showPassword.checked ? root.accentColor : "transparent"
                border.color: root.accentColor
                border.width: 2
                Rectangle {
                    anchors.centerIn: parent
                    width: 8
                    height: 8
                    radius: 2
                    color: "#2e3440"
                    visible: showPassword.checked
                }
            }
            contentItem: Text {
                text: showPassword.text
                color: root.mainColor
                font.pointSize: 10
                verticalAlignment: Text.AlignVCenter
                leftPadding: showPassword.indicator.width + 8
            }
            Keys.onReturnPressed: loginButton.clicked()
        }

        Label {
            id: errorLabel
            Layout.fillWidth: true
            visible: inputContainer.failed
            text: config.TranslateLoginFailed != "" ? config.TranslateLoginFailed : textConstants.loginFailed
            horizontalAlignment: Text.AlignRight
            color: root.criticalColor
            font.pointSize: 10
            font.italic: true
        }
    }

    Button {
        id: loginButton
        Layout.fillWidth: true
        Layout.preferredHeight: 50
        enabled: username.text.length > 0 && password.text.length > 0
        text: config.TranslateLogin != "" ? config.TranslateLogin : textConstants.login
        contentItem: Text {
            text: loginButton.text
            font.pointSize: 12
            font.weight: Font.DemiBold
            color: loginButton.hovered && loginButton.enabled ? "#2e3440" : (loginButton.enabled ? "#2e3440" : root.mainColor)
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            opacity: loginButton.enabled ? 1 : 0.4
        }
        background: Rectangle {
            radius: root.roundCorners
            color: loginButton.down ? Qt.darker(root.accentColor, 1.15) : (loginButton.enabled ? root.accentColor : root.formBackground)
            border.color: loginButton.enabled ? root.accentColor : root.cardBorder
            border.width: 1
        }
        Keys.onReturnPressed: clicked()
        onClicked: sddm.login(username.text, password.text, sessionSelect.currentText)
    }

    ComboBox {
        id: sessionSelect
        Layout.fillWidth: true
        Layout.preferredHeight: 40
        model: sessionModel
        currentIndex: model.lastIndex
        textRole: "name"
        hoverEnabled: true
        contentItem: Text {
            text: (config.TranslateSession != "" ? config.TranslateSession : textConstants.session) + ": " + sessionSelect.currentText
            color: root.mainColor
            font.pointSize: 10
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
        }
        indicator: Item {
            visible: false
        }
        background: Rectangle {
            radius: root.roundCorners
            color: "transparent"
            border.color: sessionSelect.down || sessionSelect.hovered ? root.accentAltColor : root.cardBorder
            border.width: 1
        }
        delegate: ItemDelegate {
            width: sessionSelect.width
            contentItem: Text {
                text: model.name
                color: sessionSelect.highlightedIndex === index ? "#2e3440" : root.mainColor
                font.pointSize: 10
                verticalAlignment: Text.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
            }
            highlighted: sessionSelect.highlightedIndex === index
            background: Rectangle {
                color: sessionSelect.highlightedIndex === index ? root.accentColor : root.formBackground
            }
        }
        popup: Popup {
            y: sessionSelect.height + 4
            width: sessionSelect.width
            implicitHeight: contentItem.implicitHeight
            padding: 4
            contentItem: ListView {
                clip: true
                implicitHeight: contentHeight + 8
                model: sessionSelect.popup.visible ? sessionSelect.delegateModel : null
                currentIndex: sessionSelect.highlightedIndex
                ScrollIndicator.vertical: ScrollIndicator { }
            }
            background: Rectangle {
                radius: root.roundCorners
                color: root.formBackground
                border.color: root.cardBorder
                border.width: 1
            }
            enter: Transition {
                NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 100 }
            }
            exit: Transition {
                NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 100 }
            }
        }
    }

    Connections {
        target: sddm
        onLoginFailed: {
            inputContainer.failed = true
            resetError.start()
        }
    }

    Timer {
        id: resetError
        interval: 3000
        onTriggered: inputContainer.failed = false
    }
}
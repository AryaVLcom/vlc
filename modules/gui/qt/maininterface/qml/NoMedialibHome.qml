/*****************************************************************************
 * AryaOS's Vantage — Custom Studio Home View
 *****************************************************************************/
import QtQuick
import QtQuick.Window
import QtQuick.Layouts

import VLC.MainInterface
import VLC.Dialogs
import VLC.Util
import VLC.Style
import VLC.Widgets as Widgets

FocusScope {
    id: root

    property var pagePrefix: [] // behave like a Page

    readonly property ColorContext colorContext: ColorContext {
        id: theme
        colorSet: ColorContext.View
    }

    Accessible.role: Accessible.Client
    Accessible.name: qsTr("Home View")

    // Subtle ambient obsidian radial glow behind hero card
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#141A29" }
            GradientStop { position: 0.55; color: "#0E121B" }
            GradientStop { position: 1.0; color: "#0A0D14" }
        }
    }

    // Vantage Studio Hero Card
    Rectangle {
        id: heroCard
        anchors.centerIn: parent
        width: Math.min(parent.width - VLCStyle.margin_xlarge * 2, VLCStyle.dp(560, VLCStyle.scale))
        implicitHeight: heroCol.implicitHeight + VLCStyle.margin_xlarge * 2
        height: Math.min(parent.height - VLCStyle.margin_large * 2, implicitHeight)
        radius: VLCStyle.dp(22, VLCStyle.scale)
        color: "#141926"
        border.color: "#28324B"
        border.width: VLCStyle.dp(1, VLCStyle.scale)
        clip: true

        // Top prism accent bar (Cyan -> Violet -> Plasma)
        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: VLCStyle.dp(3, VLCStyle.scale)
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#00E5FF" }
                GradientStop { position: 0.52; color: "#7C5CFF" }
                GradientStop { position: 1.0; color: "#FF7A18" }
            }
        }

        ColumnLayout {
            id: heroCol
            anchors.centerIn: parent
            width: parent.width - VLCStyle.margin_xlarge * 2
            spacing: VLCStyle.margin_small

            Image {
                id: vantageLogo
                Layout.alignment: Qt.AlignHCenter
                sourceSize: Qt.size(VLCStyle.dp(112, VLCStyle.scale), VLCStyle.dp(112, VLCStyle.scale))
                source: "qrc:///logo/vlc256.png"
                smooth: true
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: qsTr("AryaOS's Vantage")
                font.pixelSize: VLCStyle.fontSize_xxxlarge
                font.weight: Font.Bold
                color: "#F8FAFC"
            }

            Rectangle {
                Layout.alignment: Qt.AlignHCenter
                implicitWidth: versionTag.implicitWidth + VLCStyle.dp(22, VLCStyle.scale)
                implicitHeight: versionTag.implicitHeight + VLCStyle.dp(8, VLCStyle.scale)
                radius: implicitHeight / 2
                color: "#2200E5FF"
                border.color: "#6600E5FF"
                border.width: 1

                Text {
                    id: versionTag
                    anchors.centerIn: parent
                    text: "1.0.1 SANTEX  •  ARYAOS MEDIA ENGINE"
                    font.pixelSize: VLCStyle.fontSize_small
                    font.weight: Font.DemiBold
                    color: "#00E5FF"
                }
            }

            Text {
                Layout.alignment: Qt.AlignHCenter
                Layout.fillWidth: true
                Layout.topMargin: VLCStyle.margin_xxsmall
                Layout.bottomMargin: VLCStyle.margin_xsmall
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                text: qsTr("Drop video or music anywhere, or launch a source below.")
                font.pixelSize: VLCStyle.fontSize_normal
                color: "#94A3B8"
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: VLCStyle.margin_small

                OpenFileSplitButton {
                    id: button
                    focus: true
                    Navigation.parentItem: root
                }

                Rectangle {
                    id: folderBtn
                    implicitWidth: folderLbl.implicitWidth + VLCStyle.dp(24, VLCStyle.scale)
                    implicitHeight: button.implicitHeight
                    radius: VLCStyle.button_radius
                    color: folderArea.containsMouse ? "#252E47" : "#1C2336"
                    border.color: folderArea.containsMouse ? "#00E5FF" : "#333F5E"
                    border.width: 1

                    Text {
                        id: folderLbl
                        anchors.centerIn: parent
                        text: qsTr("Open Folder")
                        font.pixelSize: VLCStyle.fontSize_normal
                        font.weight: Font.Medium
                        color: "#E2E8F0"
                    }

                    MouseArea {
                        id: folderArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: DialogsProvider.PLOpenDir()
                    }
                }

                Rectangle {
                    id: netBtn
                    implicitWidth: netLbl.implicitWidth + VLCStyle.dp(24, VLCStyle.scale)
                    implicitHeight: button.implicitHeight
                    radius: VLCStyle.button_radius
                    color: netArea.containsMouse ? "#252E47" : "#1C2336"
                    border.color: netArea.containsMouse ? "#7C5CFF" : "#333F5E"
                    border.width: 1

                    Text {
                        id: netLbl
                        anchors.centerIn: parent
                        text: qsTr("Stream URL")
                        font.pixelSize: VLCStyle.fontSize_normal
                        font.weight: Font.Medium
                        color: "#E2E8F0"
                    }

                    MouseArea {
                        id: netArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: DialogsProvider.openNetDialog()
                    }
                }
            }
        }
    }
}

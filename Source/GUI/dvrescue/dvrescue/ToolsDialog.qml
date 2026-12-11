import QtQuick 2.12
import QtQuick.Window 2.12
import QtQuick.Controls 2.12
import QtQuick.Layouts 1.12
import Qt.labs.settings 1.0
import Launcher 0.1
import FileUtils 1.0
import SettingsUtils 1.0
import QwtQuick2 1.0
import Theme 1.0

Dialog {
    id: toolsDialog
    title: "Settings"
    contentWidth: 550
    contentHeight: 420

    property alias currentIndex: tabBar.currentIndex

    property alias dvrescueCmd: dvrescueField.text
    property alias ffmpegCmd: ffmpegField.text
    property alias mediaInfoCmd: mediaInfoField.text
    property alias xmlStarletCmd: xmlStarletField.text
    property alias enableDebugView: enableDebugViewCheckBox.checked

    property alias ignoreFramesAtNonStandardPlaybackSpeed: ignoreFramesAtNonStandardPlaybackSpeedCheckBox.checked
    property alias keepFramesAtNonStandardPlaybackSpeed: keepFramesAtNonStandardPlaybackSpeedCheckBox.checked

    property alias ignoreFramesThatAllFullyConcealed: ignoreFramesThatAllFullyConcealedCheckBox.checked
    property alias keepFramesThatAllFullyConcealed: keepFramesThatAllFullyConcealedCheckBox.checked
    property alias endTheCaptureIftheTapeContainsNoDataFor: endTheCaptureIftheTapeContainsNoDataForTextField.text
    property alias retryToReadFramesWithErrorsUpTo: retryToReadFramesWithErrorsUpToTextField.text

    property alias simpleFrameTable: simpleFrameTable.checked
    property alias themeSystem: themeSystemRadioButton.checked
    property alias themeLight: themeLightRadioButton.checked
    property alias themeDark: themeDarkRadioButton.checked
    property alias advancedFrameTable: advancedFrameTable.checked

    property var simpleFrameTableColumns: []
    property var selectedFrameTableColumns: []

    function isToolSpecified(tool) {
        if(tool.length === 0)
            return false;

        if(!FileUtils.exists(tool))
            return false;

        return true;
    }

    function areToolsSpecified(tools) {
        for(var i = 0; i < tools.length; ++i)
            if(!isToolSpecified(tools[i]))
                return false;

        return true;
    }

    function validateTool(tool) {
        if(tool.length === 0)
            return false;

        if(!FileUtils.exists(tool)) {
            return false;
        }

        return true;
    }

    TabBar {
        id: tabBar
        width: parent.width
        currentIndex: 0

        TabButton {
            text: "Capture"
        }
        TabButton {
            text: "Analysis"
        }
        TabButton {
            text: "Advanced"
        }
        TabButton {
            text: "Appearance"
        }
    }

    StackLayout {
        id: stack
        anchors.top: tabBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        currentIndex: tabBar.currentIndex

        Item {
            id: capturePage

            ColumnLayout {
                width: parent.width
                anchors.top: parent.top
                anchors.topMargin: 20
                spacing: 20

                ColumnLayout {
                    spacing: 0

                    Text {
                        color: Theme.textColor
                        text: "Frame Filtering"
                        font.bold: true
                    }

                    RowLayout {
                        Text {
                            color: Theme.textColor
                            text: "Frames at non-standard playback speed:"
                        }

                        RadioButton {
                            id: ignoreFramesAtNonStandardPlaybackSpeedCheckBox
                            text: "Ignore"
                            checked: true
                        }
                        RadioButton {
                            id: keepFramesAtNonStandardPlaybackSpeedCheckBox
                            text: "Keep"
                        }
                    }
                    RowLayout {
                        Text {
                            color: Theme.textColor
                            text: "Frames that all fully concealed:"
                        }

                        RadioButton {
                            id: ignoreFramesThatAllFullyConcealedCheckBox
                            text: "Ignore"
                        }
                        RadioButton {
                            id: keepFramesThatAllFullyConcealedCheckBox
                            text: "Keep"
                            checked: true
                        }
                    }
                }

                ColumnLayout {
                    Text {
                        color: Theme.textColor
                        text: "Timeout"
                        font.bold: true
                    }

                    RowLayout {
                        Text {
                            color: Theme.textColor
                            text: "End the capture if the tape contains no data for "
                        }

                        TextField {
                            id: endTheCaptureIftheTapeContainsNoDataForTextField
                            text: ""
                            validator: IntValidator {
                                bottom: 1
                                top: 12000
                            }
                        }

                        Text {
                            color: Theme.textColor
                            text: " seconds"
                        }
                    }
                }

                ColumnLayout {
                    Text {
                        color: Theme.textColor
                        text: "Retakes"
                        font.bold: true
                    }

                    RowLayout {
                        Text {
                            color: Theme.textColor
                            text: "During capture, retry to read frames with errors up to "
                        }

                        TextField {
                            id: retryToReadFramesWithErrorsUpToTextField
                            text: ""
                            validator: IntValidator {
                                bottom: 0
                                top: 20
                            }
                        }

                        Text {
                            color: Theme.textColor
                            text: " times (experimental)"
                        }
                    }
                }
            }
        }

        Item {
            id: analysysPage

            ColumnLayout {
                width: parent.width
                anchors.top: parent.top
                anchors.topMargin: 20
                spacing: 20

                ColumnLayout {
                    Text {
                        color: Theme.textColor
                        text: "Frame Table display"
                        font.bold: true
                    }

                    RowLayout {
                        RadioButton {
                            id: simpleFrameTable
                            text: "Simple"
                        }
                        RadioButton {
                            id: advancedFrameTable
                            text: "Advanced"
                            checked: true
                        }
                    }

                    Column {
                        spacing: 0
                        padding: 0
                        Repeater {
                            id: frameTableColumnsSelector
                            model: selectedFrameTableColumns
                            delegate: CheckBox {
                                height: 20
                                visible: advancedFrameTable.checked
                                text: selectedFrameTableColumns[index].name
                                checked: selectedFrameTableColumns[index].selected
                                onCheckedChanged: {
                                    selectedFrameTableColumns[index].selected = checked
                                    checked = Qt.binding(() => {
                                                             return selectedFrameTableColumns[index].selected
                                                         })
                                }
                            }
                        }

                        Repeater {
                            model: simpleFrameTableColumns
                            delegate: CheckBox {
                                height: 20
                                visible: simpleFrameTable.checked
                                text: modelData
                                checked: true
                                enabled: false
                            }
                        }
                    }
                }
            }
        }

        Item {
            id: toolsPage

            Text {
                id: label
                color: Theme.textColor
                text: "Please specify tool locations."
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter

                anchors.top: parent.top
                anchors.topMargin: 20
            }

            Column {
                anchors.top: label.bottom
                anchors.topMargin: 20

                ValidatedTextField {
                    id: dvrescueField
                    width: 480

                    placeholderText: "dvrescue path..."
                    selectByMouse: true
                    validate: validateTool
                }

                ValidatedTextField {
                    id: ffmpegField
                    width: 480

                    placeholderText: "ffmpeg path..."
                    selectByMouse: true
                    validate: validateTool
                }

                ValidatedTextField {
                    id: mediaInfoField
                    width: 480

                    placeholderText: "mediainfo path..."
                    selectByMouse: true
                    validate: validateTool
                }

                ValidatedTextField {
                    id: xmlStarletField
                    width: 480

                    placeholderText: "xmlstarlet path..."
                    selectByMouse: true
                    validate: validateTool
                }

                CheckBox {
                    text: "Enable Debug View"
                    id: enableDebugViewCheckBox
                }
            }
        }

        Item {
            id: appearancePage

            ColumnLayout {
                width: parent.width
                anchors.top: parent.top
                anchors.topMargin: 20
                spacing: 0

                Text {
                    color: Theme.textColor
                    text: "Theme"
                    font.bold: true
                }

                ButtonGroup {
                    id: themeButtonGroup
                }

                RadioButton {
                    id: themeSystemRadioButton
                    text: "Follow system setting"
                    ButtonGroup.group: themeButtonGroup
                    checked: true
                }
                RadioButton {
                    id: themeLightRadioButton
                    text: "Light"
                    ButtonGroup.group: themeButtonGroup
                }
                RadioButton {
                    id: themeDarkRadioButton
                    text: "Dark"
                    ButtonGroup.group: themeButtonGroup
                }
            }
        }
    }

    standardButtons: Dialog.Reset | Dialog.Cancel | Dialog.Ok
    anchors.centerIn: parent
}

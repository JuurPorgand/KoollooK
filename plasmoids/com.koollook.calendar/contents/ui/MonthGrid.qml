// SPDX-License-Identifier: MIT
import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.workspace.calendar as PlasmaCalendar
Item {
    id: root

    property date today: new Date()
    property bool showWeekNumbers: false
    property int firstDayOfWeek: Qt.locale().firstDayOfWeek
    property var eventPluginsManager

    property int viewMode: 0
    readonly property int cols: 7
    readonly property int rows: 6

    PlasmaCalendar.Calendar {
        id: backend
        days: root.cols
        weeks: root.rows
        firstDayOfWeek: root.firstDayOfWeek
        today: root.today
        Component.onCompleted: {
            if (root.eventPluginsManager && daysModel)
                daysModel.setPluginsManager(root.eventPluginsManager)
        }
    }

    Connections {
        target: root.eventPluginsManager
        function onPluginsChanged() {
            if (backend.daysModel && root.eventPluginsManager)
                backend.daysModel.setPluginsManager(root.eventPluginsManager)
        }
    }

    function headingText() {
        if (viewMode === 1)
            return String(backend.year)
        if (viewMode === 2) {
            var y = backend.year
            var d0 = y - (y % 10)
            return String(d0) + "–" + String(d0 + 9)
        }
        return backend.monthName + " " + backend.year
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            Layout.fillWidth: true
            PlasmaComponents.Label {
                Layout.fillWidth: true
                text: root.headingText()
                font.weight: Font.DemiBold
                elide: Text.ElideRight
            }
            PlasmaComponents.ToolButton {
                icon.name: "go-previous-view"
                onClicked: {
                    if (root.viewMode === 1)
                        backend.previousYear()
                    else if (root.viewMode === 2)
                        backend.previousDecade()
                    else
                        backend.previousMonth()
                }
            }
            PlasmaComponents.ToolButton {
                text: i18n("Today")
                onClicked: {
                    root.viewMode = 0
                    backend.resetToToday()
                }
            }
            PlasmaComponents.ToolButton {
                icon.name: "go-next-view"
                onClicked: {
                    if (root.viewMode === 1)
                        backend.nextYear()
                    else if (root.viewMode === 2)
                        backend.nextDecade()
                    else
                        backend.nextMonth()
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing
            PlasmaComponents.ToolButton {
                text: i18n("Days")
                checkable: true
                checked: root.viewMode === 0
                onClicked: root.viewMode = 0
            }
            PlasmaComponents.ToolButton {
                text: i18n("Months")
                checkable: true
                checked: root.viewMode === 1
                onClicked: root.viewMode = 1
            }
            PlasmaComponents.ToolButton {
                text: i18n("Years")
                checkable: true
                checked: root.viewMode === 2
                onClicked: root.viewMode = 2
            }
            Item { Layout.fillWidth: true }
        }

        Loader {
            Layout.fillWidth: true
            Layout.fillHeight: true
            sourceComponent: root.viewMode === 0 ? daysComp
                             : (root.viewMode === 1 ? monthsComp : yearsComp)
        }
    }

    component DayCell: Item {
        id: cell
        property int dayNumber: 1
        property int monthNumber: 1
        property int yearNumber: 1970
        property bool inMonth: true
        property string eventText: ""
        property int eventCount: 0
        property var eventColors: []

        readonly property bool isToday: {
            var t = root.today
            return t.getFullYear() === yearNumber
                && (t.getMonth() + 1) === monthNumber
                && t.getDate() === dayNumber
        }

        Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            radius: 6
            visible: cell.isToday
            color: Qt.rgba(Kirigami.Theme.highlightColor.r,
                           Kirigami.Theme.highlightColor.g,
                           Kirigami.Theme.highlightColor.b, 0.35)
        }

        Column {
            anchors.fill: parent
            anchors.margins: 2
            spacing: 0

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 2
                height: cell.eventCount > 0 ? Math.max(4, Math.round(cell.height * 0.12)) : 0
                visible: cell.eventCount > 0
                Repeater {
                    model: cell.eventCount > 5 ? 1 : cell.eventColors
                    Rectangle {
                        width: cell.eventCount > 5 ? Math.min(cell.width * 0.45, 16) : height
                        height: Math.max(3, Math.round(cell.height * 0.08))
                        radius: height / 2
                        color: cell.eventCount > 5 ? Kirigami.Theme.highlightColor
                              : (modelData && String(modelData).length ? modelData
                                 : Kirigami.Theme.highlightColor)
                    }
                }
            }

            PlasmaComponents.Label {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignTop
                text: String(cell.dayNumber)
                opacity: cell.inMonth ? 1 : 0.4
                font.pixelSize: Math.max(11, Math.round(cell.height * 0.32))
                font.weight: cell.isToday ? Font.DemiBold : Font.Normal
                wrapMode: Text.NoWrap
            }

            PlasmaComponents.Label {
                width: parent.width
                visible: cell.eventText.length > 0
                horizontalAlignment: Text.AlignHCenter
                text: cell.eventText
                opacity: cell.inMonth ? 0.8 : 0.35
                font.pixelSize: Math.max(7, Math.round(Math.min(Kirigami.Theme.smallFont.pixelSize * 0.72, cell.height * 0.16)))
                wrapMode: Text.NoWrap
                elide: Text.ElideRight
                maximumLineCount: 1
            }
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                if (!cell.inMonth)
                    backend.goToYearAndMonth(cell.yearNumber, cell.monthNumber)
            }
        }
    }
    Component {
        id: daysComp
        Row {
            anchors.fill: parent
            spacing: 0
            Column {
                visible: root.showWeekNumbers
                width: visible ? Math.max(18, parent.width * 0.08) : 0
                height: parent.height
                Item { width: parent.width; height: parent.height / (root.rows + 1) }
                Repeater {
                    model: backend.weeksModel
                    PlasmaComponents.Label {
                        required property var modelData
                        width: parent.width
                        height: (parent.height - parent.height / (root.rows + 1)) / root.rows
                        text: String(modelData)
                        opacity: 0.55
                        font.italic: true
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
            Column {
                width: parent.width - (root.showWeekNumbers ? parent.children[0].width : 0)
                height: parent.height
                Row {
                    width: parent.width
                    height: parent.height / (root.rows + 1)
                    Repeater {
                        model: root.cols
                        PlasmaComponents.Label {
                            required property int index
                            width: parent.width / root.cols
                            height: parent.height
                            text: Qt.locale().dayName((root.firstDayOfWeek + index) % 7, Locale.ShortFormat)
                            opacity: 0.7
                            font.weight: Font.DemiBold
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                            elide: Text.ElideRight
                        }
                    }
                }
                Grid {
                    width: parent.width
                    height: parent.height - parent.height / (root.rows + 1)
                    columns: root.cols
                    rows: root.rows
                    Repeater {
                        model: backend.daysModel
                        DayCell {
                            width: parent.width / root.cols
                            height: parent.height / root.rows
                            dayNumber: model.dayNumber
                            monthNumber: model.monthNumber
                            yearNumber: model.yearNumber
                            inMonth: model.isCurrent
                            eventText: model.subDayLabel || ""
                            eventCount: model.eventCount || 0
                            eventColors: {
                                var out = []
                                var d = new Date(model.yearNumber, model.monthNumber - 1, model.dayNumber)
                                var evs = backend.daysModel.eventsForDate(d)
                                var i, c
                                if (!evs)
                                    return out
                                for (i = 0; i < evs.length && i < 5; i++) {
                                    c = evs[i].eventColor ? evs[i].eventColor.toString() : ""
                                    out.push(c)
                                }
                                return out
                            }
                        }
                    }
                }
            }
        }
    }
    Component {
        id: monthsComp
        Grid {
            anchors.fill: parent
            columns: 3
            rows: 4
            Repeater {
                model: 12
                PlasmaComponents.ToolButton {
                    required property int index
                    width: parent.width / 3
                    height: parent.height / 4
                    text: Qt.locale().monthName(index, Locale.LongFormat)
                    checked: backend.month === index + 1
                    checkable: true
                    onClicked: {
                        backend.goToMonth(index + 1)
                        root.viewMode = 0
                    }
                }
            }
        }
    }

    Component {
        id: yearsComp
        Grid {
            anchors.fill: parent
            columns: 3
            rows: 4
            Repeater {
                model: 12
                PlasmaComponents.ToolButton {
                    required property int index
                    readonly property int decade: backend.year - (backend.year % 10)
                    readonly property int yearVal: decade - 1 + index
                    width: parent.width / 3
                    height: parent.height / 4
                    text: String(yearVal)
                    opacity: (yearVal >= decade && yearVal <= decade + 9) ? 1 : 0.45
                    checked: backend.year === yearVal
                    checkable: true
                    onClicked: {
                        backend.goToYear(yearVal)
                        root.viewMode = 1
                    }
                }
            }
        }
    }
}

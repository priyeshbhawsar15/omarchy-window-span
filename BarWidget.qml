import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "priyesh.window-span-dp6-dp4"

  readonly property string scriptPath: String(Qt.resolvedUrl("window-span-dp6-dp4-toggle.sh")).replace(/^file:\/\//, "")

  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰹣"
    tooltipText: "Toggle window span: DP-6 + DP-4"
    foreground: Color.accent
    fixedWidth: root.bar && root.bar.vertical ? -1 : Style.space(27)
    fixedHeight: root.bar && root.bar.vertical ? Style.space(26) : -1

    onPressed: function(button) {
      if (button === Qt.LeftButton)
        Quickshell.execDetached(["bash", root.scriptPath])
    }
  }
}

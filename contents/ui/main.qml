import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami
import "main.js" as Logic

PlasmoidItem {
  id: root

  property string countryName: "Loading..."
  property string countryCode: ""
  property string cityName: "Loading..."
  property string ispName: "Loading..."
  property bool dataLoaded: false

  Plasmoid.icon: "network-connect"

  fullRepresentation: ColumnLayout {
    Layout.preferredWidth: Kirigami.Units.gridUnit * 16
    Layout.preferredHeight: Kirigami.Units.gridUnit * 14
    spacing: Kirigami.Units.largeSpacing

    RowLayout {
      spacing: Kirigami.Units.smallSpacing

      Kirigami.Icon {
        source: "network-connect"
        Layout.preferredWidth: Kirigami.Units.iconSizes.large
        Layout.preferredHeight: Kirigami.Units.iconSizes.large
      }

      PlasmaComponents.Label {
        text: "📍 My Location"
        font.bold: true
        font.pointSize: 14
      }
    }

    Kirigami.Separator {
      Layout.fillWidth: true
    }

    RowLayout {
      spacing: Kirigami.Units.largeSpacing

      Text {
        font.pointSize: 40
        text: root.dataLoaded ? Logic.getFlag(root.countryCode) : "🌐"
      }

      ColumnLayout {
        spacing: Kirigami.Units.smallSpacing

        PlasmaComponents.Label {
          text: "<b>Country:</b> " + root.countryName
          wrapMode: Text.WordWrap
        }
        PlasmaComponents.Label {
          text: "<b>City:</b> " + root.cityName
          wrapMode: Text.WordWrap
        }
      }
    }

    PlasmaComponents.Label {
      text: "<b>Provider:</b> " + root.ispName
      wrapMode: Text.WordWrap
      Layout.fillWidth: true
    }

    PlasmaComponents.Label {
      visible: !root.dataLoaded
      text: "⏳ Fetching data..."
      color: Kirigami.Theme.disabledTextColor
      horizontalAlignment: Text.AlignHCenter
      Layout.fillWidth: true
    }

    Kirigami.Separator {
      Layout.fillWidth: true
    }

    PlasmaComponents.Button {
      text: "🔄 Refresh"
      Layout.alignment: Qt.AlignHCenter
      onClicked: Logic.fetchLocationData(root)
    }
  }

  Component.onCompleted: Logic.fetchLocationData(root)
}s

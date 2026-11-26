pragma Singleton
import QtQuick

QtObject {
  property bool plannerWindowOpen: false
  property bool puzzleWindowOpen: false
  property bool optionsWindowOpen: false
  property bool roomPresetsWindowOpen: false

  property var model
  property bool loadedMapUpToDate: model ? String(model.currentUtcDate) === String(model.labyrinthModel.date) : true
}

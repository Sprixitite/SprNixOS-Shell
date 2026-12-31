//@ pragma IconTheme Mint-Y
//@ pragma UseQApplication
//@ pragma RespectSystemStyle

import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "./Polkit"
import "./Sidebar"

ShellRoot {

  Sprix_PolkitAgent {
    id: sprix_polkit
  }

  Variants {
    model: Quickshell.screens
    
    delegate: Component {
      Sprix_Screen {
        polkitAgent: sprix_polkit
      }
    }
  }

}
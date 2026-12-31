import Quickshell
import Quickshell.Services.Polkit

PolkitAgent {
    id: root

    path: "/org/sprnixos/Polkit"

    signal requestStart(authFlow: AuthFlow)
    signal requestEnd()
    
    onIsActiveChanged: {
        if (root.isActive) {
            root.requestStart(root.flow)
        } else {
            root.requestEnd()
        }
    }

    function cancelRequest() {
        root.flow.cancelAuthenticationRequest()
        root.responseState = ""
    }

    function submitRequest() {
        root.flow.submit(root.responseState)
        root.responseState = ""
    }

    property string responseState: ""
}
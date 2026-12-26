pragma ComponentBehavior: Bound
pragma ValueTypeBehavior: Addressable

import QtQuick

Item {
    id: root
    property bool enabled: false
    property string busType: "session"
    property string service: ""
    property string path: ""
    property string iface: service
    property string method: ""
    property string instanceId

    property bool _ready: false
    property bool _shuttingDown: false
    property bool _monitorRunning: false
    property bool _handlingExit: false
    property bool _stopRequested: false
    property int _cleanupRetries: 0
    readonly property int _maxCleanupRetries: 2
    property string _activeMonitorCmd: ""
    property string _activeCleanupCmd: ""
    // Generated once per component so monitors still get a unique, shell-safe ID
    // when hosts like Plasma's WallpaperItem leave Plasmoid.id undefined.
    readonly property string _fallbackInstanceId: `svwr-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 10)}`
    readonly property string effectiveInstanceId: root.instanceId.trim() !== "" ? root.instanceId : root._fallbackInstanceId

    readonly property string toolsDir: Qt.resolvedUrl("./tools").toString().substring(7) + "/"
    readonly property string dbusMessageTool: toolsDir + "gdbus_get_signal.sh"
    readonly property string monitorCmd: `"${dbusMessageTool}" ${busType} ${service} ${iface} ${path} ${method} id=${root.effectiveInstanceId}`

    signal signalReceived(message: string)

    function getMessage(rawOutput) {
        let [path, interfaceAndMember, ...message] = rawOutput.split(" ");

        return message.join(" ").replace(/^\([']?/, "") // starting ( or ('
        .replace(/[']?,\)$/, ""); // ending ,) or ',)
    }

    function shouldStopActiveMonitor() {
        return root._monitorRunning && (!root.enabled || !root.effectiveInstanceId || root._activeMonitorCmd !== root.monitorCmd);
    }

    function scheduleRestart(delayMs) {
        if (!root._ready || root._shuttingDown || !root.enabled || !root.effectiveInstanceId) {
            return;
        }
        restartTimer.interval = delayMs;
        restartTimer.restart();
    }

    function startMonitor() {
        if (!root._ready || root._shuttingDown || !root.enabled || !root.effectiveInstanceId || root._handlingExit || root._monitorRunning || restartTimer.running) {
            return;
        }
        root._stopRequested = false;
        root._cleanupRetries = 0;
        cleanupRetryTimer.stop();
        root._activeMonitorCmd = root.monitorCmd;
        root._monitorRunning = true;
        runCommand.exec(root._activeMonitorCmd);
    }

    Timer {
        id: restartTimer
        repeat: false
        onTriggered: root.startMonitor()
    }

    Timer {
        id: cleanupRetryTimer
        interval: 50
        repeat: false
        onTriggered: {
            if (!root._shuttingDown && root.shouldStopActiveMonitor()) {
                root.cleanup();
            }
        }
    }

    RunCommand {
        id: runCommand
        onExited: (cmd, exitCode, exitStatus, stdout, stderr) => {
            if (cmd === root._activeCleanupCmd) {
                root._activeCleanupCmd = "";
                if (root._shuttingDown) {
                    return;
                }
                if (root.shouldStopActiveMonitor()) {
                    if (root._cleanupRetries < root._maxCleanupRetries) {
                        root._cleanupRetries += 1;
                        cleanupRetryTimer.restart();
                    } else {
                        console.warn("DBusSignalMonitor: monitor still running after cleanup retries:", root._activeMonitorCmd);
                    }
                }
                return;
            }
            // Ignore exits from stale cleanup commands or superseded monitor invocations
            if (cmd !== root._activeMonitorCmd) {
                return;
            }
            root._handlingExit = true;
            root._monitorRunning = false;
            root._activeMonitorCmd = "";
            restartTimer.stop();
            cleanupRetryTimer.stop();
            root._cleanupRetries = 0;
            const wasStopped = root._stopRequested;
            root._stopRequested = false;

            if (root._shuttingDown || !root.enabled || !root.effectiveInstanceId) {
                root._handlingExit = false;
                return;
            }
            if (exitCode !== 0) {
                root._handlingExit = false;
                if (wasStopped) {
                    // Re-enabled while the previous stop was still exiting
                    root.scheduleRestart(50);
                    return;
                }
                console.error(cmd, exitCode, exitStatus, stdout, stderr);
                return;
            }
            try {
                root.signalReceived(root.getMessage(stdout.trim()));
            } finally {
                root._handlingExit = false;
            }
            // Delay restart until after RunCommand.onNewData disconnects the previous source
            root.scheduleRestart(50);
        }
    }

    function cleanup() {
        if (!root._monitorRunning) {
            return;
        }
        const cmdToStop = root._activeMonitorCmd;
        if (!cmdToStop) {
            return;
        }
        root._stopRequested = true;
        const literal = cmdToStop.replace(/"/g, "");
        const quoted = "'" + literal.replace(/'/g, "'\\''") + "'";
        // Match the literal command suffix without grep so paths containing "grep" still work
        const cleanupCmd = `ps -axo pid=,args= | SVWR_TARGET=${quoted} awk 'BEGIN{t=ENVIRON["SVWR_TARGET"];l=length(t)}{p=$1;sub(/^[[:space:]]*[0-9]+[[:space:]]+/,"");if(l>0&&p~/^[0-9]+$/&&length($0)>=l&&substr($0,length($0)-l+1)==t)print p}' | xargs -r kill`;
        if (root._activeCleanupCmd === cleanupCmd) {
            return;
        }
        root._activeCleanupCmd = cleanupCmd;
        runCommand.exec(cleanupCmd);
    }

    function stopMonitor() {
        restartTimer.stop();
        cleanupRetryTimer.stop();
        root._cleanupRetries = 0;
        if (root._monitorRunning) {
            root.cleanup();
        }
    }

    function toggleMonitor() {
        if (root._shuttingDown) {
            root.stopMonitor();
            return;
        }
        if (root.enabled) {
            cleanupRetryTimer.stop();
            root._cleanupRetries = 0;
            if (!root._handlingExit) {
                root.startMonitor();
            }
        } else {
            root.stopMonitor();
        }
    }

    onEnabledChanged: {
        if (root._ready && !root._shuttingDown) {
            root.toggleMonitor();
        }
    }

    onMonitorCmdChanged: {
        if (!root._ready || root._shuttingDown) {
            return;
        }
        if (!root.effectiveInstanceId || (root._monitorRunning && root._activeMonitorCmd !== root.monitorCmd)) {
            root.stopMonitor();
        } else if (root.enabled && !root._handlingExit) {
            root.startMonitor();
        }
    }

    Component.onCompleted: {
        root._ready = true;
        if (!root._shuttingDown && root.enabled && root.effectiveInstanceId) {
            // Wait briefly so callers like main.qml can finish updating lockScreenMode
            // before spawning gdbus_get_signal.sh
            root.scheduleRestart(100);
        }
    }

    Component.onDestruction: {
        root._shuttingDown = true;
        root.stopMonitor();
    }
    Connections {
        target: Qt.application
        function onAboutToQuit() {
            root._shuttingDown = true;
            root.stopMonitor();
        }
    }
}

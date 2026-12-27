/*
 *  Copyright 2018 Rog131 <samrog131@hotmail.com>
 *  Copyright 2019 adhe   <adhemarks2@gmail.com>
 *  Copyright 2024 Luis Bocanegra <luisbocanegra17b@gmail.com>
 *
 *  This program is free software; you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation; either version 2 of the License, or
 *  (at your option) any later version.
 *
 *  This program is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details.
 *
 *  You should have received a copy of the GNU General Public License
 *  along with this program; if not, write to the Free Software
 *  Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  2.010-1301, USA.
 */
pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts
import QtMultimedia
import org.kde.config as KConfig
import org.kde.kcmutils as KCM
import org.kde.kirigami as Kirigami
import org.kde.kquickcontrols 2.0 as KQuickControls
import "code/enum.js" as Enum
import "code/utils.js" as Utils
import "components" as Components

/**
 * For proper alignment, an ancestor **MUST** have id "appearanceRoot" and property "parentLayout"
 */
ColumnLayout {
    id: root
    spacing: 0
    property var parentLayout
    property var configDialog: null
    property var wallpaperConfiguration: wallpaper.configuration
    property int cfg_FillMode: 2
    property int cfg_PauseMode: 0
    property int cfg_AlternativePlaybackRateMode: 3
    property string cfg_AudioOutputDevice: ""
    property int cfg_BlurMode: 5
    property int cfg_ChangeWallpaperMode: 1
    property int cfg_MuteMode: 5
    property alias cfg_BackgroundColor: colorButton.color
    property alias cfg_PauseBatteryLevel: pauseBatteryLevel.value
    property alias cfg_BatteryPausesVideo: batteryPausesVideoCheckBox.checked
    property alias cfg_BatteryDisablesBlur: batteryDisablesBlurCheckBox.checked
    property alias cfg_BlurRadius: blurRadiusSpinBox.value
    property string cfg_VideoUrls
    property bool isLoading: false
    property alias cfg_ScreenOffPausesVideo: screenOffPausesVideoCheckbox.checked
    property alias cfg_ScreenStateCmd: screenStateCmdTextField.text
    property string cfg_ScreenStateCmdDefault
    property alias showWarningMessage: showWarning.checked
    property alias cfg_CheckWindowsActiveScreen: activeScreenOnlyCheckbx.checked
    property alias cfg_DebugEnabled: debugEnabledCheckbox.checked
    property alias cfg_EffectsPlayVideo: effectsPlayVideoInput.text
    // property string cfg_EffectsPlayVideo
    property alias cfg_EffectsPauseVideo: effectsPauseVideoInput.text
    property alias cfg_EffectsShowBlur: effectsShowBlurInput.text
    property alias cfg_EffectsHideBlur: effectsHideBlurInput.text
    property alias cfg_EffectsAlternativeSpeed: effectsAlternativeSpeedInput.text
    property alias cfg_BlurAnimationDuration: blurAnimationDurationSpinBox.value
    property alias cfg_CrossfadeEnabled: crossfadeEnabledCheckbox.checked
    property alias cfg_CrossfadeDuration: crossfadeDurationSpinBox.value
    property alias cfg_LoadAheadTime: loadAheadTimeSpinBox.value
    property real cfg_PlaybackRate
    property real cfg_AlternativePlaybackRate
    property alias cfg_Volume: volumeSlider.value
    property alias cfg_AudioFadeInOutDuration: audioFadeInOutDuration.value
    property alias cfg_DayNightCycleMode: dayNightCycleMode.currentValue
    property alias cfg_DayNightCycleSunriseTime: dayNightCycleSunriseTime.value
    property alias cfg_DayNightCycleSunsetTime: dayNightCycleSunsetTime.value
    property alias cfg_DayNightCycleTransitionDuration: dayNightCycleTransitionDuration.value
    property alias cfg_RandomMode: randomModeCheckbox.checked
    property alias cfg_ResumeLastVideo: resumeLastVideoCheckbox.checked
    property alias cfg_ChangeWallpaperTimerSeconds: wallpaperTimerSeconds.value
    property alias cfg_ChangeWallpaperTimerMinutes: wallpaperTimerMinutes.value
    property alias cfg_ChangeWallpaperTimerHours: wallpaperTimerHours.value
    property alias cfg_FillBlur: blurRadioButton.checked
    property alias cfg_FillBlurRadius: fillBlurRadius.value
    property alias currentTab: tabBar.currentIndex
    property bool showVideosList: false
    property var isLockScreenSettings: null
    property int editingIndex: -1
    property var validDropExtensions: [".mp4", ".mpg", ".ogg", ".mov", ".webm", ".flv", ".mkv", ".avi", ".wmv", ".gif"]
    property bool showCustomTimeControls: false
    property string cfg_DarkLightScheduleState
    property string qtMEdiaBackend
    property string qtMEdiaBackendOverride
    property string qtHwDecodingDevice
    property string qtHwDecodingDeviceOverride
    property string vaapiDriver
    property string vaapiDriverOverride
    property string vdpauDriver
    property string vdpauDriverOverride
    property string qtDisableTexturesConversion
    property string qtDisableTexturesConversionOverride

    property var muteModeModel: {
        // options for desktop and lock screen
        let model = [
            // TODO implement detection
            // {
            //     text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Other application is playing audio"),
            //     value: 3
            // },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Never"),
                value: Enum.MuteMode.Never
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Always"),
                value: Enum.MuteMode.Always
            },
        ];
        // options exclusive to desktop mode
        const desktopOptions = [
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Maximized or full-screen windows"),
                value: Enum.MuteMode.MaximizedOrFullScreen
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Full-screen windows"),
                value: Enum.MuteMode.Fullscreen
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Active window"),
                value: Enum.MuteMode.ActiveWindowPresent
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "At least one window is visible"),
                value: Enum.MuteMode.WindowVisible
            }
        ];
        if (!isLockScreenSettings) {
            model.unshift(...desktopOptions);
        }
        return model;
    }

    property var blurModeModel: {
        // options for desktop and lock screen
        let model = [
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Video is paused"),
                value: Enum.BlurMode.VideoPaused
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Always"),
                value: Enum.BlurMode.Always
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Never"),
                value: Enum.BlurMode.Never
            }
        ];
        // options exclusive to desktop mode
        const desktopOptions = [
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Maximized or full-screen windows"),
                value: Enum.BlurMode.MaximizedOrFullScreen
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Full-screen windows"),
                value: Enum.BlurMode.Fullscreen
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Active window"),
                value: Enum.BlurMode.ActiveWindowPresent
            },
            {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "At least one window is visible"),
                value: Enum.BlurMode.WindowVisible
            }
        ];
        if (!isLockScreenSettings) {
            model.unshift(...desktopOptions);
        }

        return model;
    }

    MediaDevices {
        id: mediaDevices
        onAudioOutputsChanged: root.getAudioDevicesModel()
    }

    ListModel {
        id: audioDevicesModel
    }

    function getAudioDevicesModel() {
        audioDevicesModel.clear();

        audioDevicesModel.append({
            "id": "",
            "description": i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Default")
        });

        mediaDevices.audioOutputs.forEach(o => {
            const id = o.id.toString();
            const description = o.description.toString();
            console.log("Output", id, description);
            audioDevicesModel.append({
                id,
                description
            });
        });
    }

    function updateConfig() {
        let videos = new Array();
        for (let i = 0; i < videosModel.model.count; i++) {
            let item = videosModel.model.get(i);
            if (!item.filename) {
                continue;
            }
            videos.push({
                filename: item.filename,
                enabled: item.enabled,
                duration: item.duration,
                customDuration: item.customDuration,
                playbackRate: item.playbackRate,
                alternativePlaybackRate: item.alternativePlaybackRate,
                loop: item.loop,
                dayNightPhase: item.dayNightPhase
            });
        }
        cfg_VideoUrls = JSON.stringify(videos);
    }

    EffectsModel {
        id: effects
        monitorActive: true
        monitorLoaded: true
        monitorActiveInterval: 500
    }

    VideosModel {
        id: videosModel
        onUpdated: () => {
            root.updateConfig();
        }
    }

    EnvironmentVariableModel {
        id: envVarsModel
        onLoaded: {
            root.qtMEdiaBackend = getValue("QT_MEDIA_BACKEND");
            root.qtHwDecodingDevice = getValue("QT_FFMPEG_DECODING_HW_DEVICE_TYPES");
            root.vaapiDriver = getValue("LIBVA_DRIVER_NAME");
            root.vdpauDriver = getValue("VDPAU_DRIVER");
            root.qtDisableTexturesConversion = getValue("QT_DISABLE_HW_TEXTURES_CONVERSION");
            getPlasmaEnvVar("QT_MEDIA_BACKEND", value => {
                if (value !== null) {
                    root.qtMEdiaBackendOverride = value;
                }
            });
            getPlasmaEnvVar("QT_FFMPEG_DECODING_HW_DEVICE_TYPES", value => {
                if (value !== null) {
                    root.qtHwDecodingDeviceOverride = value;
                }
            });
            getPlasmaEnvVar("LIBVA_DRIVER_NAME", value => {
                if (value !== null) {
                    root.vaapiDriverOverride = value;
                }
            });
            getPlasmaEnvVar("VDPAU_DRIVER", value => {
                if (value !== null) {
                    root.vdpauDriverOverride = value;
                }
            });
            getPlasmaEnvVar("QT_DISABLE_HW_TEXTURES_CONVERSION", value => {
                if (value !== null) {
                    root.qtDisableTexturesConversionOverride = value;
                }
            });
        }
    }

    DayNightCycleController {
        id: dayNightCycleController
        mode: cfg_DayNightCycleMode
        sunriseTime: cfg_DayNightCycleSunriseTime
        sunsetTime: cfg_DayNightCycleSunsetTime
        transitionDuration: cfg_DayNightCycleTransitionDuration
        darkLightScheduleState: cfg_DarkLightScheduleState
        onDarkLightScheduleStateChanged: {
            if (dayNightCycleController.darkLightScheduleState != root.cfg_DarkLightScheduleState) {
                root.cfg_DarkLightScheduleState = dayNightCycleController.darkLightScheduleState;
            }
        }
    }

    Component.onCompleted: {
        videosModel.initModel(cfg_VideoUrls);
        getAudioDevicesModel();
        // Plasma < 6.4 can't scroll the page without an implicit height https://bugs.kde.org/show_bug.cgi?id=501584
        if (typeof appearanceRoot !== "undefined" && appearanceRoot.implicitHeight === 0) {
            const pageLayout = appearanceRoot.parentLayout.parent;
            appearanceRoot.implicitHeight = Qt.binding(() => pageLayout.implicitHeight);
        }
    }

    Kirigami.FormLayout {
        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Version:")
            Components.Header {
                Layout.fillHeight: true
            }
            Button {
                id: showWarning
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Warning")
                icon.name: "dialog-warning"
                hoverEnabled: true
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Click to show")
                ToolTip.visible: hovered
                Kirigami.Theme.inherit: false
                Kirigami.Theme.textColor: root.Kirigami.Theme.neutralTextColor
                Kirigami.Theme.highlightColor: root.Kirigami.Theme.neutralTextColor
                icon.color: Kirigami.Theme.neutralTextColor
                checkable: true
                font.bold: true
                font.weight: Font.Bold
            }
        }
        Component.onCompleted: {
            // align with parent form from wallpaper config page
            if (typeof appearanceRoot !== "undefined") {
                twinFormLayouts.push(appearanceRoot.parentLayout);
            }
        }
    }

    Kirigami.NavigationTabBar {
        id: tabBar
        Layout.fillWidth: true
        currentIndex: 0
        onCurrentIndexChanged: {
            root.currentTab = currentIndex;
        }
        maximumContentWidth: Math.min(600, root.width)

        actions: [
            Kirigami.Action {
                icon.name: "emblem-videos-symbolic"
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Videos")
                checked: tabBar.currentIndex === 0
            },
            Kirigami.Action {
                icon.name: "media-playback-start-symbolic"
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Playback")
                checked: tabBar.currentIndex === 1
            },
            Kirigami.Action {
                icon.name: "star-shape-symbolic"
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Desktop Effects")
                checked: tabBar.currentIndex === 2
            },
            Kirigami.Action {
                icon.name: "view-list-details"
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Advanced")
                checked: tabBar.currentIndex === 3
            },
            Kirigami.Action {
                icon.name: "emblem-favorite-symbolic"
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Donate")
                checked: tabBar.currentIndex === 4
            }
        ]
    }

    Kirigami.FormLayout {
        Item {
            Kirigami.FormData.isSection: true
        }

        CheckBox {
            id: debugEnabledCheckbox
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Enable debug:")
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Show information overlay and print debug messages to the system log")
            visible: root.currentTab === 3
        }

        Kirigami.InlineMessage {
            id: warningResources
            Layout.fillWidth: true
            type: Kirigami.MessageType.Warning
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Videos are loaded in RAM, bigger files will use more system resources!")
            visible: root.showWarningMessage
        }
        Kirigami.InlineMessage {
            id: warningCrashes
            Layout.fillWidth: true
            type: Kirigami.MessageType.Warning
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Crashes/Black screen? Try changing the Qt Media Backend to gstreamer.<br>To recover from crash remove the videos from the configuration using the command below in a terminal/tty then reboot:<br><strong><code>sed -i 's/^VideoUrls=.*$/VideoUrls=/g' $HOME/.config/plasma-org.kde.plasma.desktop-appletsrc $HOME/.config/kscreenlockerrc</code></strong>")
            visible: root.showWarningMessage
            actions: [
                Kirigami.Action {
                    icon.name: "view-readermode-symbolic"
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Qt Media backend instructions")
                    onTriggered: {
                        Qt.openUrlExternally("https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn?tab=readme-ov-file#black-video-or-plasma-crashes");
                    }
                }
            ]
        }
        Kirigami.InlineMessage {
            id: warningHwAccel
            Layout.fillWidth: true
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Make sure to enable Hardware video acceleration in your system to reduce CPU/GPU usage when videos are playing.")
            visible: root.showWarningMessage
            actions: [
                Kirigami.Action {
                    icon.name: "view-readermode-symbolic"
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Learn how")
                    onTriggered: {
                        Qt.openUrlExternally("https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn?tab=readme-ov-file#improve-performance-by-enabling-hardware-video-acceleration");
                    }
                }
            ]
        }

        Kirigami.Separator {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Hardware Video Decoding ")
            visible: root.currentTab === 3
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Positioning:")
            visible: root.currentTab === 0
            ComboBox {
                id: videoFillMode
                model: [
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Stretch"),
                        value: VideoOutput.Stretch
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Keep Proportions"),
                        value: VideoOutput.PreserveAspectFit
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Scaled and Cropped"),
                        value: VideoOutput.PreserveAspectCrop
                    }
                ]
                textRole: "text"
                valueRole: "value"
                onActivated: root.cfg_FillMode = currentValue
                Component.onCompleted: {
                    currentIndex = model.findIndex(mode => mode.value === root.cfg_FillMode);
                }
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Day-night switch:")
            visible: root.currentTab === 0

            ComboBox {
                id: dayNightCycleMode
                Layout.preferredWidth: 250
                model: [
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Disabled"),
                        value: Enum.DayNightCycleMode.Disabled,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "All videos will be played")
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Plasma style"),
                        value: Enum.DayNightCycleMode.PlasmaStyle,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current Plasma style's color scheme (light/dark)")
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Custom times"),
                        value: Enum.DayNightCycleMode.Time,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Set custom sunrise/sunset times")
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Day-night cycle"),
                        value: Enum.DayNightCycleMode.DayNightCycle,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Use KDE's Day-Night Cycle service")
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Always day"),
                        value: Enum.DayNightCycleMode.AlwaysDay,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Only play videos set to the day phase")
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Always night"),
                        value: Enum.DayNightCycleMode.AlwaysNight,
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Only play videos set to the night phase")
                    }
                ]
                textRole: "text"
                valueRole: "value"
                delegate: ItemDelegate {
                    id: delegate
                    required property var model
                    width: parent?.width ?? 0
                    text: model.text
                    highlighted: model.value === root.cfg_DayNightCycleMode
                    contentItem: Kirigami.TitleSubtitle {
                        title: delegate.text
                        subtitle: model.description
                        font: delegate.font
                        selected: delegate.highlighted || delegate.down
                        wrapMode: Text.WordWrap
                    }
                }
            }
            Item {
                implicitHeight: parent.height
                Layout.preferredWidth: Kirigami.Units.gridUnit
                Kirigami.Icon {
                    source: Qt.resolvedUrl("../icons/dayNight/" + ["night", "sunrise", "day", "sunset", "disabled"][dayNightCycleController.currentPhase] + ".svg")
                    fallback: "unknown"
                    anchors.centerIn: parent
                    implicitHeight: Kirigami.Units.iconSizes.smallMedium
                    implicitWidth: Kirigami.Units.iconSizes.smallMedium
                }
            }
            Button {
                visible: root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.DayNightCycle
                enabled: KConfig.KAuthorized.authorizeControlModule("kcm_nighttime") && dayNightCycleController.dayNightPlugin !== null
                text: i18ndc("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "@action:button Configure day-night cycle times", "Configure…")
                icon.name: "configure"
                onClicked: KCM.KCMLauncher.open("kcm_nighttime")
                Layout.preferredHeight: parent.height
            }
            Button {
                visible: root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.Time
                text: i18ndc("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "@action:button Configure custom day-night times", "Configure")
                icon.name: "configure"
                checkable: true
                checked: root.showCustomTimeControls
                onClicked: root.showCustomTimeControls = !root.showCustomTimeControls
                Layout.preferredHeight: parent.height
            }
        }
        Label {
            id: dayNightCyclePluginWarning
            visible: root.currentTab === 0 && root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.DayNightCycle && dayNightCycleController.dayNightPlugin === null
            color: Kirigami.Theme.negativeTextColor
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "⚠ The C++ plugin is not available, this feature will not work. Switch to the Smart Video Wallpaper Reborn package for your distribution if available, or build the plugin from source. See <a href='%1'>install instructions</a>.", "https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn#installing")
            wrapMode: Label.WordWrap
            font: Kirigami.Theme.smallFont
            onLinkActivated: Qt.openUrlExternally(link)
            Layout.fillWidth: true
            Layout.preferredWidth: 450
        }
        Components.TimePicker {
            id: dayNightCycleSunriseTime
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Sunrise:")
            visible: root.currentTab === 0 && root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.Time && root.showCustomTimeControls
        }
        Components.TimePicker {
            id: dayNightCycleSunsetTime
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Sunset:")
            visible: root.currentTab === 0 && root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.Time && root.showCustomTimeControls
        }

        SpinBox {
            id: dayNightCycleTransitionDuration
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Transition duration:")
            visible: root.currentTab === 0 && root.cfg_DayNightCycleMode == Enum.DayNightCycleMode.Time && root.showCustomTimeControls
            from: 1
            to: 60
            stepSize: 1
            editable: true
            readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

            validator: RegularExpressionValidator {
                regularExpression: dayNightCycleTransitionDuration.reExtractNum
            }
            textFromValue: function (value, locale) {
                return i18np("%1 minute", "%1 minutes", value);
            }
            valueFromText: function (text, locale) {
                return parseInt(text);
            }
        }

        // RowLayout {
        ButtonGroup {
            id: backgroundGroup
        }

        RowLayout {
            visible: root.currentTab === 0 && root.cfg_FillMode === VideoOutput.PreserveAspectFit
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Background:")
            RadioButton {
                id: blurRadioButton
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Blur")
                ButtonGroup.group: backgroundGroup
            }
            SpinBox {
                id: fillBlurRadius
                from: 0
                to: 145
                editable: true
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: fillBlurRadius.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "radius: %1px", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            Button {
                visible: root.cfg_FillBlurRadius > 64
                icon.name: "dialog-warning"
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Quality of the blur is reduced if value exceeds 64. Higher values may cause the blur to stop working!")
                hoverEnabled: true
                flat: true
                ToolTip.visible: hovered
                Kirigami.Theme.inherit: false
                Kirigami.Theme.textColor: root.Kirigami.Theme.neutralTextColor
                Kirigami.Theme.highlightColor: root.Kirigami.Theme.neutralTextColor
                icon.color: Kirigami.Theme.neutralTextColor
            }
        }
        RowLayout {
            visible: root.currentTab === 0 && root.cfg_FillMode === VideoOutput.PreserveAspectFit
            RadioButton {
                id: colorRadioButton
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Solid color")
                ButtonGroup.group: backgroundGroup
                checked: !root.cfg_FillBlur
            }
            KQuickControls.ColorButton {
                id: colorButton
                dialogTitle: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Select Background Color")
                ButtonGroup.group: backgroundGroup
            }
        }
        // }

        RowLayout {
            visible: root.currentTab === 1
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Change Wallpaper:")
            ComboBox {
                id: changeWallpaperModeComboBox
                model: [
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Never"),
                        value: Enum.ChangeWallpaperMode.Never
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Slideshow"),
                        value: Enum.ChangeWallpaperMode.Slideshow
                    },
                    {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "On a Timer"),
                        value: Enum.ChangeWallpaperMode.OnATimer
                    }
                ]
                textRole: "text"
                valueRole: "value"
                onActivated: root.cfg_ChangeWallpaperMode = currentValue
                Component.onCompleted: {
                    currentIndex = model.findIndex(mode => mode.value === root.cfg_ChangeWallpaperMode);
                }
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Automatically play the next video using the selected strategy. You can also change the wallpaper manually using <strong>Next Video</strong> from the Desktop right click menu.")
            }
        }

        RowLayout {
            visible: root.currentTab === 1 && changeWallpaperModeComboBox.currentIndex === Enum.ChangeWallpaperMode.OnATimer
            SpinBox {
                id: wallpaperTimerHours
                from: 0
                to: 12
                stepSize: 1
                editable: true
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: wallpaperTimerHours.reExtractNum
                }
                textFromValue: function (value, locale) {
                    return i18np("%1 hour", "%1 hours", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            SpinBox {
                id: wallpaperTimerMinutes
                from: 0
                to: 59
                stepSize: 1
                editable: true
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: wallpaperTimerMinutes.reExtractNum
                }
                textFromValue: function (value, locale) {
                    return i18np("%1 minute", "%1 minutes", value);
                }
                valueFromText: function (text, locale) {
                    return parseInt(text);
                }
            }
            SpinBox {
                id: wallpaperTimerSeconds
                from: (wallpaperTimerHours.value === 0 && wallpaperTimerMinutes.value === 0) ? 1 : 0
                to: 59
                stepSize: 1
                editable: true
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: wallpaperTimerSeconds.reExtractNum
                }
                textFromValue: function (value, locale) {
                    return i18np("%1 second", "%1 seconds", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[0]);
                }
            }
        }

        CheckBox {
            id: randomModeCheckbox
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Random order:")
            visible: root.currentTab === 1
        }

        CheckBox {
            id: resumeLastVideoCheckbox
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Resume last video on startup:")
            visible: root.currentTab === 1
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Speed:")
            visible: root.currentTab === 1
            Components.DoubleSpinBox {
                id: playbackRateGlobal
                from: 0.01 * multiplier
                to: 2 * multiplier
                value: root.cfg_PlaybackRate * multiplier
                stepSize: 0.01 * multiplier
                font.features: {
                    "tnum": 1
                }
                onValueModified: {
                    root.cfg_PlaybackRate = value / playbackRateGlobal.multiplier;
                }
            }
            Button {
                icon.name: "edit-undo-symbolic"
                flat: true
                onClicked: {
                    root.cfg_PlaybackRate = 1.0;
                }
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Reset to default")
                ToolTip.visible: hovered
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Crossfade (Beta):")
            visible: root.currentTab === 1
            CheckBox {
                id: crossfadeEnabledCheckbox
            }
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Duration:")
            }
            SpinBox {
                id: crossfadeDurationSpinBox
                enabled: crossfadeEnabledCheckbox.checked
                from: 0
                to: 99999
                stepSize: 100
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?,?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: crossfadeDurationSpinBox.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "%1ms", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            Button {
                icon.name: "dialog-information-symbolic"
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Adds a smooth transition between videos. <strong>Uses additional Memory and may cause playback isues when enabled.</strong>")
                highlighted: true
                hoverEnabled: true
                ToolTip.visible: hovered
                Kirigami.Theme.inherit: false
                flat: true
            }
        }

        RowLayout {
            visible: root.currentTab === 1
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Load ahead time:")
            SpinBox {
                id: loadAheadTimeSpinBox
                from: 0
                to: 2000
                stepSize: 100
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?,?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: loadAheadTimeSpinBox.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "%1ms", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Loads the next video before the current one finishes to prevent blank frames between videos. Increase this value if you still see them.")
            }
        }

        CheckBox {
            id: activeScreenOnlyCheckbx
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Filter windows:")
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "This screen only")
            visible: !root.isLockScreenSettings && root.currentTab === 1
        }

        ComboBox {
            id: pauseModeCombo
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pause:")
            model: [
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Maximized or full-screen windows"),
                    value: Enum.PauseMode.MaximizedOrFullScreen
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Full-screen windows"),
                    value: Enum.PauseMode.Fullscreen
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Active window"),
                    value: Enum.PauseMode.ActiveWindowPresent
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "At least one window is visible"),
                    value: Enum.PauseMode.WindowVisible
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Never"),
                    value: Enum.PauseMode.Never
                }
            ]
            textRole: "text"
            valueRole: "value"
            visible: !root.isLockScreenSettings && root.currentTab === 1
            onActivated: root.cfg_PauseMode = currentValue
            Component.onCompleted: {
                currentIndex = model.findIndex(mode => mode.value === root.cfg_PauseMode);
            }
        }

        ComboBox {
            id: muteModeCombo
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Mute:")
            model: root.muteModeModel
            textRole: "text"
            valueRole: "value"
            visible: root.currentTab === 1
            onActivated: root.cfg_MuteMode = currentValue
            Component.onCompleted: {
                currentIndex = model.findIndex(mode => mode.value === root.cfg_MuteMode);
            }
        }

        ComboBox {
            id: audioDeviceCombo
            visible: root.currentTab === 1 && root.cfg_MuteMode !== 5
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Audio device:")
            model: audioDevicesModel
            textRole: "description"
            valueRole: "id"
            onActivated: root.cfg_AudioOutputDevice = currentValue
            Component.onCompleted: {
                for (let i = 0; i < model.count; i++) {
                    if (model.get(i).id === root.cfg_AudioOutputDevice) {
                        currentIndex = i;
                        break;
                    }
                }
                return -1;
            }
        }

        RowLayout {
            visible: root.currentTab === 1 && root.cfg_MuteMode !== 5
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Volume:")
            }
            Slider {
                id: volumeSlider
                from: 0
                to: 1
            }
            Label {
                text: parseFloat(volumeSlider.value).toFixed(2)
            }
            Button {
                icon.name: "edit-undo-symbolic"
                flat: true
                onClicked: {
                    volumeSlider.value = 1.0;
                }
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Reset to default")
                ToolTip.visible: hovered
            }
        }

        RowLayout {
            visible: root.currentTab === 1 && root.cfg_MuteMode !== 5
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Audio fade in/out (seconds):")
            }
            SpinBox {
                id: audioFadeInOutDuration
                from: 0
                to: 10
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Gradually increase and decrease the volume at the beginning and end of videos. If crossfade is enabled, the final volume is a multiplication of the volume produced by the crossfade and the volume produced by the audio fade in/out.")
            }
        }

        ComboBox {
            id: blurModeCombo
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Blur:")
            model: root.blurModeModel
            textRole: "text"
            valueRole: "value"
            visible: root.currentTab === 1
            onActivated: root.cfg_BlurMode = currentValue
            Component.onCompleted: {
                currentIndex = model.findIndex(mode => mode.value === root.cfg_BlurMode);
            }
        }

        RowLayout {
            visible: root.currentTab === 1 && root.cfg_BlurMode !== 5
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Radius:")
            }
            SpinBox {
                id: blurRadiusSpinBox
                from: 0
                to: 145
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: blurRadiusSpinBox.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "%1px", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            Button {
                visible: blurRadiusSpinBox.visible && root.cfg_BlurRadius > 64
                icon.name: "dialog-warning"
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Quality of the blur is reduced if value exceeds 64. Higher values may cause the blur to stop working!")
                hoverEnabled: true
                flat: true
                ToolTip.visible: hovered
                Kirigami.Theme.inherit: false
                Kirigami.Theme.textColor: root.Kirigami.Theme.neutralTextColor
                Kirigami.Theme.highlightColor: root.Kirigami.Theme.neutralTextColor
                icon.color: Kirigami.Theme.neutralTextColor
            }
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Animation duration:")
            }
            SpinBox {
                id: blurAnimationDurationSpinBox
                from: 0
                to: 9999
                stepSize: 100
                font.features: {
                    "tnum": 1
                }

                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: blurAnimationDurationSpinBox.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nc("animation duration", "%1ms", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
        }

        ComboBox {
            id: alternativePlaybackRateMode
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Alternative speed:")
            model: [
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Maximized or full-screen windows"),
                    value: Enum.PauseMode.MaximizedOrFullScreen
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Full-screen windows"),
                    value: Enum.PauseMode.Fullscreen
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Active window"),
                    value: Enum.PauseMode.ActiveWindowPresent
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "At least one window is visible"),
                    value: Enum.PauseMode.WindowVisible
                },
                {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Never"),
                    value: Enum.PauseMode.Never
                }
            ]
            textRole: "text"
            valueRole: "value"
            visible: !root.isLockScreenSettings && root.currentTab === 1
            onActivated: root.cfg_AlternativePlaybackRateMode = currentValue
            Component.onCompleted: {
                currentIndex = model.findIndex(mode => mode.value === root.cfg_AlternativePlaybackRateMode);
            }
        }

        RowLayout {
            visible: root.currentTab === 1 && root.cfg_AlternativePlaybackRateMode !== 3
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Speed:")
            }
            Components.DoubleSpinBox {
                from: 0.01 * multiplier
                to: 2 * multiplier
                value: root.cfg_AlternativePlaybackRate * multiplier
                stepSize: 0.01 * multiplier
                font.features: {
                    "tnum": 1
                }
                onValueModified: {
                    root.cfg_AlternativePlaybackRate = value / multiplier;
                }
            }
            Button {
                icon.name: "edit-undo-symbolic"
                flat: true
                onClicked: {
                    root.cfg_AlternativePlaybackRate = 1.0;
                }
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Reset to default")
                ToolTip.visible: hovered
            }
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "On battery below:")
            visible: root.currentTab === 1
            SpinBox {
                id: pauseBatteryLevel
                from: 0
                to: 100
                font.features: {
                    "tnum": 1
                }
                readonly property regexp reExtractNum: /\D*?(-?\d*\.?\d*)\D*$/

                validator: RegularExpressionValidator {
                    regularExpression: pauseBatteryLevel.reExtractNum
                }

                textFromValue: function (value, locale) {
                    return i18nc("battery level e.g 10%", "%1%", value);
                }
                valueFromText: function (text, locale) {
                    return Number.fromLocaleString(locale, reExtractNum.exec(text)[1]);
                }
            }
            CheckBox {
                id: batteryPausesVideoCheckBox
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pause video")
            }

            CheckBox {
                id: batteryDisablesBlurCheckBox
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Disable blur")
            }
        }

        CheckBox {
            id: screenOffPausesVideoCheckbox
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pause on screen off:")
            visible: root.currentTab === 1
        }

        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Screen state command:")
            visible: screenOffPausesVideoCheckbox.checked && root.currentTab === 1
            TextField {
                id: screenStateCmdTextField
                placeholderText: root.cfg_ScreenStateCmdDefault
                text: root.cfg_ScreenStateCmd
                Layout.maximumWidth: 300
            }
            Button {
                icon.name: "dialog-information-symbolic"
                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "The command/script must return '0' (zero) or 'off' when the screen is off")
                highlighted: true
                hoverEnabled: true
                flat: true
                ToolTip.visible: hovered
                display: AbstractButton.IconOnly
            }
        }

        TextEdit {
            wrapMode: Text.Wrap
            Layout.maximumWidth: 400
            readOnly: true
            textFormat: TextEdit.RichText
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Control how the Desktop Effects (e.g Overview or Peek at Desktop) affect the wallpaper when they become active. Comma separated names.")
            color: Kirigami.Theme.textColor
            selectedTextColor: Kirigami.Theme.highlightedTextColor
            selectionColor: Kirigami.Theme.highlightColor
            visible: root.currentTab === 2
        }

        Components.CheckableValueListView {
            id: effectsPlayVideoInput
            Layout.maximumWidth: 400
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Play in:")
            visible: root.currentTab === 2
            model: effects.loadedEffects
        }

        Components.CheckableValueListView {
            id: effectsPauseVideoInput
            Layout.maximumWidth: 400
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pause in:")
            visible: root.currentTab === 2
            model: effects.loadedEffects
        }

        Components.CheckableValueListView {
            id: effectsShowBlurInput
            Layout.maximumWidth: 400
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Show blur in:")
            visible: root.currentTab === 2
            model: effects.loadedEffects
        }

        Components.CheckableValueListView {
            id: effectsHideBlurInput
            Layout.maximumWidth: 400
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Hide blur in:")
            visible: root.currentTab === 2
            model: effects.loadedEffects
        }

        Components.CheckableValueListView {
            id: effectsAlternativeSpeedInput
            Layout.maximumWidth: 400
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Alternative speed in:")
            visible: root.currentTab === 2
            model: effects.loadedEffects
        }

        Label {
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Currently enabled and <u><strong><font color='%1'>active</font></strong></u> Desktop Effects:", Kirigami.Theme.positiveTextColor)
            visible: root.currentTab === 2
        }

        Kirigami.AbstractCard {
            visible: root.currentTab === 2
            Layout.maximumWidth: 400
            Layout.preferredWidth: 400
            contentItem: ColumnLayout {
                Label {
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Select to copy")
                    font.pointSize: Kirigami.Theme.smallFont.pointSize
                    color: Kirigami.Theme.disabledTextColor
                }
                Flow {
                    Layout.fillWidth: true
                    spacing: Kirigami.Units.smallSpacing
                    Repeater {
                        model: effects.loadedEffects.sort()
                        Kirigami.SelectableLabel {
                            required property int index
                            required property string modelData
                            text: modelData
                            font.pointSize: Kirigami.Theme.smallFont.pointSize
                            font.weight: effects.activeEffects.includes(modelData) ? Font.Bold : Font.Normal
                            font.underline: effects.activeEffects.includes(modelData)
                            color: effects.activeEffects.includes(modelData) ? Kirigami.Theme.positiveTextColor : Kirigami.Theme.textColor
                            selectedTextColor: Kirigami.Theme.highlightedTextColor
                            selectionColor: Kirigami.Theme.highlightColor
                            rightPadding: Kirigami.Units.smallSpacing
                        }
                    }
                }
            }
        }

        ColumnLayout {
            spacing: Kirigami.Units.largeSpacing
            Label {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "See <a href=\"%1\">Improve performance by enabling Hardware Video Acceleration</a> for how to enable and verify if it's working.", "https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn?tab=readme-ov-file#improve-performance-by-enabling-hardware-video-acceleration")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
                onLinkActivated: link => Qt.openUrlExternally(link)
            }
            Label {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Everything in this page will also affect other programs running inside Plasma, make sure video playback still works after changing any of this.")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
                color: Kirigami.Theme.neutralTextColor
                font.bold: true
            }

            Label {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "A logout is needed to apply these changes!")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
                font.bold: true
            }

            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "In case of issues, you can delete <strong>%1</strong> and logout or reboot to undo all the changes.", envVarsModel.plasmaEnvFile)
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
                onLinkActivated: link => Qt.openUrlExternally(link)
                textFormat: Text.RichText
            }

            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "These settings only apply to the Desktop and Lock screen, for them to also work on the Login Screen copy <strong>$HOME/.config/plasma-workspace/env/luisbocanegra.smart.video.wallpaper.reborn.sh</strong> to <strong>/etc/profile.d/</strong> or copy its contents to <strong>/etc/environment</strong>.")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
                // onLinkActivated: link => Qt.openUrlExternally(link)
                textFormat: Text.RichText
            }

            Button {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Open containing folder")
                icon.name: "document-open-folder-symbolic"
                onClicked: {
                    dbusOpenContainingFolder.arguments = [envVarsModel.plasmaEnvFile, ""];
                    dbusOpenContainingFolder.call();
                }
                visible: root.currentTab === 3
            }

            Kirigami.Heading {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pick one based on the GPU(s) in your system")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
            }
            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Intel:<br>- FFmpeg + VA-API acceleration backend + iHD VA-API driver<br>- FFmpeg + Quick Sync acceleration backend<br>- FFmpeg + Vulkan acceleration backend if Intel is the primary renderer or the other GPU does not support it")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
            }
            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "AMD:<br>- FFmpeg + VA-API acceleration backend + radeonsi VA-API driver<br>- FFmpeg + Vulkan acceleration backend if AMD is the primary renderer or the other GPU does not support it")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
            }
            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "NVIDIA:<br>- FFmpeg + cuda acceleration backend<br>- FFmpeg + Vulkan acceleration backend if NVIDIA is the primary renderer or the other GPU does not support it")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
            }
            Kirigami.SelectableLabel {
                visible: root.currentTab === 3
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "CPU (disables hardware acceleration):<br>- FFmpeg + software acceleration backend")
                Layout.preferredWidth: 650
                wrapMode: Label.WordWrap
            }
        }

        ////////////////
        ButtonGroup {
            id: mediaBackendButtonGroup
            onClicked: {
                if (checkedButton) {
                    root.qtMEdiaBackendOverride = checkedButton.backend;
                    if (checkedButton.backend) {
                        envVarsModel.setPlasmaEnvVar("QT_MEDIA_BACKEND", checkedButton.backend);
                    } else {
                        envVarsModel.removePlasmaEnvVar("QT_MEDIA_BACKEND");
                    }
                }
            }
        }
        RowLayout {
            // By default Qt will use the FFmpeg backend, if it causes playback issues in your system try switching to the GStreamer backend instead.
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Media backend:")
            visible: root.currentTab === 3
            RadioButton {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")
                ButtonGroup.group: mediaBackendButtonGroup
                property string backend: ""
                checked: root.qtMEdiaBackend == backend
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "By default Qt will use the FFmpeg backend, if it causes playback issues in your system try switching to the GStreamer backend instead.<br><br>Make sure you have both backends installed in your system, on Arch the packages are <strong>qt6-multimedia-ffmpeg</strong> and <strong>qt6-multimedia-gstreamer</strong>")
            }
        }

        RadioButton {
            visible: root.currentTab === 3
            text: "FFmpeg"
            ButtonGroup.group: mediaBackendButtonGroup
            property string backend: "ffmpeg"
            checked: root.qtMEdiaBackend === backend
        }

        RadioButton {
            visible: root.currentTab === 3
            text: "GStreamer"
            ButtonGroup.group: mediaBackendButtonGroup
            property string backend: "gstreamer"
            checked: root.qtMEdiaBackend === backend
        }

        Kirigami.SelectableLabel {
            visible: root.currentTab === 3
            text: "QT_MEDIA_BACKEND<br>" + i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current value:") + " <strong>" + (root.qtMEdiaBackend || i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")) + "</strong>"
            font.pointSize: Kirigami.Theme.smallFont.pointSize
            color: Kirigami.Theme.disabledTextColor
        }
        ////////////////

        ////////////////
        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Hardware acceleration backend:")
            visible: root.currentTab === 3
            ComboBox {
                enabled: root.qtMEdiaBackendOverride !== "gstreamer" && root.qtMEdiaBackend !== "gstreamer"
                popup.width: width
                textRole: "label"
                valueRole: "value"
                // qmlformat off
                model: [
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Let the system decide"),
                        value: ""
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "CUDA"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "NVIDIA only"),
                        value: "cuda"
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Quick Sink Video"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Intel only"),
                        value: "qsv"
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Video Acceleration API (VA-API)"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Intel, AMD and NVIDIA with nvidia-vaapi-driver"),
                        value: "vaapi"
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "VDPAU"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Legacy, NVIDIA only"),
                        value: "vdpau"
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Vulkan"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "NVIDIA, Intel and AMD, needs GPU and driver support"),
                        value: "vulkan"
                    },
                    {
                        label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Software"),
                        description: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Uses the CPU for decoding. Improves format compatibility and uses less VRAM, but increases CPU usage"),
                        value: ","
                    }
                ]
                // qmlformat on
                onActivated: {
                    if (currentValue === "") {
                        envVarsModel.removePlasmaEnvVar("QT_FFMPEG_DECODING_HW_DEVICE_TYPES");
                    } else {
                        envVarsModel.setPlasmaEnvVar("QT_FFMPEG_DECODING_HW_DEVICE_TYPES", currentValue);
                        root.qtHwDecodingDeviceOverride = currentValue;
                    }
                }
                currentIndex: root.qtHwDecodingDevice ? indexOfValue(root.qtHwDecodingDevice) : 0
                delegate: ItemDelegate {
                    id: delegate
                    required property var model
                    width: parent?.width ?? 0
                    text: model.label
                    highlighted: model.value === root.cfg_DayNightCycleMode
                    contentItem: Kirigami.TitleSubtitle {
                        title: delegate.text
                        subtitle: model.description
                        font: delegate.font
                        selected: delegate.highlighted || delegate.down
                        wrapMode: Text.WordWrap
                    }
                }
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "You can use this to force a specific gpu, for example by setting <strong>vaapi</strong> to use an integrated Intel/AMD gpu instead of a dedicated NVIDIA gpu, which normally uses <strong>cuda</strong>.<br><br>It's important to note that this may not work with some setups, create an issue on GitHub or ping me on the Discord server if you need help.")
            }
        }

        Kirigami.SelectableLabel {
            visible: root.currentTab === 3
            text: "QT_FFMPEG_DECODING_HW_DEVICE_TYPES<br>" + i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current value:") + " <strong>" + (root.qtHwDecodingDevice || i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")) + "</strong>"
            font.pointSize: Kirigami.Theme.smallFont.pointSize
            color: Kirigami.Theme.disabledTextColor
        }
        ////////////////

        ////////////////
        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "VA-API driver:")
            visible: root.currentTab === 3
            ComboBox {
                model: [i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default"), "i965", "iHD", "nouveau", "nvidia", "radeonsi"]
                onActivated: {
                    if (currentIndex === 0) {
                        envVarsModel.removePlasmaEnvVar("LIBVA_DRIVER_NAME");
                    } else {
                        envVarsModel.setPlasmaEnvVar("LIBVA_DRIVER_NAME", currentValue);
                    }
                }
                currentIndex: root.vaapiDriver ? indexOfValue(root.vaapiDriver) : 0
                // enabled: root.qtHwDecodingDeviceOverride === "vaapi" || root.qtHwDecodingDevice === "vaapi"
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Select the VA-API driver to use. See the link at the top of this section for the required system packages.")
            }
        }

        Kirigami.SelectableLabel {
            visible: root.currentTab === 3
            text: "LIBVA_DRIVER_NAME<br>" + i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current value: ") + "<strong>" + (root.vaapiDriver || i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")) + "</strong>"
            font.pointSize: Kirigami.Theme.smallFont.pointSize
            color: Kirigami.Theme.disabledTextColor
        }
        ////////////////

        ////////////////
        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "VDPAU driver:")
            visible: root.currentTab === 3
            ComboBox {
                model: [i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default"), "va_gl", "nvidia"]
                onActivated: {
                    if (currentIndex === 0) {
                        envVarsModel.removePlasmaEnvVar("VDPAU_DRIVER");
                    } else {
                        envVarsModel.setPlasmaEnvVar("VDPAU_DRIVER", currentValue);
                    }
                }
                currentIndex: root.vdpauDriver ? indexOfValue(root.vdpauDriver) : 0
                // enabled: root.qtHwDecodingDeviceOverride === "vdpau" || root.qtHwDecodingDevice === "vdpau"
            }
            Kirigami.ContextualHelpButton {
                toolTipText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "NVIDIA (and older AMD) not recommended or supported on modern hardware")
            }
        }

        Kirigami.SelectableLabel {
            visible: root.currentTab === 3
            text: "VDPAU_DRIVER<br>" + i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current value: ") + "<strong>" + (root.vdpauDriver || i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")) + "</strong>"
            font.pointSize: Kirigami.Theme.smallFont.pointSize
            color: Kirigami.Theme.disabledTextColor
        }
        ////////////////

        ////////////////
        RowLayout {
            Kirigami.FormData.label: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Disable hardware textures conversion:")
            visible: root.currentTab === 3
            CheckBox {
                onCheckedChanged: {
                    if (checked) {
                        envVarsModel.setPlasmaEnvVar("QT_DISABLE_HW_TEXTURES_CONVERSION", 1);
                    } else {
                        envVarsModel.removePlasmaEnvVar("QT_DISABLE_HW_TEXTURES_CONVERSION");
                    }
                }
                checked: root.qtDisableTexturesConversionOverride === "1" || root.qtDisableTexturesConversion === "1"
            }
        }

        RowLayout {
            visible: root.currentTab === 3
            Label {
                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "GPU-based conversion for decoded and rendered video frames can significantly reduce CPU usage.<br>It is recommended to keep this disabled (unchecked) unless you encounter rendering issues like <a href='%1'>#104</a>, or log spam like the following:<br><code>eglCreateImage failed for plane 0 with error code 12300</code><br><code>vaExportSurfaceHandle failed</code>", "https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/104")
                font.pointSize: Kirigami.Theme.smallFont.pointSize
                onLinkActivated: Qt.openUrlExternally(link)
                wrapMode: Text.Wrap
                Layout.maximumWidth: 650
                textFormat: Text.RichText
            }
        }

        Kirigami.SelectableLabel {
            visible: root.currentTab === 3
            text: "QT_DISABLE_HW_TEXTURES_CONVERSION<br>" + i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Current value: ") + "<strong>" + (root.qtDisableTexturesConversion || i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "System default")) + "</strong>"
            font.pointSize: Kirigami.Theme.smallFont.pointSize
            color: Kirigami.Theme.disabledTextColor
        }
        ////////////////

        Component.onCompleted: {
            // align with parent form from wallpaper config page
            if (typeof appearanceRoot !== "undefined") {
                twinFormLayouts.push(appearanceRoot.parentLayout);
            }

            let candidate = root.parent;
            while (candidate) {
                if (candidate && candidate.hasOwnProperty("configDialog")) {
                    root.isLockScreenSettings = candidate.configDialog.toString().includes("ScreenLockerKcm");
                    break;
                }
                candidate = candidate.parent;
            }
        }
    }

    Components.Donate {
        visible: root.currentTab === 4
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.margins: Kirigami.Units.gridUnit
    }

    Item {
        Layout.fillHeight: true
        visible: root.currentTab !== 0
    }

    Kirigami.Separator {
        Layout.fillWidth: true
        visible: root.currentTab === 0
    }

    Component {
        id: inlineMessageComponent
        Kirigami.InlineMessage {
            visible: true
            width: dropArea.width
            type: Kirigami.MessageType.Information
            showCloseButton: true
            Timer {
                running: true
                interval: 5000
                onTriggered: parent.destroy()
            }
        }
    }

    DropArea {
        id: dropArea
        clip: true
        onEntered: drag => {
            if (drag.hasUrls) {
                drag.accept();
            }
        }
        onDropped: drop => {
            const validUrls = drop.urls.filter(url => {
                url = url.toString();
                const isValid = validDropExtensions.some(ext => url.endsWith(ext));
                if (!isValid) {
                    inlineMessageComponent.createObject(messagesList, {
                        text: `${url.toString()} invalid extension`,
                        type: Kirigami.MessageType.Warning
                    });
                }
                return isValid;
            });
            validUrls.forEach(function (url) {
                url = url.toString();
                if (videosModel.fileExists(url)) {
                    inlineMessageComponent.createObject(messagesList, {
                        text: `${url.toString()} already exists`
                    });
                } else {
                    videosModel.addItem(url);
                }
            });
        }
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: root.currentTab === 0
        Rectangle {
            anchors.fill: parent
            Kirigami.Theme.inherit: false
            Kirigami.Theme.colorSet: Kirigami.Theme.View
            color: Kirigami.Theme.backgroundColor
        }
        Kirigami.PlaceholderMessage {
            visible: videosModel.model.count === 0
            anchors.centerIn: parent
            width: parent.width - Kirigami.Units.gridUnit * 2
            icon.name: "edit-none"
            text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "No items found \n add or drop some files")
        }
        ColumnLayout {
            id: messagesList
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            z: 2
        }
        ScrollView {
            anchors.fill: parent
            ListView {
                id: list
                model: videosModel.model
                clip: true
                spacing: 0
                headerPositioning: ListView.OverlayHeader
                header: Kirigami.InlineViewHeader {
                    width: list.width
                    text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Videos")
                    ToolButton {
                        icon.name: "view-list-details-symbolic"
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Actions…")
                        onPressed: actionsMenu.opened ? actionsMenu.close() : actionsMenu.open()
                        Menu {
                            id: actionsMenu
                            y: parent.height
                            MenuItem {
                                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Disable all")
                                icon.name: "window-close-symbolic"
                                onClicked: videosModel.disableAll()
                            }
                            MenuItem {
                                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Enable all")
                                icon.name: "checkmark-symbolic"
                                onClicked: videosModel.enableAll()
                            }
                            MenuItem {
                                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Swap enabled state")
                                icon.name: "media-playlist-shuffle-symbolic"
                                onClicked: videosModel.toggleAll()
                            }
                            MenuItem {
                                text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Remove all")
                                icon.name: "list-remove-all-symbolic"
                                onClicked: {
                                    confirmationDialog.title = i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Remove all media?");
                                    confirmationDialog.callback = () => {
                                        videosModel.clear();
                                    };
                                    confirmationDialog.open();
                                }
                            }
                        }
                    }
                    ToolButton {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pick a file…")
                        icon.name: "document-open"
                        onClicked: fileDialog.open()
                    }
                    ToolButton {
                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Enter path or url")
                        icon.name: "document-import-symbolic"
                        onClicked: videosModel.addItem()
                    }
                }
                delegate: Item {
                    id: itemDelegate
                    readonly property var view: ListView.view
                    required property int index
                    required property string filename
                    required property bool enabled
                    required property real playbackRate
                    required property real alternativePlaybackRate
                    required property bool loop
                    required property int dayNightPhase
                    required property var model
                    readonly property string icon: Qt.resolvedUrl("../icons/dayNight/" + ["night", "sunrise", "day", "sunset", "disabled"][dayNightPhase] + ".svg")
                    // qmlformat off
                    readonly property string displayText: [
                        i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Night"),
                        i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Sunrise"),
                        i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Day"),
                        i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Sunset"),
                        i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Disabled")
                    ][dayNightPhase]
                    // qmlformat on
                    readonly property bool isPhase: itemDelegate.dayNightPhase !== Enum.DayNightPhase.Unknown
                    implicitWidth: ListView.view.width
                    implicitHeight: delegate.height
                    ItemDelegate {
                        id: delegate
                        implicitWidth: itemDelegate.implicitWidth
                        // There's no need for a list item to ever be selected
                        down: false
                        highlighted: false
                        background: Item {}
                        contentItem: RowLayout {
                            Kirigami.Theme.inherit: false
                            Kirigami.Theme.colorSet: root.Kirigami.Theme.View
                            Kirigami.ListItemDragHandle {
                                visible: itemDelegate.view.count > 1
                                listItem: delegate
                                listView: itemDelegate.view
                                onMoveRequested: (oldIndex, newIndex) => {
                                    videosModel.moveItem(oldIndex, newIndex, 1);
                                }
                            }
                            Button {
                                flat: true
                                hoverEnabled: true
                                icon.name: "quickview-symbolic"
                                onHoveredChanged: {
                                    if (hovered) {
                                        videoPreview.playerSource = itemDelegate.model;
                                    } else {
                                        videoPreview.playerSource = null;
                                    }
                                }
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Preview")
                            }
                            Button {
                                icon.name: itemDelegate.enabled ? "checkmark-symbolic" : "dialog-close-symbolic"
                                checkable: true
                                checked: itemDelegate.enabled
                                highlighted: itemDelegate.enabled
                                onCheckedChanged: videosModel.updateItem(itemDelegate.index, "enabled", checked)
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Whether or not this video will be played")
                            }
                            RowLayout {
                                enabled: itemDelegate.enabled
                                HoverHandler {
                                    id: filenameHoverHandler
                                    enabled: itemDelegate.enabled
                                }
                                Label {
                                    id: filenamePreview
                                    text: itemDelegate.filename
                                    elide: Text.ElideRight
                                    Kirigami.Theme.inherit: true
                                    visible: (!filenameHoverHandler.hovered && !filenameTextField.cursorVisible) && itemDelegate.filename !== ""
                                    Layout.fillWidth: true
                                    Layout.leftMargin: filenameTextField.padding ?? 6
                                }
                                TextField {
                                    id: filenameTextField
                                    text: itemDelegate.filename
                                    placeholderText: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Local file or static url")
                                    visible: !filenamePreview.visible
                                    onTextChanged: videosModel.updateItem(itemDelegate.index, "filename", text)
                                    Kirigami.Theme.inherit: true
                                    Layout.fillWidth: true
                                    ToolTip.delay: 1000
                                    ToolTip.visible: hovered
                                    ToolTip.text: placeholderText
                                    Component.onCompleted: {
                                        if (!text) {
                                            filenameTextField.forceActiveFocus();
                                        }
                                    }
                                }
                            }

                            Components.DoubleSpinBox {
                                id: playbackRate
                                from: 0
                                to: 2 * multiplier
                                value: itemDelegate.playbackRate * multiplier
                                stepSize: 0.01 * multiplier
                                enabled: itemDelegate.enabled
                                font.features: {
                                    "tnum": 1
                                }
                                onValueModified: {
                                    videosModel.updateItem(itemDelegate.index, "playbackRate", value / playbackRate.multiplier);
                                }
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Playback speed for this video. Minimum accepted is 0.01, set to 0.0 to ignore this setting.")
                            }

                            Components.DoubleSpinBox {
                                from: 0
                                to: 2 * multiplier
                                value: itemDelegate.alternativePlaybackRate * multiplier
                                stepSize: 0.01 * multiplier
                                enabled: itemDelegate.enabled
                                font.features: {
                                    "tnum": 1
                                }
                                onValueModified: {
                                    videosModel.updateItem(itemDelegate.index, "alternativePlaybackRate", value / multiplier);
                                }
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Alternative playback speed for this video. Minimum accepted is 0.01, set to 0.0 to ignore this setting.")
                            }

                            Button {
                                enabled: itemDelegate.enabled
                                contentItem: Item {
                                    implicitHeight: Kirigami.Units.gridUnit * 2
                                    Kirigami.Icon {
                                        source: itemDelegate.icon
                                        fallback: "unknown"
                                        anchors.centerIn: parent
                                        implicitHeight: Kirigami.Units.iconSizes.smallMedium
                                        implicitWidth: Kirigami.Units.iconSizes.smallMedium
                                        isMask: true
                                    }
                                }
                                checkable: true
                                checked: itemDelegate.isPhase
                                onClicked: {
                                    videosModel.updateItem(itemDelegate.index, "dayNightPhase", (itemDelegate.dayNightPhase + 1) % 5);
                                    checked = itemDelegate.isPhase;
                                }
                                Layout.fillHeight: true
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Phase of the day at which this video will play. If set to <strong>Disabled</strong> the video will play regardless of the current phase. <br>Current: <strong>%1</strong>", itemDelegate.displayText)
                            }

                            Button {
                                icon.name: "media-repeat-single-symbolic"
                                checkable: true
                                checked: itemDelegate.loop
                                enabled: itemDelegate.enabled
                                highlighted: itemDelegate.loop
                                onCheckedChanged: videosModel.updateItem(itemDelegate.index, "loop", checked)
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "If enabled the video will repeat instead of playing the next one.<br>Use <strong>Next Video</strong> from the Desktop right click menu to play the next video in the list.")
                            }
                            Button {
                                icon.name: "document-open"
                                enabled: itemDelegate.enabled
                                onClicked: {
                                    root.editingIndex = itemDelegate.index;
                                    fileDialog.open();
                                }
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pick a file")
                            }
                            Button {
                                icon.name: "overflow-menu-symbolic"
                                onPressed: mediaMenu.opened ? mediaMenu.close() : mediaMenu.open()
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "More actions")
                                Menu {
                                    id: mediaMenu
                                    y: parent.height
                                    MenuItem {
                                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Open in default application…")
                                        icon.name: "document-preview-symbolic"
                                        onClicked: {
                                            Qt.openUrlExternally(itemDelegate.filename);
                                        }
                                    }
                                    MenuItem {
                                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Open containing folder")
                                        icon.name: "document-open-folder-symbolic"
                                        onClicked: {
                                            dbusOpenContainingFolder.arguments = [itemDelegate.filename, ""];
                                            dbusOpenContainingFolder.call();
                                        }
                                    }
                                    MenuItem {
                                        text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Play this file only (disable all others)")
                                        icon.name: "media-playback-start-symbolic"
                                        onClicked: videosModel.disableAllOthers(itemDelegate.index)
                                    }
                                }
                            }
                            Button {
                                icon.name: "list-remove-symbolic"
                                icon.color: Kirigami.Theme.negativeTextColor
                                onClicked: {
                                    confirmationDialog.title = i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Remove media?");
                                    confirmationDialog.callback = () => {
                                        videosModel.removeItem(itemDelegate.index, 1);
                                    };
                                    confirmationDialog.open();
                                }
                                Layout.fillHeight: true
                                Layout.preferredWidth: height
                                Kirigami.Theme.inherit: true
                                ToolTip.delay: 1000
                                ToolTip.visible: hovered
                                ToolTip.text: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Remove from list")
                            }
                        }
                    }
                }
            }
        }
        Rectangle {
            id: videoPreview
            property var playerSource: null
            height: Math.floor(Math.min(dropArea.height * 0.8, 600))
            width: Math.floor(Math.min(dropArea.width * 0.8, 1024))
            anchors.centerIn: parent
            Kirigami.Theme.inherit: false
            Kirigami.Theme.colorSet: Kirigami.Theme.View
            color: Kirigami.Theme.backgroundColor
            radius: Kirigami.Units.cornerRadius
            visible: false
            border.color: Kirigami.ColorUtils.tintWithAlpha(Kirigami.Theme.backgroundColor, Kirigami.Theme.textColor, Kirigami.Theme.frameContrast)
            border.width: 1

            onPlayerSourceChanged: {
                if (playerSource) {
                    previewTimer.restart();
                } else {
                    previewTimer.stop();
                    videoPreview.visible = false;
                    previewPlayer.playerSource = Utils.createVideo("");
                }
            }
            Timer {
                id: previewTimer
                interval: Kirigami.Units.veryLongDuration
                onTriggered: {
                    previewPlayer.playerSource = videoPreview.playerSource;
                    previewPlayer.play();
                    videoPreview.visible = true;
                }
            }
            Rectangle {
                anchors.fill: parent
                anchors.margins: 4
                color: root.cfg_BackgroundColor
                clip: true
                VideoPlayer {
                    id: previewPlayer
                    playerSource: Utils.createVideo("")
                    shouldPlay: true
                    debugEnabled: true
                    anchors.fill: parent
                    crossfadeEnabled: false
                    loops: MediaPlayer.Infinite
                    audioFadeInOutDuration: root.cfg_AudioFadeInOutDuration * 1000
                    fillBlur: root.cfg_FillBlur
                    fillMode: root.cfg_FillMode
                }
            }
        }
    }

    FileDialog {
        id: fileDialog
        fileMode: root.editingIndex === -1 ? FileDialog.OpenFiles : FileDialog.OpenFile
        title: i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Pick a video file")
        nameFilters: [i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "Video files") + " (*.mp4 *.mpg *.ogg *.mov *.webm *.flv *.matroska *.avi *wmv *.gif)", i18nd("plasma_wallpaper_luisbocanegra.smart.video.wallpaper.reborn", "All files") + " (*)"]
        onAccepted: {
            for (let file of fileDialog.selectedFiles) {
                file = file.toString();
                if (videosModel.fileExists(file)) {
                    continue;
                }

                if (root.editingIndex !== -1) {
                    videosModel.updateItem(root.editingIndex, "filename", file);
                    root.editingIndex = -1;
                } else {
                    videosModel.addItem(file);
                }
            }
        }
    }

    Kirigami.PromptDialog {
        id: confirmationDialog
        title: "Remove all media?"
        property var callback
        standardButtons: Kirigami.Dialog.Ok | Kirigami.Dialog.Cancel
        onAccepted: {
            callback();
        }
    }

    DBusMethodCall {
        id: dbusOpenContainingFolder
        service: "org.freedesktop.FileManager1"
        iface: "org.freedesktop.FileManager1"
        objectPath: "/org/freedesktop/FileManager1"
        method: "ShowItems"
    }
}

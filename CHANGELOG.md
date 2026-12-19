# Changelog

## [2.18.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.17.0...v2.18.0) (2026-12-19)


### Features

* add 'Full-screen window' option to pause, mute, blur and altrate modes ([d1fb2ed](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d1fb2ed3af27bf3d0a448ea19983557da680a8a2))
* allow software video decoding for the FFmpeg media backend ([fe6e07b](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/fe6e07b7111db14497cda6eb91c4e3c5ec368344)), closes [#342](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/342)


### Bug Fixes

* 'maximized or fullscreen' not checking fullscreen in some places ([1aedf56](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1aedf56fafd3933a87ed2fbe4725cbc71cdcc954))
* cuda hardware acceleration backend is for NVIDIA GPUs only ([1d7a158](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1d7a158a9ff1cf0e839fb45377130d46ff4d4f3a))
* stop gdbus monitor when the signal script exits ([80eef9b](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/80eef9b3639f46124d5026ac17a74e04b948a0a2))
* video preview only plays one video ([69386b6](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/69386b68831285e4821d5cce4bae915d5bb67cde))

## [2.17.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.16.0...v2.17.0) (2026-11-06)


### Features

* Update French (fr_FR) translation ([#328](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/328)) ([e31379a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e31379a8bf4550ece591b0ef6306ae3ec4f02dd7))


### Bug Fixes

* do not hardcode intel_backlight or call kscreen-doctor without a display ([1ee2ff3](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1ee2ff30bd82f2bf0d4226d0ce0cf328870d4c32))
* don't create audio stream when mute is set to always ([23ac9b3](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/23ac9b37d8685040edf4c1ee91a022581ff65ad5))
* preserve executable bit of gdbus_get_signal.sh when installing ([#332](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/332)) ([0b4beb8](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/0b4beb873850d5a857fe35af9d63571d9df35e63))
* video restarts when it should loop seamlessly ([bce3c4e](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/bce3c4eadd54e87e4105a17ecfd6c7e9f88fb7aa)), closes [#331](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/331)

## [2.16.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.15.0...v2.16.0) (2026-10-04)


### Features

* Update Japanese and zh_CN Language ([#322](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/322)) ([865a20a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/865a20aded54a854afcacbd00ed23a6c5fc0e105))


### Bug Fixes

* video end triggering next instead of looping in timer mode ([#326](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/326)) ([8de0d35](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/8de0d35cbabab41d07ea8935fcf9563b96e820e7)), closes [#324](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/324)

## [2.15.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.14.1...v2.15.0) (2026-09-20)


### Features

* add button to show video preview on hover ([5464c21](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/5464c212f6bfc3b06c26280627f811c324ac9832)), closes [#188](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/188)
* add day-night cycle ([#233](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/233)) ([420afbc](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/420afbcfe1f43a78dc9d4b4976a8b0008a95ecfe))
* add French translation ([beabd6f](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/beabd6f670c73a71ce6085374b0dcfb7a1b3c1ea))
* audio fade in and out ([7cbb79a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7cbb79afa385ed6ff13c99fe699b1e6c7513cea1)), closes [#270](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/270)
* crossfade animation is now cubic instead of linear ([#312](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/312)) ([85626ea](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/85626eab232e0924b6caaa8debcf423f905bcace))
* load ahead time to work around blank frames between videos [#208](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/208) ([e4e6281](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e4e628137fc269831294dde15a06bcf607ee74e4))
* resume playback on windowaperture effect (Peek at/Show desktop) ([30b6f8f](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/30b6f8ffa952dce31a21566b59878c2ea381d8c0)), closes [#37](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/37) [#101](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/101)
* video decoding configuration ([c049ad9](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/c049ad9f20534c3ebdfabe5e56b04e6ec4f8d5f0))


### Bug Fixes

* day-night cycle detection on startup ([638994a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/638994a9e64eff7a1762bcd17e777f27198b2a03))
* day-night phase button checked state ([09059f1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/09059f1a7d045fa809e0ef376ae9afe61d75ccb4))
* enable clipping for DropArea ([3e597d6](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/3e597d6f73a3091e25b638259adbab30bfbb7ea9)), closes [#268](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/268)
* gdbus_get_signal.sh leaking tail processes on every ScreenSaver signal ([e4cc9cd](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e4cc9cd6e36c119dcbd278d3942ba90bea65a736)), closes [#267](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/267)
* not looping if crossfade is enabled with a single video ([e15e000](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e15e000615b98de64ae63fc5fd7db878d39c0736))
* pause on fullscreen window not working ([01e54ce](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/01e54ceee16decb1c5e60dd10fce0764815b7582))
* undefined wallpaper property error ([f4c5cdf](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/f4c5cdfa04d584d10677b65aecdd0b0079646943))
* window tracking in Plasma 6.7 ([c80ad8d](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/c80ad8d8aff75f5329e3393fc002f82b35d57c44))

## [2.14.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.14.0...v2.14.1) (2026-08-19)


### Bug Fixes

* videos not playing in the lock and login screen ([beeb946](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/beeb946bd0ff8f084e29e6ed722c1059f4a794b0))

## [2.14.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.13.0...v2.14.0) (2026-08-01)


### Features

* add zh_TW translation ([0f68993](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/0f6899391b7c5e61c0bf157c44c7af474cdbe1a9))
* pause video on inactive Plasma Activities ([132e7c1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/132e7c1caf0ada167e7385d6b3fd52ccadaa7087))
* update Russian translation ([d9ce594](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d9ce594f91693eb6ee6ef0cf38cfa08bd8ad7023))


### Bug Fixes

* binding loop in seconds SpinBox ([c6462da](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/c6462dab63b51c0922d3197529e09a4829d3f86c))
* ComboBox currentValue is read-only in Qt 6.9 and older ([537a800](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/537a800176d00db99ad31f283913a0b83b29f9c2))
* handle missing `loop` property in the configuration after updating from an older version ([1c945fc](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1c945fc867febc3a4917a39f05f48dbd5812970a))
* prevent JSON parsing error on empty configuration ([3e136a0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/3e136a0c54e6fdb2b5de1354d17ddd474607d2d1))

## [2.13.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.12.0...v2.13.0) (2026-04-02)


### Features

* add Japanese Translation ([#260](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/260)) ([c65bb5b](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/c65bb5b0301db7aa561544f8f53feba5f920be55))


### Bug Fixes

* sync context menu play/pause state ([d51ec64](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d51ec64c3a86a6f6089dac10abe180afd76d0b8d))

## [2.12.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.11.0...v2.12.0) (2026-03-21)


### Features

* add simplified Chinese translation ([#250](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/250)) ([e83c594](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e83c594f3e3987e9729b5e1c122e5257877e8c8d))

## [2.11.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.10.0...v2.11.0) (2026-03-08)


### Features

* manual audio device selector ([#237](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/237)) ([3df152f](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/3df152f779745db25acb8240881ba3db4631a7a6))
* update Dutch translation ([#234](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/234)) ([eb9e98b](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/eb9e98bbacd2af647dca1aee5b01510be18f1ead))

## [2.10.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.9.0...v2.10.0) (2026-02-10)


### Features

* add kscreen-doctor to screen off detection command ([8aa0bf4](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/8aa0bf45c3fd8d00ad436107511325197ff6681f))
* alternative playback speed ([73fc437](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/73fc437a281549feb16eb66276f2227afc01c9b3))
* update Spanish translation ([e05aff8](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e05aff8d54cf301d6fef4a87457cd6ae19796abd))


### Bug Fixes

* add domain to translatable strings ([41dbc0a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/41dbc0abcd49af3e28d603c6efa023b7e9b37e1f))
* add missing executable permission in install.sh ([9bbb71f](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9bbb71f1b4982bf4d8848447f1ed13867a8bf995))
* inform about KDE Store version removal on install.sh ([aff251a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/aff251a7089cb9856611963b3c0c1a15a03263fe))
* limit minimum playback speed to 0.01 ([9acb60d](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9acb60da9f5e316a052a25b5300a15f3e312082e))
* race condition in screen state monitoring ([aa9b3d5](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/aa9b3d55f8b9b5dbd4c2271530449e0089b24e65))
* recover command ([06923ba](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/06923ba7bedc6e02461d7c65b67d4a96b49f72a4))
* remove url from translatable string ([7776f49](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7776f49de5d15c163206f861909c6276bc3e753e))
* stop dbus signal monitor when switching to other wallpaper plugin ([4602b65](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/4602b65586ed602b1ba316841886a7cb5d7424d4))
* stuttering due to unique commands in executable datasource ([cf101b5](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/cf101b552fc0b647fc277ddc554918c7167f8dc3))

## [2.9.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.8.1...v2.9.0) (2026-01-13)


### Features

* fill background with blur when using Keep Proportions positioning ([7e952c9](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7e952c91098592a3c5fc4529c62f86d184a1f3a1))
* misc settings UI adjustments ([1fb5146](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1fb5146a74add9c389c4804832418f63f7d60fdd))


### Bug Fixes

* version fetching in wallpaper settings ([5059bd8](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/5059bd8857c8d81a23eed128275fb6e1cf751733))

## [2.8.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.8.0...v2.8.1) (2025-12-26)


### Bug Fixes

* extra comma in desktop effects text field ([7a510ce](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7a510cec0e67d4dea667b1a66a12d3fdb4ef2c78))

## [2.8.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.7.1...v2.8.0) (2025-12-10)


### Features

* add seconds picker to timed wallpaper change ([528fe0a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/528fe0afeb397a813b808f538bb980cf36b91b17))


### Bug Fixes

* timer restarts on video pause ([552e4ab](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/552e4ab10719d976cfe87acd9362460a197f4c68))

## [2.7.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.7.0...v2.7.1) (2025-12-03)


### Bug Fixes

* disabled videos continue playing after pause/play event ([76d7373](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/76d737351981fab5953ca2e4451575b80134b45c))
* video incorretly unpauses when timer ends ([7edfbd4](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7edfbd46f8ed699b2f8b9aeed9b30748f54a2180))

## [2.7.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.6.0...v2.7.0) (2025-11-21)


### Features

* drag and drop to add files ([c84397f](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/c84397f15bfecd3fb6ae12053c64090c41ef0f64))
* open containing folder from videos list ([d023f6a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d023f6ad6c97f81589c12d9eb77e0a10191f5751))
* play single file only (disable all others) ([d4ef482](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d4ef48285d00384a20b1e3058066dfdcec1e8796))
* preview files in default application ([a563319](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/a56331936b12fdbd940e34041447d4281d780ebe))
* quick actions to disable/enable/remove/toggle videos ([f68e593](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/f68e59313fcdf853659804ed72d13898582b2e09))
* use a list view to manage the videos ([6cc1105](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/6cc11053a481e72e6043c957ccef357a9d5432e9))

## [2.6.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.5.1...v2.6.0) (2025-11-15)


### Features

* clarify how to use 'Next video' option in video settings dialog ([e566f03](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/e566f034c3f507e0e0565cbd2fb96e7a85710950))


### Bug Fixes

* old video keeps playing when switching to another single video ([74b1c0e](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/74b1c0e6c5ee1f0ff44fd550add83282002853d9))

## [2.5.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.5.0...v2.5.1) (2025-11-07)


### Bug Fixes

* debug info always visible ([51365b3](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/51365b3ede4f881b33e577cc93a34625b0ebc569))

## [2.5.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.4.0...v2.5.0) (2025-11-06)


### Features

* allow to replace videos in the list ([af49f21](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/af49f2171eae62a2f478481a35c9924f0a6e530a))


### Bug Fixes

* blur stacking order and disable when there are no videos ([00c78f3](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/00c78f39faea5ebad7d5afc41b0b61e10e25d7bf))
* Lockscreen crash when using gstreamer ([#172](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/172)) ([20a8469](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/20a8469cdc1e3199b9f0aadc300206bfb78dbff6))

## [2.4.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.3.2...v2.4.0) (2025-10-31)


### Features

* add GIF format to the file picker ([8f0fa92](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/8f0fa92112548ce20f5093d39038ebf5c73a5877))
* allow to disable resuming last playing video on startup ([9d30331](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9d30331ac804859f0635f2383642ce46e33c3032))
* allow to loop specific videos until manual skip ([dde9a80](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/dde9a80930ddad600865313475c2ff304b3fe066))
* switch videos only after a global fixed duration  ([#163](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/163)) ([9706d35](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9706d35d537c58f9d2fea2c5ba66eddaaccf49eb))


### Bug Fixes

* first video not random ([824aa46](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/824aa46683bf9156583064f8c60827d5915470d9))

## [2.3.2](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.3.1...v2.3.2) (2025-06-20)


### Bug Fixes

* check empty callback in DBusFallBack ([07ef926](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/07ef926b6d65ffd859799bc8d30cd498c8472bb5))

## [2.3.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.3.0...v2.3.1) (2025-06-15)


### Bug Fixes

* make gdbus fallback actually work ([7154ff4](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/7154ff4a23b70f56696d23cb9f9a4b9cff905c26))
* undefined and invalid global property errors ([1108dc0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/1108dc0a995695f2507681827834472317136de8))
* unfiltered video config on startup ([eda0786](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/eda07864bfa1a817d3fe345f134c57f08976e143))

## [2.3.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.2.0...v2.3.0) (2025-04-30)


### Features

* improve settings UI/UX ([9b76ca4](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9b76ca417c40653ca405765e72a2493b50b5cf97))
* skip crossfade on manual switch and use a smoother easing type ([a41977a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/a41977a94cc870cb51f01361553ff3fc62efa5a9))

## [2.2.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.1.0...v2.2.0) (2025-04-17)


### Features

* add option to disable automatic switch to next video ([4bab06d](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/4bab06d889d442d1bb730399de07a5f3fbb39188))


### Bug Fixes

* add missing bits from refactor ([edc1f0c](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/edc1f0c23bbaf5352261871b04602cc9a8e09773))
* hide next video action when there is only one video ([9b1f0bb](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/9b1f0bb2e1fc844b765669fed079947c777482d3))

## [2.1.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v2.0.0...v2.1.0) (2025-03-16)


### Features

* allow setting custom playback speed per video ([6e2e649](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/6e2e649e7788767d4e04471a0e13ae3fb92facf4))


### Bug Fixes

* black media player on fresh install ([8a524e4](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/8a524e4c75d7dbdf47ffbf273a72da52dc8ef0f5))

## [2.0.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v1.1.1...v2.0.0) (2025-02-26)


### ⚠ BREAKING CHANGES

* if you had audio enabled you will have to re-enable it
* due to changes in the configuration format you may need to reconfigure blur option

### Features

* Add first transtations in pt_BR ([f901dc7](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/f901dc71da60508c97e9be3ee789d18d2458eec2))
* Chance transtation package info ([fb6e131](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/fb6e1310edf23455c8c474e8a8ee09b406bd2f15))
* more translations ([5a24045](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/5a240454c92e10bf66392c831286214ee26685b0))
* mute audio based on window maximized/active/shown state ([5570235](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/557023577798464f463f65a8e7ea34842d4bf077))
* right click on Desktop  to change/play/pause/mute video ([3fe6d77](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/3fe6d7728a45f95c2cad4583722e1ac6a93dcb44))


### Code Refactoring

* simplify blur and pause configuration logic ([5618e7d](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/5618e7d08a5498e2f7e1841939182876c996400c))

## [1.1.1](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v1.1.0...v1.1.1) (2025-02-14)


### Bug Fixes

* lock screen mode detection for all wallpaper configuring methods ([4ff5627](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/4ff56278a9bdb0a2a2a97056d39ac2b663ff7698))

## [1.1.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v1.0.0...v1.1.0) (2025-02-08)


### Features

* always pause video for Desktop wallpaper when screen is locked ([f61d9ca](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/f61d9ca11418c467537823b439278fc9124e4f85))
* automatically detect lock screen mode ([8942721](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/8942721c4d1d42769bd67911edbe3d0b8c26c019))
* resume from last playing video on login/lock ([328bb48](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/328bb48a536acdbd1b7124a2c856331961573afb))


### Bug Fixes

* don't remove videos below when removing a single video ([5e53f9b](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/5e53f9b7e53c2cd8fc741c988196992f87ae91f6))

## [1.0.0](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/compare/v0.4.1...v1.0.0) (2024-12-09)


### Features

* add option to play videos in random order ([877ed0a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/877ed0ac4efde987dc251b751cb2c6a637f939ce))
* implement disabling & ordering of videos ([6705b89](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/6705b89ad1977e65b3f8866b0ff323d7884bf5bb))
* show current version and project urls in settings window ([51a10f9](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/51a10f9d626f4133152eadf31c12bcb5d2cf2647))
* split configuration into tabs ([936f974](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/936f97487134ed1e9d847bbaf8f586d4ceca9575))


### Bug Fixes

* settings crash due to binding on buttons with custom colors ([16efd8a](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/16efd8a756544d9b163a31fcc894ec10665cd51d)), closes [#43](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/issues/43)


### Miscellaneous Chores

* release 1.0.0 ([d28f0fd](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn/commit/d28f0fd7ee6df17556212881ba7553135323af64))

## v0.4.1 2024-07-30 Switch to gdbus

## Fixes

- Switched from `qdbus` to `gdbus` command (from glib2), no more hunting down for the correct qdbus executable name.

## v0.4.0 2024-07-05 Major improvements

### Fixes

- Performance
  - Don't check Effects, Screen and Locked if not needed
  - Fix 2x GPU usage when blur is disabled
- Fix video playing between active window changes

### Improvements

- Added option to change animation duration
- Added cross-fade (dissolve) transition between videos (**Beta**, disabled by default)
- Global playback speed and volume control

## v0.3.0 2024-06-29 Desktop effects detection & playback improvements

### Fixes

- Fix undefined wallpaper property errors
- Fix video stopping in lock screen mode

### Improvements

- Player improvements - Switched to MediaPlayer, hopefully more stable and slightly less GPU/Video decoding usage - Show a placeholder message if there are no videos to play
- Toggle playback/blur based on active Desktop Effects (overview, grid, peek at desktop...)
- Translation support

### Other

- Added debug mode

## v0.1.1 2024-05-14 Bugfix Release

### Fixes

- Fixed widget crashing after disabling/re-enabling the screen it was on, causing effects to stop working

## v0.1.0 2024-04-10 Initial Release

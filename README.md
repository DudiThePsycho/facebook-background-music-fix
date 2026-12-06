# Facebook Background Music Fix

Does Spotify or Apple Music pause while you scroll Facebook, even with videos muted or autoplay disabled? This iOS tweak keeps your music playing by using an audio mode that lets Facebook play alongside it.

## How it works

The tweak intercepts Facebook's `AVAudioSession` request to use `Playback` with no category options. When iOS reports that another app is already playing audio, the tweak uses `Ambient` for that request. Other categories and explicit category options pass through unchanged. In `Ambient`, Facebook audio respects the iPhone Silent switch and screen lock.

The tweak runs in Facebook's main process. It collects no personal data, writes no logs, and makes no network requests.

## Install with Feather

1. Download [`FacebookBackgroundMusic.dylib`](https://github.com/DudiThePsycho/facebook-background-music-fix/releases/latest) from the latest release.
2. Import your own Facebook IPA into Feather and add the dylib under tweak injection.
3. Select `@rpath` for the injection path and keep **Inject into extensions** off.
4. Sign and install the IPA with Feather.

Use only one version of the audio tweak at a time.

## Compatibility

**Tested with Facebook 589.0.0 via Feather.** The on-device test covered the audio workaround. The standalone v1.0.0 binary was verified on macOS and has yet to be tested separately on an iPhone.

## Build

With Theos and the Xcode iOS SDK set up on macOS, run:

```sh
make SDKVERSION=27.2 FINALPACKAGE=1 TARGET_CODESIGN=
```

The unsigned arm64 dylib is written to `.theos/obj/FacebookBackgroundMusic.dylib`. If you have a different iOS SDK installed, substitute its version.

This project is independent of Meta and Facebook Plus. It contains only the tweak and its source.

## License

The standalone tweak is available under the [MIT License](LICENSE).

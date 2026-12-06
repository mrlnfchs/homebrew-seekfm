# SeekFM beta

**Your Apple Music playlists as radio stations, on your Mac.**

SeekFM turns your playlists into stations you tune between with a two-finger swipe, like the radio in a car.
Every station keeps "broadcasting" while you're away, so when you come back you drop in mid-song,
just like real radio.

This repo is where the SeekFM beta lives. There's no code here, only the builds.

## Install

Three ways, same app. Pick one.

### Homebrew

```sh
brew install --cask mrlnfchs/seekfm/seekfm
```

Already dragged an older beta onto Applications? Add `--force` to replace it. Your stations and settings stay.

### Let your AI agent do it

Copy this prompt (the button at its top right) into Claude Code, Codex or another agent that can run commands on your Mac:

```text
Install the SeekFM beta on this Mac. SeekFM is a menu bar app that turns Apple Music playlists into radio stations.
Its official page is https://github.com/mrlnfchs/homebrew-seekfm

1. Check that this Mac has Apple silicon (`uname -m` says arm64) and macOS 14 or later (`sw_vers -productVersion`).
   If not, stop and tell me: the beta won't run here.
2. If /Applications/SeekFM.app already exists, tell me its version and ask before you replace it.
   My stations and settings are stored elsewhere, so don't delete anything in ~/Library.
3. If Homebrew is installed, run: brew install --cask mrlnfchs/seekfm/seekfm
   (add --force only if I agreed to replace an existing copy).
   If Homebrew isn't installed, don't install it just for this. Instead, download the .dmg from
   https://github.com/mrlnfchs/homebrew-seekfm/releases/latest into a temporary folder, mount it,
   copy SeekFM.app to /Applications, then unmount it and delete the download.
4. Check the installed app before you open it:
   codesign --verify --deep --strict /Applications/SeekFM.app
   codesign -dv /Applications/SeekFM.app 2>&1 | grep TeamIdentifier    (must be J532MPX5P7)
   spctl --assess --type execute -v /Applications/SeekFM.app           (must say accepted, Notarized Developer ID)
   If a check fails, don't open the app and don't work around it. Show me the output.
5. Run: open -a /Applications/SeekFM.app
6. Tell me what's left for me: macOS asks whether SeekFM may control Music, and I have to click OK myself.
   It may also ask for access to Apple Music, for my playlists' covers. That one is optional.
   Then I swipe with two fingers over the player to change stations.

Don't use sudo and don't change any security settings: neither is needed.
```

### Download

**[Get the latest beta](https://github.com/mrlnfchs/homebrew-seekfm/releases/latest)**: download the `.dmg` under *Assets*.

1. Open the DMG and drag **SeekFM** onto **Applications**.
2. Open SeekFM from Applications. It lives in the menu bar.
3. The first time, macOS asks whether SeekFM may control **Music**. Click **OK**: that's how SeekFM plays your stations.
   It also asks for access to **Apple Music**, for your playlists' covers. If you say no, stations get a mosaic of album covers.

The beta is signed and notarized by Apple, so it opens without warnings.

**You need:** a Mac with Apple silicon (M1 or later), macOS 14 Sonoma or later, and the Music app with your playlists
(an Apple Music subscription for streamed songs).

## New betas

With Homebrew: `brew update && brew upgrade --cask seekfm`.

Otherwise, download the new one and replace the old app: there's no automatic update in the beta yet. To get an email when a new beta is out, click **Watch** at the top of this page,
then **Custom › Releases**.

## Feedback

Found a bug or have an idea? [Open an issue](https://github.com/mrlnfchs/homebrew-seekfm/issues/new) and say which beta you're on
(the release name, like "0.1 beta 1"). No GitHub account? Use **Settings › General › Feedback** in SeekFM.

## Privacy

No account and no tracking. Your stations, settings and listening stats stay on your Mac.
SeekFM tells the Music app what to play; it doesn't stream or download music itself.

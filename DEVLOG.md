# Dev log

What I'm building on SeekFM, newest first. SeekFM turns your Apple Music playlists into radio stations, on the Mac
and soon on the iPhone. Every Mac beta is on the [Releases page](https://github.com/mrlnfchs/homebrew-seekfm/releases).
The iPhone app isn't out yet. What's written about it here is in my test version.

Missing something, or found a bug? [Tell me](https://quickbrownfuchs.com/seekfm/feedback), no account needed.

## 2 January 2027: beta 18, Siri finally listens

I asked Siri on my iPhone for a station, and it told me SeekFM hasn't added support for that. It had, just not in the place Siri looks. Now it has.

**Mac, beta 18**
- **Ask Siri for a whole dial:** "Play my Morning dial on SeekFM". It's an action in the Shortcuts app, too.
- **The Default icon**, called Dynamic before, is flat in every color.

**iPhone and iPad, test build 18**
- **Siri plays your stations and dials by name.** The first time, it asks once if it may use SeekFM's data.
- **The music stays on** when you switch with Siri while something plays. iOS used to pause the new station the moment Siri closed.
- **The app icon** is flat, in the color you pick.

## 1 January 2027: beta 17, a clock made of glass

The Mac got a small beta this time. Most of the last two days went into the iPhone, the iPad and a phone that folds.

**Mac, beta 17**
- **A clock of thick glass** in full screen. It bends the colors behind it, and its digits flip when the minute changes.
- **The random station** ends like a real old TV switching off. I measured one frame by frame.
- **New playlists** show up in Settings right away, not a minute later.

**iPhone and iPad, test builds 13 to 17**
- **SeekFM runs on the iPad,** with the Mac's full screen when it lies on its side.
- **Share a dial:** send one to a friend, and its playlists land in their library.
- **Tap an empty spot** on an upright iPhone: the buttons leave and the cover glides to the middle. Another tap brings them back.
- **The iPhone Duo** has its own layouts: closed, open, and half open like a book or a laptop. I've only seen them in Apple's simulator.
- **The Apple Watch remote** is nothing but big covers now.
- **The glass clock** is there too, when you turn the phone or iPad on its side.

## 31 December 2026: beta 16, your own color

I went through every setting and asked what someone new should start with. The answer to the first one: a color of their own.

**Mac, beta 16**
- **Your own color,** free also after the beta. It's Glass's accent and the recap's background too.
- **Green & Lavender** are one look now: green by day, a quieter lavender while the Mac is dark.
- **Glass is Apple's own glass,** light and dark. I had built a dark one with grain, and next to the Mac's own menus it looked wrong.
- **A new guide** that lets you try on the looks.
- **Full screen widgets** can be dragged, swapped and replaced. New users start with three of them.
- **A button for Apple Music's Equalizer,** which is hard to find in Music itself.
- **Preview Now** for the screen saver.
- **No more dice:** the random station has a new icon, and the roll ends like an old TV switching off.
- **The On Air app icon is gone.**

**iPhone, test build 12**
- **The same looks, guide and random station,** also in the widgets and on the Apple Watch.
- **The start chime** should stay quiet in silent mode. I've only tried it in the simulator, which has no silent switch.

## 30 December 2026: beta 15, one volume and a calmer look

Music has its own volume slider, and so does the Mac. Now SeekFM needs only one: your Mac's volume keys control the music.
And the hard shadows under covers and buttons are gone.

**Mac, beta 15**
- **One volume:** the volume keys control the music, also on an AirPlay speaker while only that one plays.
- **A gear for Settings** in the player and in full screen.
- **Flat covers and buttons** in Lavender, Green and Custom. Glass keeps its own look.
- **Covers go pale** while no music plays, and come a touch closer when you point at them.
- **Playlists without a picture** get a cover with their name on a color of its own.
- **More private:** a device you haven't allowed only learns your device's name and whether something plays. Before, it could
  see the song and the names of your stations.
- **The fade-in alarm** turns the Mac up if it's muted or almost silent.
- **Shorter right-click menus.**
- **Fixed:** with a dark color of your own, the dial on the medium desktop widget was unreadable.

**iPhone, test build 11**
- **The same flat look,** also in the widgets and on the Apple Watch, and the same pale covers.
- **Made to fit CarPlay:** the widgets and the Live Activity. I've only tried it in Apple's CarPlay Simulator so far.
- **Covers tilt less** when you move the iPhone.
- **Fixed:** switching to a station on another dial from a widget no longer ends the Live Activity.

## 21 December 2026: beta 14, a screen saver

Full screen could already open on its own when you step away. It looked nice, but it kept drawing moving colors for nobody.
Now it's a real screen saver: dark and quiet.

**Mac, beta 14**
- **Screen saver (Pro):** only the covers, the song and the time, on black. In my measurement, drawing it took about 0.06 % of
  a processor core, where full screen took about 9 %. Your display stays on, as before.
- **Any key, click or movement of the mouse ends it,** and so does stopping the radio.
- **A radio dial in Settings** sets how long it waits, from 1 to 5 minutes.
- **Moving covers** also move while the Mac steers an iPhone.

**iPhone, test build 10**
- **Moving covers in the remote,** too: when the iPhone steers a Mac, the station's cover moves there as well.

## 21 December 2026: beta 13, covers that move

I wanted Apple Music's animated album covers in SeekFM. Apple doesn't give those to other apps, so I built my own version:
your stations can have moving covers, made from your own videos.

**Mac, beta 13**
- **Moving covers (Pro):** choose, drop or paste a video or GIF as a station's cover. SeekFM makes a square clip of up to ten
  seconds out of it, without sound, and it moves while that station plays.
- **Your own covers sync over iCloud.** Set one on one device and it shows up on the others. They're in your private iCloud,
  where I can't see them. You can turn sync off in Settings.
- **Fixed: the wrong song.** One old song stayed on every station I tuned to, while Music played the right ones. macOS stops
  passing on Music's messages once SeekFM was in front and you click into another app. It passes them on now.
- **Fixed:** at full volume, the strip in full screen now really fills up.

**iPhone, test build 9**
- **Moving covers** there, too, also from Live Photos. "Moving Cover…" is in a station's … menu.
- **Sharper covers** when the iPhone steers your Mac.

## 21 December 2026: beta 12, SeekFM moves into the sandbox

You won't see much of this one. SeekFM now runs in Apple's App Sandbox, which the Mac App Store asks for. I want to be able
to offer it there one day, and it's a good idea anyway: a radio has no business in your documents.

**Mac, beta 12**
- **Only what it needs:** SeekFM can play your music and read your library, but not change it. It sees its own files and the
  pictures you choose for your stations.
- **Your stations come along.** SeekFM copies them over the first time you open it. On my own Mac, the first try started
  empty because macOS skipped the move, so SeekFM now does it itself and leaves the old data where it was.
- **Full screen** can't see when your screen saver starts anymore. If that's sooner, the screen saver wins.

## 21 December 2026: beta 11, tell it what you want to hear

Building a dial meant picking playlists from a long list. On the iPhone you can now just say what you want.

**iPhone, test build 8**
- **Describe a Dial (beta):** type "jazz and soul" and the playlists that fit land on a new dial, for you to adjust. Apple's
  model on the iPhone does the picking, so nothing leaves your phone. Genres work well, moods are hit and miss.
- **Dice in the remote:** roll your Mac to a random station from the couch. Tap an empty spot to see what's up next there.
- **App icon:** Glass and Day & Night can follow your Home Screen, or stay day or night. The On Air icon is gone for now.
- Remove a station from a dial in its … menu.

**Mac, beta 11**
- **The right-click menu** had grown into a long list. Now the song comes first, then the station, and the rest sits in submenus.
- **Fixed:** a playlist you sorted your own way in Music started at the same song on both devices and then went its own way
  on the iPhone. Now the iPhone follows the Mac's order.
- A new app icon in lavender, and a finer edge on the glass covers.

## 20 December 2026: beta 10, one radio on all your devices

I started the same station on two devices and heard two different songs. That's not how radio works, so this one is
about making SeekFM one radio, wherever you listen.

**Mac, beta 10**
- **Same station, same song.** With iCloud sync on, a station is at the same song and the same second on your Mac and
  your iPhone. Whatever is already playing never jumps; it catches up the next time you tune in.
- **The radio in the logo.** When your iPhone plays, the little radio in the SeekFM logo sits in an iPhone. One click and
  the Mac steers it, another one and you're back.
- **Full screen:** a glass clock, and a black pill that tells you when your iPhone plays.
- **Glass covers** have a round edge now that bends the picture, like a real piece of glass.
- **Covers Only** is smaller and calms down to three covers when you leave it alone.
- **A short guide** on the first start. You can open it again from Settings.
- **Lighter and quicker:** the title in the menu bar needs a lot less processor time, and tuning no longer waits while
  SeekFM looks through your library.
- **Fixed:** the player could stay invisible after its monitor was unplugged, a second "Main" dial could appear through
  iCloud, and a random roll no longer spins back as it lands.

**iPhone, test build 7**
- The remote for your Mac grows out of a small black pill and melts onto your screen's own colors. A swipe up puts it away.
- Sideways there's a big glass clock with the song beside large covers.
- With the phone charging on its side, SeekFM has its own look in StandBy (Pro).
- A first Apple Watch app: big covers on your wrist that steer the iPhone. I don't own a Watch, so it has only run in the
  simulator so far. If you wear one, I'd love to hear how it goes.

## 20 December 2026: beta 9, Apple Music Radio and nothing but covers

- Apple's live radio channels are a dial of their own.
- Your stats are free, with a yearly recap you can share. With iCloud they add up with your iPhone's.
- New swipe styles (Pro): Liquid Switch, Glass Bar and Liquid Glass.
- Covers Only (Pro): no window and no buttons, just your stations on the desktop.
- A station can wear a color from its own cover (Pro).

## 16 December 2026: beta 8, every station is free

- I took the limit away: every station and every dial is free. Pro is for the extras.
- Lavender and Green are the free looks, and the app icon has its own styles.
- Desktop widgets: On Air and Roll the Dial.
- A calmer player that you can drag by any empty spot.

## 7 December 2026: beta 7, buttons that press in

- Play and Stop press in like the keys on a car radio.
- The switch sound comes almost with the cover, and the music right after it.
- Downloads and feedback moved to [quickbrownfuchs.com/seekfm](https://quickbrownfuchs.com/seekfm/).
- Beta testers can get their free Pro license.

## 6 December 2026: the first six betas

The beta went out, and I spent the day fixing what I noticed.

- **Beta 1:** playlists as stations that keep "broadcasting" while you're away, dials, full screen, stats, Siri.
- **Beta 2:** volume in the player, one Play button that turns into Stop, and a faster dice.
- **Beta 3:** a lighter download.
- **Beta 4:** switching dials takes about 2 seconds. With big playlists it could take 18.
- **Beta 5:** take any color on your screen for your theme.
- **Beta 6:** your own switch sound, shuffle in the player, and tips for new users.

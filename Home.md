# Modding Thunderbeam

![Thunderbeam Icon](https://github.com/Karakasa-Games/Thunderbeam-Scripting/wiki/_images/tb-icon.png)

## Welcome Cadet

[Thunderbeam][tb] is a retro-futuristic adventure game from [Karakasa Games][Karakasa]. On top of an original narrative, Thunderbeam also allows players to write and share their own stories. This wiki will explain how.


## Overview

Thunderbeam is written on top of [Cocos2d 2.2][cocos] (Objective-C). The game runs on Mac and iPad. Custom episodes are created only on Mac, but they can be played on iPad too.

The Thunderbeam story is broken up into a series of episodes. Each Thunderbeam episode is written in [Squirrel][sqhome], a light-weight scripting language. Thunderbeam uses Squirrel version 3.0.4. Each episode is contained in a single .nut script file.

Thunderbeam can also detect and load external .nut files. These custom episodes can be placed next to the Thunderbeam.app application or inside a scripts folder. When external .nut files are found, a "New Custom" option will be available on the Thunderbeam main menu.


## Getting Started

Full version coming soon...

1. Backup your Save Files
	- ~/Library/Application Support/Thunderbeam/
	- ~/Library/Preferences/com.karakasa.Thunderbeam.plist
2. Environment Setup
	- Install Atom
	- Install syntax highlighter: [language-squirrel](https://atom.io/packages/language-squirrel)
    - Put [`_devmode.txt`][devmode] in the same folder as Thunderbeam.app
    - Add a test episode: [example70.nut][example]
    - Run with log output: Launch Thunderbeam executable using the terminal.
3. Episode Structure
	- See Example70.nut or the nut folder inside Thunderbeam.app
4. Episode Example
	- See Example70.nut or the nut folder inside Thunderbeam.app
5. Loading Scripts
	- Use the Main Menu in Thunderbeam when external_scripts_enabled:1 is set in `_devmode.txt`
	- Use devmode:1 in `_devmode.txt`
6. Debug Panel
	Press ~ key or use the gear icon. Requires `_devmode.txt`.

## API Reference

All the Thunderbeam functions are [[here|API Reference]].


## Squirrel Resources

- [Squirrel Homepage][sqhome]
- [Reference Manual (v3.0.7)][sqref]
- [Documentation (v3.1)][sqman]


## Need Help?

We'll set up a Discord server shortly. Follow @[karakasagames][tweet] on Twitter for Thunderbeam updates and announcements. Need to privately reach out? Email [info@karakasagames.com][email].


[tb]: http://www.thunderbeamgame.com
[cocos]: https://github.com/cocos2d/cocos2d-iphone-classic
[Karakasa]: http://karakasagames.com
[devmode]: https://github.com/Karakasa-Games/Thunderbeam-Scripting/wiki/_devmode.txt
[example]: https://github.com/Karakasa-Games/Thunderbeam-Scripting/wiki/example70.nut
[sqhome]: http://www.squirrel-lang.org
[sqref]: http://www.squirrel-lang.org/doc/squirrel3.html
[sqman]: http://www.squirrel-lang.org/squirreldoc
[tweet]: https://twitter.com/karakasagames
[email]: mailto:info@karakasagames.com?Subject=Modding%20Question
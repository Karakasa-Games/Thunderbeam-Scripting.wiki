# API Reference

All the Thunderbeam functions from `SquirrelInterface.m`.

Note: utility functions from `userScripts.nut` and other script files are not covered here.

[playerID](#playerid)\
[waitMilliseconds](#waitmillisecondstime)\
[changeOrgone](#changeorgonecharacterid-star-wave-circle-cross-duration)\
[orgoneChangeRefresh](#orgonechangerefreshcharacterid)\
[freezeOrgoneModifier](#freezeorgonemodifiercharacterid)\
[unfreezeOrgoneModifier](#unfreezeorgonemodifiercharacterid)\
[lastRoom](#lastroom)\
[currentRoom](#currentroom)\
[loadRoom](#loadroomroomnumber)\
[playSound](#playsoundsoundfilename)\
[playMusic](#playmusicmusicfilename-loop)\
[stopMusic](#stopmusic)\
[objID](#objidname)\
[objDisplayName](#objdisplaynameobjid)\
[getFirstName](#getfirstnamecharacterid)\
[openInventory](#openinventory)\
[closeInventory](#closeinventory)\
[addToContainer](#addtocontainercontainerobjid-gameitemid)\
[removeFromContainer](#removefromcontainercontainerobjid-gameitemid)\
[objectAtContainerSlot](#objectatcontainerslotcontainerobjid-slotnumber)\
[isContainerFull](#iscontainerfullcontainerobjid)\
[isItemInContainer](#isitemincontainercontainerobjid-gameitemid)\
[lootCharacter](#lootcharactercharacterid)\
[createItem](#createitemname)\
[createCharacter](#createcharactername)\
[createCadet](#createcadet)\
[createCadetWithSeed](#createcadetwithseedseed)\
[createPlayerCadet](#createplayercadet)\
[createTriggerCircle](#createtriggercirclename-x-y-room-radius-onenterscript)\
[createTriggerRect](#createtriggerrectname-x-y-room-width-height-script)\
[createTriggerPrefab](#createtriggerprefabprefabname-room)\
[moveTo](#movetoobjid-x-y-room)\
[nearestMoveTo](#nearestmovetoobjid-x-y-room)\
[randomMoveTo](#randommovetoobjid-room)\
[setActivePlayer](#setactiveplayercharacterid)\
[playSequence](#playsequenceobjid-sequenceid)\
[killCharacter](#killcharactercharacterid)\
[isAlive](#isalivecharacterid)\
[setItemImage](#setitemimagegameitemid-imagefilename)\
[setItemColor](#setitemcolorgameitemid-r-g-b)\
[walkToXY](#walktoxycharacterid-x-y)\
[walkToXYSlow](#walktoxyslowcharacterid-x-y)\
[walkToXYAction](#walktoxyactioncharacterid-x-y-endingaction)\
[walkToXYActionSlow](#walktoxyactionslowcharacterid-x-y-endingaction)\
[walkToObject](#walktoobjectcharacterid-objectid-endingaction)\
[walkToObjectSlow](#walktoobjectslowcharacterid-objectid-endingaction)\
[blockGame](#blockgame)\
[unblockGame](#unblockgame)\
[cameraAsIfPlayerAt](#cameraasifplayeratx-y)\
[cameraToPlayer](#cameratoplayer)\
[cameraZoom](#camerazoomzoomgoal)\
[cameraZoomWithTime](#camerazoomwithtimezoomgoal-milliseconds)\
[orgoneUseItem](#orgoneuseitemgameitemid-characterid)\
[consumeItem](#consumeitemgameitemid)\
[sqLog](#sqlogmessage)\
[sqDelayCall](#sqdelaycallfunction-seconds)\
[logDataStore](#logdatastore)\
[logFunctions](#logfunctions)\
[logGlobals](#logglobals)\
[shake](#shakeintensity-milliseconds)\
[shakeSimple](#shakesimple)\
[advanceEpisode](#advanceepisode)\
[setupObjectsDone](#setupobjectsdone)\
[warning](#warningmessage)\
[fatalError](#fatalerrormessage)\
[setTag](#settagobjid-tag)\
[unsetTag](#unsettagobjid-tag)\
[isTagSet](#istagsetobjid-tag)\
[getObjIDByTag](#objidbytagtag)

Accessors for GameObject Properties

[getIntProp](#getintpropobjid-propname)\
[getBoolProp](#getboolpropobjid-propname)\
[getStringProp](#getstringpropobjid-propname)\
[getFloatProp](#getfloatpropobjid-propname)\
[setIntProp](#setintpropobjid-propname-value)\
[setBoolProp](#setboolpropobjid-propname-value)\
[setStringProp](#setstringpropobjid-propname-value)\
[setFloatProp](#setfloatpropobjid-propname-value)\
[propIsInt](#propisintobjid-propname)\
[propIsBool](#propisboolobjid-propname)\
[propIsString](#propisstringobjid-propname)\
[propIsFloat](#propisfloatobjid-propname)

Accessors for Global Variables

[getInt](#getintname)\
[setInt](#setintname-value)\
[getBool](#getboolname)\
[setBool](#setboolname-value)\
[getFloat](#getfloatname)\
[setFloat](#setfloatname-value)\
[getString](#getstringname)\
[setString](#setstringname-value)\
[getArray](#getarrayname-index)\
[setArray](#setarrayname-index-value)\
[createArray](#createarrayname-size)

***

#### `playerID()`

Returns `Int` - The Object ID of the current player Character.

<br/>


#### `waitMilliseconds(time)`

- `time` Int

Blocks the game for a period of time.

```squirrel
walkCharacter("self", 50, 100);		// Start character walking
waitMilliseconds(1000);			// Wait 1 second
showMessage("Hello there.");		// Show a message
```
<br/>


#### `changeOrgone(characterID, star, wave, circle, cross, duration)`

- `characterID` Int
- `star` Int
- `wave` Int
- `circle` Int
- `cross` Int
- `duration` Int

Modifies a Character's orgone. If the duration is 0 or lower, the change is applied to orgoneBase. If the duration is higher than 0, it will be applied temporarily to orgoneMod. 

```squirrel
// Changes the player's circle permanently
changeOrgone(playerID(), 0, 0, 200, 0, -1);

// Changes the player's circle for 400 seconds
changeOrgone(playerID(), 0, 0, 200, 0, 400);
```
<br/>


#### `orgoneChangeRefresh(characterID)`

- `characterID` Int

Refreshes the Orgone Meters in the Player HUD. Only callable on the player character.

<br/>


#### `freezeOrgoneModifier(characterID)`

- `characterID` Int

Sets a character's orgoneModFrozen to true.

<br/>


#### `unfreezeOrgoneModifier(characterID)`

- `characterID` Int

Sets a character's orgoneModFrozen to false.

<br/>


#### `lastRoom()`

Returns `Int` - The previous room number loaded.

<br/>


#### `currentRoom()`

Returns `Int` - The current room number loaded.

<br/>


#### `loadRoom(roomNumber)`

- `roomNumber` Int

Loads a new room.

<br/>


#### `playSound(soundFilename)`

- `soundFilename` String

Plays an audio effect with a file path.

<br/>


#### `playMusic(musicFilename, loop)`

- `musicFilename` String
- `loop` Bool

Plays background music, if loop is true the music will repeat otherwise it will be played once

<br/>


#### `stopMusic()`

Stops playing background music.

<br/>


#### `objID(name)`

- `name` String

Returns `Int` - The Object ID.

Searches the DataStore for the GameObject by name. Returns the first one it finds. Returns 0 if not found.

<br/>


#### `objDisplayName(objID)`

- `objID` String

Returns `String` - The player-facing display name on a GameObject.

<br/>


#### `getFirstName(characterID)`

- `characterID` String

Returns `String` - The player-facing first name on a Character.

<br/>


#### `openInventory()`

Opens the player's Inventory drawer.

<br/>


#### `closeInventory()`

Closes the player's Inventory drawer.

<br/>


#### `addToContainer(containerObjID, gameItemID)`

- `containerObjID` Int
- `gameItemID` Int

Returns `Bool` - If the add to container was successful.

Tries to put a GameItem inside a container. The container can be a GameItem, a Character, or a Room. If the GameItem was previously in a container, the GameItem is removed first. Will fail if the new container is full.

<br/>


#### `removeFromContainer(containerObjID, gameItemID)`

- `containerObjID` Int
- `gameItemID` Int

Removes a GameItem from a container. The container can be a GameItem, a Character, or a Room.

<br/>


#### `objectAtContainerSlot(containerObjID, slotNumber)`

- `containerObjID` Int
- `slotNumber` Int

Returns `Int` - The Object ID for a particular slot in a container. Returns 0 if empty.

If the slotNumber is out of bounds, it will crash. 

<br/>


#### `isContainerFull(containerObjID)`

- `containerObjID` Int

Returns `Bool` - If a container's slots are all full.

<br/>


#### `isItemInContainer(containerObjID, gameItemID)`

- `containerObjID` Int
- `gameItemID` Int

Returns `Bool` - If a GameItem is inside a container.

<br/>


#### `lootCharacter(characterID)`

- `characterID` Int

Start looting a dead Character. Opens the Inventory <tfoot></tfoot>.

<br/>


#### `createItem(name)`

- `name` String

Returns `Int` - the Object ID of the created GameItem

Creates a new GameItem.

<br/>


#### `createCharacter(name)`

- `name` String

Returns `Int` - the Object ID of the created Character

Creates a new Character.

<br/>


#### `createCadet()`

Returns `Int` - the Object ID of the created Cadet.

Creates a new Cadet with a random seed.

<br/>


#### `createCadetWithSeed(seed)`

- `seed` Int

Returns `Int` - the Object ID of the created Cadet.

Creates a new Cadet with a specific seed. Tip: Repeatedly pressing the "Assess" button on Cadet Generator will display the seeds.

<br/>


#### `createPlayerCadet()`

Returns `Int` - the Object ID of the created Cadet.

Creates a new Cadet using the last created seed from the Cadet Generator. Usually just used at the start of an episode when the player begins the game.

```squirrel
function setupObjects1()
{
    local playerID = createPlayerCadet();
    moveTo(playerID, 487, 337, INFO_TABLE.startRoom);
    setActivePlayer(playerID);
}
```
<br/>


#### `createTriggerCircle(name, x, y, room, radius, onEnterScript)`

- `name` Int - Name for the new trigger.
- `x` Int
- `y` Int
- `room` Int
- `radius` Int
- `onEnterScript` String - Squirrel Function called when entering the trigger.

Returns `Int` - the Object ID of the created Trigger.

Creates a new circle trigger.

```squirrel
// Create a trigger that will call the killTim function.
local timDieTriggerID = createTriggerCircle("Tim_Die", 1210, 195, 600, 100, "killTim");

// Trigger will only be activated by the player character
setBoolProp(timDieTriggerID, "playerOnly", true);
```
<br/>


#### `createTriggerRect(name, x, y, room, width, height, script)`

- `name` Int - Name for the new trigger.
- `x` Int
- `y` Int
- `room` Int
- `width` Int
- `height` Int
- `script` String - Squirrel Function called when triggered.

Returns `Int` - the Object ID of the created Trigger.

Creates a new rectangle trigger.

```squirrel
local hideShowID = createTriggerRect("Hide And Show", 1567, 306, 600, 100, 90, "hideShowEnter6");

// Trigger will only be activated by the player character
setBoolProp(hideShowID, "playerOnly", true);

// Call hideShowExit6() when the player leaves
setStringProp(hideShowID, "onExitScript", "hideShowExit6");

// Destroy trigger after activating
setBoolProp(hideShowID, "destroyOnTrigger", false);
```
<br/>


#### `createTriggerPrefab(prefabName, room)`

- `prefabName` String
- `room` Int

Returns `Int` - the Object ID of the created Trigger.

Creates a new trigger using a prefab defined previously in the Editor. The trigger must have been defined in the room specified.

<br/>


#### `moveTo(objID, x, y, room)`

- `objID` Int
- `x` Int
- `y` Int
- `room` Int

Instantly sets a GameObject to a new position and room.

<br/>


#### `nearestMoveTo(objID, x, y, room)`

- `objID` Int
- `x` Int
- `y` Int
- `room` Int

Instantly moves a GameObject to the nearest walkable area from inputed x and y coordinates. This uses an Obj-C function `findNearestSpotInRoom` that spirals out from the x,y position to find the nearest point.

<br/>


#### `randomMoveTo(objID, room)`

- `objID` Int
- `room` Int

Instantly sets a GameObject to a new random position in a room.

<br/>


#### `setActivePlayer(characterID)`

- `characterID` Int

Sets a Character to be the new Player Character.

<br/>


#### `playSequence(objID, sequenceID)`

- `objID` Int
- `sequenceID` Int

Plays a Sequence on a GameObject. Only three sequence exists right now: SEQ_NONE, SEQ_TELEPORT_IN, and SEQ_TELEPORT_OUT.
```squirrel
// Play the "Teleport Out" sequence on the player
playSequence( playerID(), SEQ_TELEPORT_OUT );

// Move the player to a new room
moveTo(playerID(), 1026, 267, 604);
```

<br/>


#### `killCharacter(characterID)`

- `characterID` Int

Kills a character. Won't work if the character's lifeState is already LIFE_DEAD. 

<br/>


#### `isAlive(characterID)`

- `characterID` Int

Returns `Bool` - If the character is alive.

<br/>


#### `setItemImage(gameItemID, imageFileName)`

- `gameItemID` Int
- `imageFileName` String

Replaces the sprite on a GameItem.

<br/>


#### `setItemColor(gameItemID, r, g, b)`

- `gameItemID` Int
- `r` Int
- `g` Int
- `b` Int

Changes the color of a GameItem. Color values are 0 - 255.
```squirrel
local foodPackID = objID("foodpack");

// Change the foodpack's color to red
setItemColor(foodPackID, 255, 100, 100);

// Change the foodback to a random color
setItemColor(foodPackID, random(100, 255), random(100, 255), random(100, 255));
```
<br/>


#### `walkToXY(characterID, x, y)`

- `characterID` Int
- `x` Int
- `y` Int

Runs the character to a new position in the room.

<br/>


#### `walkToXYSlow(characterID, x, y)`

- `characterID` Int
- `x` Int
- `y` Int

Walks the character to a new position in the room.

<br/>


#### `walkToXYAction(characterID, x, y, endingAction)`

- `characterID` Int
- `x` Int
- `y` Int
- `endingAction` String

Runs the character to a new position in the room. Runs a squirrel function when complete.

<br/>


#### `walkToXYActionSlow(characterID, x, y, endingAction)`

- `characterID` Int
- `x` Int
- `y` Int
- `endingAction` String

Walks the character to a new position in the room. Runs a squirrel function when complete.

<br/>


#### `walkToObject(characterID, objectID, endingAction)`

- `characterID` Int
- `objectID` Int
- `endingAction` String

Runs the character to a new position in the room. Won't work if a walkable path isn't found. Runs a squirrel function when complete.

<br/>


#### `walkToObjectSlow(characterID, objectID, endingAction)`

- `characterID` Int
- `objectID` Int
- `endingAction` String

Walks the character to a GameObject in the room. Won't work if a walkable path isn't found. Runs a squirrel function when complete.

<br/>


#### `blockGame()`

Disables input. Useful for disabling input during scripted cutscenes.

<br/>


#### `unblockGame()`

Enables input. Use when finished with a cutscene.

<br/>


#### `cameraAsIfPlayerAt(x, y)`

- `x` Int
- `y` Int

Moves the camera towards new goal position in the room.

<br/>


#### `cameraToPlayer()`

Returns the camera's focus back to the player.

<br/>


#### `cameraZoom(zoomGoal)`

- `zoomGoal` Int

Zooms the camera to a new scale over 1 second. The default scale is 1000.

<br/>


#### `cameraZoomWithTime(zoomGoal, milliseconds)`

- `zoomGoal` Int
- `milliseconds` Int

Zooms the camera to a new scale over a duration. The default scale is 1000.
```squirrel
cameraZoomWithTime(2000 , 1500);	// Zoom the camera to 2x normal scale over 1.5 seconds
```
<br/>


#### `orgoneUseItem(gameItemID, characterID)`

- `gameItemID` Int
- `characterID` Int

Applies the orgone qualities of a GameItem to a Character. If the item's consumableDuration is greater than 0, the effect will be applied to the characters orgoneBase. If 0 or lower, the character's orgoneBase will be changed.

<br/>


#### `consumeItem(gameItemID)`

- `gameItemID` Int

If a gameItem is inside a container and the container is a Character, the character will consume the item. These basically calls `orgoneUseItem` and then discards the item.

<br/>


#### `sqLog(message)`

- `message` String

Prints a message in the console log. Useful for debugging.

<br/>


#### `sqDelayCall(function, seconds)`

- `function` String
- `seconds` Float

Calls a squirrel function after a period of time. Note: Not sure how well this function is working ATM.

<br/>


#### `logDataStore()`

Prints the contents of DataStore to the console log.

<br/>


#### `logFunctions()`

Prints the available Squirrel functions to the console log.

<br/>


#### `logGlobals()`

Prints the state of all global variables to the console log.

<br/>


#### `shake(intensity, milliseconds)`

- `intensity` Int
- `milliseconds` Int

Shakes the screen for a period of time.
```squirrel
shake(50, 2000);	// Shakes the screen for 2 seconds
```
<br/>


#### `shakeSimple()`

Shakes the screen a bit for 0.5 seconds.

<br/>


#### `advanceEpisode()`

Ends the current Epsiode and starts the next sequential episode. If playing Episode 2, Episode 3 would load and begin.

<br/>


#### `setupObjectsDone()`

Part of an Episode init process. Always call this at the end of the `setupObjectsX()` script.
```squirrel
function setupObjects1()
{
    print("Setup Objects for ep" + INFO_TABLE.epInt + "...\n");

    // Setup Player
    local playerID = createPlayerCadet();
    moveTo(playerID, 487, 337, INFO_TABLE.startRoom);

    // End Setup
    setupObjectsDone();
}
```
<br/>


#### `warning(message)`

- `message` String

Reports an error but does not stop execution.

<br/>


#### `fatalError(message)`

- `message` String

Exits program after reporting an error.

<br/>


#### `setTag(objID, tag)`

- `objID` Int
- `tag` String

Adds a tag to GameObject. Useful for differentiating it from similar objects.
```squirrel
local aCadet = createCadetWithSeed(547859931);
moveTo(aCadet, 610, 268, 605);
setTag(aCadet, "buddy"); // with the setTag function we can grab this objID later
```
<br/>


#### `unsetTag(objID, tag)`

- `objID` Int
- `tag` String

Removes a tag from a GameObject.

<br/>


#### `isTagSet(objID, tag)`

- `objID` Int
- `tag` String

Returns `Bool` - If the GameObject has the inputed tag set.

<br/>


#### `objIDByTag(tag)`

- `tag` String

Returns `Int` - The Object ID for the found GameObject.

Searches the DataStore for a GameObject with this tag. Returns the Object ID for the first one it finds. Returns 0 if not found.

<br/>

***

## Accessors for GameObject Properties

#### `getIntProp(objID, propName)`

- `objID` Int
- `propName` String

Returns `Int` - the value of a property on a GameObject.
```squirrel
local jackID = objID("jack");
local jackRoom = getIntProp( jackID, "room"); // the room jack is inside
```
<br/>

#### `getBoolProp(objID, propName)`

- `objID` Int
- `propName` String

Returns `Bool` - the value of a property on a GameObject.

<br/>

#### `getStringProp(objID, propName)`

- `objID` Int
- `propName` String

Returns `String` - the value of a property on a GameObject.

<br/>

#### `getFloatProp(objID, propName)`

- `objID` Int
- `propName` String

Returns `Float` - the value of a property on a GameObject.

<br/>

#### `setIntProp(objID, propName, value)`

- `objID` Int
- `propName` String
- `value` Int

Changes the Int value of a property on a GameObject.
```squirrel
// Change the door "exit_601A" to be always open

// NOTE: ALWAYS_OPEN is constant defined in "constants.nut".
// The value is actully being set to 1.

local doorID = objID("exit_601A");
setIntProp(doorID, "doorMode", ALWAYS_OPEN);
```
<br/>

#### `setBoolProp(objID, propName, value)`

- `objID` Int
- `propName` String
- `value` Bool

Changes the Bool value of a property on a GameObject.

<br/>

#### `setStringProp(objID, propName, value)`

- `objID` Int
- `propName` String
- `value` String

Changes the String value of a property on a GameObject.

<br/>

#### `setFloatProp(objID, propName, value)`

- `objID` Int
- `propName` String
- `value` Float

Changes the Float value of a property on a GameObject.

<br/>

#### `propIsInt(objID, propName)`

- `objID` Int
- `propName` String

Returns `Bool` - If the property on a GameObject is an Int. Not necessary to call if you know what type the property is.

<br/>

#### `propIsBool(objID, propName)`

- `objID` Int
- `propName` String

Returns `Bool` - If the property on a GameObject is a Bool. Not necessary to call if you know what type the property is.

<br/>

#### `propIsString(objID, propName)`

- `objID` Int
- `propName` String

Returns `Bool` - If the property on a GameObject is a String. Not necessary to call if you know what type the property is.

<br/>

#### `propIsFloat(objID, propName)`

- `objID` Int
- `propName` String

Returns `Bool` - If the property on a GameObject is a Float. Not necessary to call if you know what type the property is.

<br/>

***

## Accessors for Global Variables

#### `getInt(name)`

- `name` String

Returns `Int` - the value of a property on a Global variable.

Getting the value of a variable that has never been set will trigger an error.

<br/>

#### `setInt(name, value)`

- `name` String
- `value` Int

Set the Int value of a Global variable.
```squirrel
// Make sure "testAttempts" is first set to 0
setInt("testAttempts", 0);

...

// Increase the value by 1
local attempts = getInt("testAttempts") + 1;
setInt("testAttempts", attempts);
```
<br/>

#### `getBool(name)`

- `name` String

Returns `Bool` - the value of a property on a Global variable.

Normally getting the value of a variable that has never been set will trigger an error, but with bools it will return false.
```squirrel
local hasMetTim = getBool("metTim");

// Prefixing a bool name with "meta" will allow it to persist between episodes.
setBool("metaTimKilled", true);
```
<br/>

#### `setBool(name, value)`

- `name` String
- `value` Bool

Set the bool value of a Global variable.
```squirrel
setBool("takenCadetDrugs", true);

//Prefixing a bool name with "meta" will allow it to persist between episodes.
local wasTimKilled = getBool("metaTimKilled");
```
<br/>

#### `getFloat(name)`

- `name` String

Returns `Float` - the value of a property on a Global variable.

Getting the value of a variable that has never been set will trigger an error.

<br/>

#### `setFloat(name, value)`

- `name` String
- `value` Float

Set the Float value of a Global variable.

<br/>

#### `getString(name)`

- `name` String

Returns `String` - the value of a property on a Global variable.

Getting the value of a variable that has never been set will trigger an error.

<br/>

#### `setString(name, value)`

- `name` String
- `value` String

Set the String value of a Global variable.

<br/>

#### `getArray(name, index)`

- `name` String
- `index` Int

Returns `float` - RM: I'm not sure how these work.

Notes from Paul Slocum: Getting the value of a variable that has never been set will trigger an error.

<br/>

#### `setArray(name, index, value)`

- `name` String
- `index` Int
- `value` Float

Notes from Paul Slocum: Getting the value of a variable that has never been set will trigger an error. Arrays must be created with createArray() before they are used.

<br/>

#### `createArray(name, size)`

- `name` String
- `Size` Int

RM: I'm not sure how these work.

<br/>

***

## Legacy APIs

Probably shouldn't use these...

#### `preLoad(objID)`

- `objID` Int

Appears to "pre-load" a GameObject. Not used much?

<br/>


#### `broken_waitAnimation()`

!!! Broken: Use waitMilliseconds instead !!!

Blocks the game until the animation finishes

```squirrel
walkCharacter("self", 50, 100);		// Start character walking
broken_waitAnimation();			// Wait for walk to finish...
showMessage("Done walking.");		// Show a message
```
<br/>


#### `runCharacterAnim(characterID, animSequence)`

- `characterID` Int
- `animSequence` String

Runs an animation sequence on a Character.

<br/>

***

## Internal APIs


#### `loadedEpisodeInfo()`

Used only in `epManager.nut`. Tells the `EpisodeManager` that imporants things like `epInt`, `epTitle` and `epStartRoom` have all been setup.

<br/>


#### `internal_showMessage(message, objID, mood, autoDismiss, logMessage)`

- `message` String
- `objID` Int
- `mood` String
- `autoDismiss` Bool
- `logMessage` Bool

<br/>


#### `internal_showPlayerMessage(message, mood, autoDismiss, logMessage)`

- `message` String
- `mood` String
- `autoDismiss` Bool
- `logMessage` Bool

<br/>


#### `internal_showImageMessage(message, name, imageFilename, autoDismiss, logMessage)`

- `message` String
- `name` String
- `imageFilename` String
- `autoDismiss` Bool
- `logMessage` Bool

<br/>


#### `internal_showSimpleMessage(message)`

- `message` String

<br/>
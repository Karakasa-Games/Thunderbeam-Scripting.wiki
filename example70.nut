//------------------------------------------
// EPISODE TABLES
//------------------------------------------

local INFO_TABLE = {
    epInt = 70
    title = "Demo Land"
    startRoom = 603
}

local ACTION_TABLE = [
    [true, "talk", "miranda", null, "mirandaHungryTest()" ],
    [true, "try-drop", "foodpack", "miranda", "walkToObject(PLAYER_ID, SEC_OBJ_ID, ~feedMirandaFood(OBJ_ID)~)"],

    //[true, "try-drop", "foodpack", "miranda", "feedMirandaFood(OBJ_ID)"], // alt example WIP...
]

//------------------------------------------
// INIT SCRIPTS
//------------------------------------------

function loadEpisodeInfo70()
{
    print("Loading Episode " + INFO_TABLE.epInt + "...\n");
    loadEpisodeInfo(INFO_TABLE, ACTION_TABLE);
}

function setupObjects70()
{
    print("Setup Objects for ep" + INFO_TABLE.epInt + "...\n");

    // Characters
    local playerID = createPlayerCadet();
    moveTo(playerID, 1180, 180, 603);
    setActivePlayer(playerID);

    if (objID("miranda") == false) createCharacter("miranda");
    local mirandaID = objID("miranda");
    moveTo(mirandaID, 909, 191, 603);

    // Character Inventory
    // NOTHING !!!

    // Setup GameItems
    local crateID = createItem("smallcrate");
    moveTo(crateID, 970, 270, 603);

    // Hide/Show Trigger
    local hideShowID = createTriggerRect("Hide And Show", 1400, 100, 603, 100, 90, "hideShowEnter");
    setStringProp(hideShowID, "onExitScript", "hideShowExit");
    setBoolProp(hideShowID, "playerOnly", true);
    setBoolProp(hideShowID, "destroyOnTrigger", false);

    // Door Switch Trigger
    local hideShowID = createTriggerRect("Door Switch", 1400, 250, 603, 100, 90, "doorSwitchPressed");
    setBoolProp(hideShowID, "anyGameItem", true);

    // Lock/Unlock Doors
    setIntProp(objID("exit_603B"), "doorMode", ALWAYS_CLOSED);

    // End Setup
    setupObjectsDone();
}

function startEpisode70()
{
    print("Start Episode " + INFO_TABLE.epInt + "...\n");
    showSimpleMessage("Welcome to Demo Land");
}

//------------------------------------------
// REQ SCRIPTS
//------------------------------------------

function showMissionStep70()
{
    local currentStep = getInt("missionStep");
    switch (currentStep) {
        case 1: showSimpleMessage("Stop the wedding"); break;
        case 2: showSimpleMessage("Find a lost sheep"); break;
        default: showSimpleMessage("Mission unknown"); break;
    }
}

//------------------------------------------
// WORK AREA
//------------------------------------------

function hideShowEnter(trigHitID)
{
    print("entered trigger hideShow - Helpful Debug message\n");

    if (objID("smallcrate") == false) {
        print("ERROR crate note found\n");
        return;
    }

    local crateID = objID("smallcrate");
    print("crateID is " + crateID + "\n");
    setObjectProp(crateID, "isHidden", true);
}

function hideShowExit(trigHitID)
{
    print("exited trigger hideShow - Helpful Debug message\n");

    if (objID("smallcrate") == false) {
        print("ERROR crate note found\n");
        return;
    }

    local crateID = objID("smallcrate");
    print("crateID is "+ crateID +"\n");
    setObjectProp(crateID, "isHidden", false);
}

function doorSwitchPressed(trigHitID)
{
    print("door Switch Pressed\n");
    setIntProp(objID("exit_603B"), "doorMode", ALWAYS_OPEN);

}

function mirandaHungryTest()
{
    showMessage("I need to eat. Give me foooood!", objID("miranda"), ANGRY, ACTIVE);
}

function feedMirandaFood(draggedObjID)
{
    walkToObject(playerID(),"");
    moveTo( draggedObjID, 800, 300, 666 ); // remove foodpacj
    playSound("swallow.m4a");
    showMessage("Yuuuuummm!", objID("miranda"), HAPPY, ACTIVE);

    showMessage("Thank you for the food.", objID("miranda"), HAPPY, ACTIVE);
    showMessage("Here is a gift for you.", objID("miranda"), HAPPY, ACTIVE);

    playSound("sounds/chime.m4a");
    addToContainer(playerID(), createItem("brainwave_tape"));
}

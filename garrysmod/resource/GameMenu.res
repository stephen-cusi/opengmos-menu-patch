"GameMenu"
{
    "ReturnToSession"
    {
        "label" "#GameUI_GameMenu_ResumeGame"
        "command" "ResumeGame"
        "OnlyInGame" "1"
    }

    "StartSession"
    {
        "label" "#GameUI_StartNewGame"
        "command" "OpenCreateMultiplayerGameDialog"
    }

    "BrowseServers"
    {
        "label" "#GameUI_GameMenu_FindServers"
        "command" "OpenServerBrowser"
    }

    "ManageAddons"
    {
        "label" "#HL2SB_MainMenu_Addons"
        "command" "engine OpenAddonsDialog"
    }

    "Preferences"
    {
        "label" "#GameUI_GameMenu_Options"
        "command" "OpenOptionsDialog"
    }

    "SavedGames"
    {
        "label" "#GameUI_GameMenu_LoadGame"
        "command" "OpenLoadGameDialog"
        "notmulti" "1"
    }

    "SaveSession"
    {
        "label" "#GameUI_GameMenu_SaveGame"
        "command" "OpenSaveGameDialog"
        "OnlyInGame" "1"
        "notmulti" "1"
    }

    "LeaveSession"
    {
        "label" "#GameUI_GameMenu_Disconnect"
        "command" "engine disconnect"
        "OnlyInGame" "1"
    }

    "QuitOpenGMoS"
    {
        "label" "#GameUI_GameMenu_Quit"
        "command" "Quit"
    }
}

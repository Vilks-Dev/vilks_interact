Config = {}


Config.DefaultKey = 38   -- Touche par défaut pour l'interaction (38 = touche E par défaut)
Config.DefaultDistance = 2.5 -- Distance maximale pour activer l'interaction (en mètres)
Config.CheckInterval = 5 -- Intervalle de vérification de l'interaction (en secondes)
Config.FarCheckInterval = 500 -- Intervalle de vérification quand on est loin (en millisecondes)



-- Configuration des effets sonores
Config.Effects = {
    soundOnInteract = true, -- Activer le son lors de l'interaction (true = oui, false = non)
    -- Nom du son à jouer
    -- Exemple : "SELECT" = son de sélection/menu (un "click" court)
    -- Autres exemples courants : "CANCEL", "CONFIRM_BEEP", "ERROR", "HIGHLIGHT", "EXIT"
    soundName = "SELECT",
    --   Où trouver la liste complète des sons :
    --   1. Liste officielle des Frontend Sounds : https://rebarv.com/data/frontend-sounds/ - https://runtime.fivem.net/doc/natives/#n_AUDIO - https://github.com/citizenfx/natives 
    --     → Filtrer par "HUD_FRONTEND_DEFAULT_SOUNDSET" pour voir tous les sons disponibles
    soundSet = "HUD_FRONTEND_DEFAULT_SOUNDSET"     -- Ce soundSet contient des sons d'interface : clicks
}

-- Tableau des touches avec leur code numérique 
Config.Keys = {
    E = 38,
    G = 47,
    H = 74,
    F = 23,
    X = 73,
    Y = 246,
    Z = 20,
    U = 303,
    ENTER = 18,
    BACKSPACE = 177,
    DELETE = 178,
    SPACE = 22,
    LSHIFT = 21,
    LCTRL = 36,
    LALT = 19,
    TAB = 37
}


-- Tableau inverse : code numérique → nom de touche (pour affichage)
Config.KeyNames = {
    [38] = "E",
    [47] = "G",
    [74] = "H",
    [23] = "F",
    [73] = "X",
    [246] = "Y",
    [20] = "Z",
    [303] = "U",
    [18] = "ENTREE",
    [177] = "RETOUR",
    [178] = "SUPPR",
    [22] = "ESPACE",
    [21] = "MAJ",
    [36] = "CTRL",
    [19] = "ALT",
    [37] = "TAB"
}


Config.InteractPoints = {}
# 🎯 vilks_interact

Un système d'interaction 3D (NUI) pour FiveM, ultra fluide, optimisé et **standalone**. Il projette un indicateur sur l'écran du joueur pour remplacer les vieux marqueurs au sol.

---

## ✨ Fonctionnalités

* 🚀 **0.00 ms** au repos (les threads s'adaptent dynamiquement à la distance).
* 📍 **Points fixes :** Créez des interactions sur des coordonnées précises.
* 🚗 **Entités mobiles :** Attachez une interaction directement sur un véhicule, un ped ou un objet (l'UI le suit en temps réel).
* 🎨 **Customisable :** Changez la couleur (thème), le texte et la touche facilement.

---

## 🛠️ Comment l'utiliser (Exemple)

C'est ultra simple, tout se gère via des **exports**. Voici comment l'associer à votre propre script pour **ouvrir un magasin** par exemple :

```lua
-- Ajouter le point d'interaction au sol
exports['vilks_interact']:AddInteractPoint({
    id = "magasin_central",
    coords = vec3(25.67, -1347.32, 29.5),
    label = "Ouvrir la boutique",
    key = 38,       -- Touche E
    theme = "green", -- Couleur de votre UI (gérée en CSS)
    
    -- Ce qui se passe quand on appuie sur la touche :
    onInteract = function()
        -- Vous liez votre propre menu ici !
        TriggerEvent('mon_script:ouvrirMenuMagasin')
    end
})

```

### 🗑️ Supprimer le point

Quand vous n'en avez plus besoin (ou à l'arrêt de votre script) :

```lua
exports['vilks_interact']:RemoveInteractPoint("magasin_central")

```

---

## ⚙️ Configuration

Tout se passe dans le `config.lua` pour modifier les touches par défaut, les labels (E, G, CTRL...) et activer/désactiver le son lors de l'interaction.
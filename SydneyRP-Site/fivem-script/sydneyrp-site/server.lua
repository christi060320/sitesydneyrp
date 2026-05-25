-- ============================================
--   SydneyRP - Commande /site
--   Affiche le lien du site aux joueurs
-- ============================================

local SITE_URL = "https://sydneyrp.fr"

-- Couleurs pour le chat (format ^couleur)
-- ^1 Rouge | ^2 Vert | ^3 Jaune | ^4 Bleu | ^5 Cyan | ^6 Violet | ^7 Blanc

local function sendChatMessage(source, message)
    TriggerClientEvent('chat:addMessage', source, {
        color = { 255, 165, 0 },  -- Orange
        multiline = true,
        args = { "🌐 SydneyRP", message }
    })
end

-- Commande /site
RegisterCommand("site", function(source, args, rawCommand)
    if source == 0 then
        -- Appelé depuis la console serveur
        print("[SydneyRP] Site : " .. SITE_URL)
        return
    end

    sendChatMessage(source, "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    sendChatMessage(source, "^3📋 Règlements, Staff, Sanctions & FAQ")
    sendChatMessage(source, "^2🔗 " .. SITE_URL)
    sendChatMessage(source, "^7Consulte le site avant de jouer !")
    sendChatMessage(source, "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
end, false)

-- Suggestion de la commande dans le chat
TriggerEvent('chat:addSuggestion', '/site', 'Affiche le lien du site SydneyRP')

addEventHandler("onClientResourceStart", root, function()
    showPlayerHudComponent("all", false)
    showChat(true)
end
)

function montarHud()
    local dinheiro = getPlayerMoney( theplayer )
    local vida = getElementHealth( localplayer )
    local colete = getPlayerArmor( theplayer )
   -- local respiracao =
    local iconSize = 32
    local margin = 10 
    local x = screenW - (iconSize + margin)

    -- Todas na mesma altura (topo da tela)
    local y = margin
    dxDrawImage(x - (iconSize + margin) * 0, y, iconSize, iconSize, "Ellipse1.png" )
    dxDrawImage(x - (iconSize + margin) * 1, y, iconSize, iconSize, "Ellipse2.png" )
   -- dxDrawImage(x - (iconSize + margin) * 2, y, iconSize, iconSize, "dinheiro.png")
end
addEventHandler("onClientRender", root, montarHud)
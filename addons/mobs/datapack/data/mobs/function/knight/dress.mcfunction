# As the driver. The engine has no command yet to give an NPC items with a look of their own
data modify entity @s CustomName set value {text:"Ashen Knight",color:"white"}
function phantom:internal/npc/load
data modify storage phantom:ctx npc.equipment set value $KNIGHT_ITEMS
function phantom:internal/npc/save
function phantom:internal/npc/find_body
function phantom:internal/inventory/wear

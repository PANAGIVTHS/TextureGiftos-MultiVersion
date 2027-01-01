# As that player
data modify storage mobs: look.worn.mainhand set from entity @s SelectedItem
data modify storage mobs: look.worn.offhand set from entity @s equipment.offhand
data modify storage mobs: look.worn.head set from entity @s equipment.head
data modify storage mobs: look.worn.chest set from entity @s equipment.chest
data modify storage mobs: look.worn.legs set from entity @s equipment.legs
data modify storage mobs: look.worn.feet set from entity @s equipment.feet
function mobs:skinwalker/only_looks {slot:"mainhand"}
function mobs:skinwalker/only_looks {slot:"offhand"}
function mobs:skinwalker/only_looks {slot:"head"}
function mobs:skinwalker/only_looks {slot:"chest"}
function mobs:skinwalker/only_looks {slot:"legs"}
function mobs:skinwalker/only_looks {slot:"feet"}

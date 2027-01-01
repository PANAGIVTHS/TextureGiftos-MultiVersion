# In the coffin. Our runes are another datapack: without it these lines do nothing. Written out, its name would keep the world from loading
function mobs:digger/rune {loot:"runes:any"}
function mobs:digger/rune {loot:"runes:any"}
function mobs:digger/rune {loot:"runes:any"}
execute if score #runes mobs.x matches 1 run function mobs:digger/rune {loot:"runes:any"}

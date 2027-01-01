# Macro: {damage}
$execute if entity @e[tag=mobs.opener,distance=..32] run return run damage @s $(damage) mobs:opening by @e[tag=mobs.opener,distance=..32,limit=1]
$damage @s $(damage) mobs:opening

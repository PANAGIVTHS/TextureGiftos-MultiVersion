execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..9] run return 0
playsound minecraft:block.beacon.ambient hostile @a ~ ~ ~ 1.5 1.8
damage @p[gamemode=!creative,gamemode=!spectator,distance=..9] $WISP_DRAIN minecraft:magic by @s
function mobs:more/heal {by:35,to:100}
execute at @p[gamemode=!creative,gamemode=!spectator,distance=..9] facing entity @s eyes run function mobs:wisp/thread

# A place nearby that the one it copied cannot see, as a marker with the tag mobs.hideout
kill @e[type=marker,tag=mobs.hideout,distance=..64]
scoreboard players operation #as mobs.as = @s mobs.as
execute as @a[distance=..96] if score @s mobs.pid = #as mobs.as run tag @s add mobs.seeker
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
summon marker ~ ~ ~ {Tags:["mobs.hideout"]}
execute store result storage mobs: who.top int 1 run data get entity @s Pos[1]
function mobs:skinwalker/hide/spread with storage mobs: who
# Not where it stands now, and not past them
execute as @e[type=marker,tag=mobs.hideout,distance=..5] run kill @s
execute as @e[type=marker,tag=mobs.hideout,distance=..40] at @s if entity @a[tag=mobs.seeker,distance=..9] run kill @s
execute as @e[type=marker,tag=mobs.hideout,distance=..40] at @s run function mobs:skinwalker/hide/seen
tag @a remove mobs.seeker

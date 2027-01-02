# Where to next? That place gets a marker with mobs.spot
function mobs:hollow/nowhere
kill @e[type=marker,tag=mobs.spot]
kill @e[type=marker,tag=mobs.pane]
kill @e[type=marker,tag=mobs.wick]
tag @p[gamemode=!creative,gamemode=!spectator,distance=..64,tag=mobs.followed] add mobs.prey
execute unless entity @a[tag=mobs.prey] run tag @p[gamemode=!creative,gamemode=!spectator,distance=..64] add mobs.prey
# Somebody with a torch in their hand: it keeps away from that
execute if entity @a[tag=mobs.prey,predicate=mobs:holds_light] if score @s mobs.near matches ..8 run scoreboard players set @s mobs.near 9
tag @s remove mobs.strides
execute if predicate {condition:"random_chance",type:"random_chance",chance:0.6} run tag @s add mobs.strides
scoreboard players set #in mobs.x 0
scoreboard players set #i_am_in mobs.x 0
execute at @a[tag=mobs.prey] store result score #in mobs.x run function mobs:hollow/roof
execute store result score #i_am_in mobs.x run function mobs:hollow/roof
# Under a branch is not in the house. Only if nothing is between them
scoreboard players operation #covered mobs.x = #i_am_in mobs.x
function mobs:hollow/hunt/walled
execute if entity @s[tag=mobs.walled] run scoreboard players set #i_am_in mobs.x 0
tag @s remove mobs.around_house
execute if score #in mobs.x matches 1 if score #i_am_in mobs.x matches 0 run tag @s add mobs.around_house
# They are in a house, and it is not: to a window, or to the door. Somebody saw it there just now: first away from the house
execute if score #in mobs.x matches 1 if score #i_am_in mobs.x matches 0 unless score @s mobs.slips matches 1.. run function mobs:hollow/choose_house
# Sometimes around the corner of the house, and out in the open more often. After a corner it is rather something else, like a tree
execute if entity @e[type=marker,tag=mobs.spot] if entity @s[tag=!mobs.ground_only] if predicate {condition:"random_chance",type:"random_chance",chance:0.3} run tag @s add mobs.to_corner
execute unless entity @e[type=marker,tag=mobs.spot] if entity @s[tag=!mobs.ground_only,tag=!mobs.from_corner] if predicate {condition:"random_chance",type:"random_chance",chance:0.8} run tag @s add mobs.to_corner
execute unless entity @e[type=marker,tag=mobs.spot] if entity @s[tag=!mobs.ground_only,tag=mobs.from_corner] if predicate {condition:"random_chance",type:"random_chance",chance:0.5} run tag @s add mobs.to_corner
# After a moment of darkness, too
execute unless entity @e[type=marker,tag=mobs.spot] if entity @s[tag=mobs.ground_only] if predicate {condition:"random_chance",type:"random_chance",chance:0.45} run tag @s add mobs.to_corner
execute if entity @s[tag=mobs.to_corner] run function mobs:hollow/corner/instead
tag @s remove mobs.to_corner
# A torch that is in its way
execute unless entity @e[type=marker,tag=mobs.spot] if entity @s[tag=!mobs.ground_only] if predicate {condition:"random_chance",type:"random_chance",chance:0.22} at @a[tag=mobs.prey,limit=1] run function mobs:hollow/light/find
execute if entity @e[type=marker,tag=mobs.wick] if entity @e[type=marker,tag=mobs.spot] run tag @s add mobs.at_light
# In the same high room or cave: under the ceiling above them
execute unless entity @e[type=marker,tag=mobs.spot] if entity @s[tag=!mobs.ground_only] if score #in mobs.x = #covered mobs.x if predicate {condition:"random_chance",type:"random_chance",chance:0.35} run function mobs:hollow/choose_above
# Near enough: right behind them
execute unless entity @e[type=marker,tag=mobs.spot] unless score @s mobs.hides matches 1.. if score @s mobs.near matches ..5 at @a[tag=mobs.prey] rotated ~ 0 positioned ^ ^ ^-2.4 if block ~ ~ ~ #mobs:open unless block ~ ~-1 ~ #mobs:open run summon marker ~ ~ ~ {Tags:["mobs.spot","mobs.behind"]}
execute if entity @e[type=marker,tag=mobs.behind] run tag @s add mobs.looming
# Behind a tree
scoreboard players set #tries mobs.x 45
execute unless entity @e[type=marker,tag=mobs.spot] if score #in mobs.x matches 0 if predicate {condition:"random_chance",type:"random_chance",chance:0.85} at @a[tag=mobs.prey,limit=1] run function mobs:hollow/tree/find
execute if entity @e[type=marker,tag=mobs.trunk] run tag @s add mobs.at_tree
# Or somewhere they do not look
scoreboard players set #tries mobs.x 14
execute unless entity @e[type=marker,tag=mobs.spot] run function mobs:hollow/around
execute unless entity @e[type=marker,tag=mobs.spot] run summon marker ~ ~ ~ {Tags:["mobs.spot"]}
tag @a[tag=mobs.prey] remove mobs.prey
kill @e[type=marker,tag=mobs.been]
kill @e[type=marker,tag=mobs.been_corner]

# The place on the other side. mobs.x: how high the window is above the ground there
scoreboard players set #fall mobs.x 0
$execute if block ~ ~ ~ #minecraft:wooden_doors rotated ~ 0 positioned ^ ^ ^1.5 if block ~ ~ ~ #mobs:open align y run return run function mobs:hollow/outside_at {what:"$(what)"}
# Straight in front of the glass: of its four sides, the one that they look out of
execute rotated ~ 0 run summon marker ^ ^ ^1.5 {Tags:["mobs.beyond"]}
$execute align xyz positioned ~0.5 ~ ~0.5 unless entity @e[type=marker,tag=mobs.pane,distance=..0.5] run summon marker ~ ~ ~ {Tags:["mobs.pane","$(what)"]}
$execute align xyz positioned ~0.5 ~ ~0.5 positioned ~1.15 ~ ~ if entity @e[type=marker,tag=mobs.beyond,distance=..1.1] if block ~ ~ ~ #mobs:open run function mobs:hollow/outside_at {what:"$(what)"}
$execute align xyz positioned ~0.5 ~ ~0.5 positioned ~-1.15 ~ ~ if entity @e[type=marker,tag=mobs.beyond,distance=..1.1] if block ~ ~ ~ #mobs:open run function mobs:hollow/outside_at {what:"$(what)"}
$execute align xyz positioned ~0.5 ~ ~0.5 positioned ~ ~ ~1.15 if entity @e[type=marker,tag=mobs.beyond,distance=..1.1] if block ~ ~ ~ #mobs:open run function mobs:hollow/outside_at {what:"$(what)"}
$execute align xyz positioned ~0.5 ~ ~0.5 positioned ~ ~ ~-1.15 if entity @e[type=marker,tag=mobs.beyond,distance=..1.1] if block ~ ~ ~ #mobs:open run function mobs:hollow/outside_at {what:"$(what)"}
kill @e[type=marker,tag=mobs.beyond]

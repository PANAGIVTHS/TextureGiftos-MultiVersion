# In a block, turned towards them: straight on, until there is a wall three blocks high
scoreboard players remove #steps mobs.x 1
execute if score #steps mobs.x matches ..0 run return 0
execute if entity @a[tag=mobs.prey,distance=..4] run return 0
execute if function mobs:hollow/corner/wall run return run function mobs:hollow/corner/side
# A step up, straight on, or a step down
execute positioned ^ ^1 ^1 unless block ~ ~-1 ~ #mobs:open if block ~ ~ ~ #mobs:open if block ~ ~1 ~ #mobs:open run return run function mobs:hollow/corner/ahead
execute unless block ^ ^ ^1 #mobs:open run return 0
execute unless block ^ ^1 ^1 #mobs:open run return 0
execute unless block ^ ^-1 ^1 #mobs:open positioned ^ ^ ^1 run return run function mobs:hollow/corner/ahead
execute unless block ^ ^-2 ^1 #mobs:open positioned ^ ^-1 ^1 run return run function mobs:hollow/corner/ahead

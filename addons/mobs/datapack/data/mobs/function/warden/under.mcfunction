# He digs his way to whoever he hunts, and the earth over him moves
particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.1 ~ 0.9 0.05 0.9 0.1 30
particle minecraft:block{block_state:"minecraft:soul_soil"} ~ ~0.3 ~ 0.3 0.2 0.3 0.1 10
playsound minecraft:block.rooted_dirt.step hostile @a ~ ~ ~ 1.5 0.5
scoreboard players operation #new mobs.id = @s phantom.id
execute if entity @s[tag=mobs.sunken] facing entity @p[gamemode=!creative,gamemode=!spectator,distance=3..40] feet rotated ~ 0 positioned ^ ^ ^2.2 if block ~ ~0.5 ~ #mobs:open unless block ~ ~-0.5 ~ #mobs:open run function mobs:more/go_there

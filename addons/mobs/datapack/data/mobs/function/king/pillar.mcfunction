# Fire comes up where they are now: a second later
execute at @a[gamemode=!creative,gamemode=!spectator,distance=..24] run summon marker ~ ~ ~ {Tags:["mobs.pillar","mobs.new_part"]}
scoreboard players set @e[type=marker,tag=mobs.new_part,distance=..32] mobs.time 32
tag @e[type=marker,tag=mobs.pillar] remove mobs.new_part
execute at @a[gamemode=!creative,gamemode=!spectator,distance=..24] run playsound minecraft:item.firecharge.use hostile @a ~ ~ ~ 1 0.5

scoreboard players operation @s tenryu.hit = #slash tenryu.id
# Never the owner's pets
execute on owner if entity @s[tag=tenryu.owner] run return 0
# Damage times 100. Another addon can change it through this tag.
scoreboard players set #power tenryu.power $SLASH_POWER
function #tenryu:slash_power
execute store result storage tenryu: slash.damage double 0.01 run scoreboard players get #power tenryu.power
function tenryu:slash/damage with storage tenryu: slash
execute at @s run particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1
execute at @s run playsound minecraft:block.amethyst_cluster.break player @a ~ ~ ~ 1 0.7

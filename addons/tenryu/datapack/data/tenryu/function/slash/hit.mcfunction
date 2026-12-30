scoreboard players operation @s tenryu.hit = #slash tenryu.id
# Never the owner's pets
execute on owner if entity @s[tag=tenryu.owner] run return 0
damage @s $SLASH_DAMAGE tenryu:hollow_crescent by @p[tag=tenryu.owner]
execute at @s run particle minecraft:sweep_attack ~ ~1 ~ 0 0 0 0 1
execute at @s run playsound minecraft:block.amethyst_cluster.break player @a ~ ~ ~ 1 0.7

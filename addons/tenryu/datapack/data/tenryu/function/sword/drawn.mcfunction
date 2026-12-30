scoreboard players remove @s tenryu.energy 1
scoreboard players add @s tenryu.scream 1
execute if score @s tenryu.scream matches 50.. run playsound minecraft:block.sculk_shrieker.shriek player @a ~ ~ ~ 0.25 0.6
execute if score @s tenryu.scream matches 50.. run scoreboard players set @s tenryu.scream 0
execute if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] run function tenryu:sword/bar_drawn
execute if score @s tenryu.energy matches ..0 run function tenryu:sword/seal_all

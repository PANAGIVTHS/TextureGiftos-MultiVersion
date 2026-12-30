scoreboard players set @s tenryu.lock 1
scoreboard players set @s tenryu.charge 0
# Too weak: it needs at least a quarter of its strength
execute if score @s tenryu.energy matches ..$ENERGY_QUARTER run playsound minecraft:block.amethyst_block.hit player @s ~ ~ ~ 1 0.5
execute if score @s tenryu.energy matches ..$ENERGY_QUARTER run return run title @s actionbar {text:"It is still resting",color:"#5AA6CF"}
item modify entity @s weapon.mainhand tenryu:drawn
scoreboard players set @s tenryu.scream 0
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 1 1.4
playsound minecraft:block.sculk_shrieker.shriek player @a ~ ~ ~ 0.7 0.8
playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 1 0.7
particle minecraft:sculk_soul ~ ~1 ~ 0.4 0.5 0.4 0.02 12

execute unless score @s tenryu.energy matches $SLASH_COST.. run return run title @s actionbar {text:"Not enough strength left",color:"#5AA6CF"}
execute if score @s tenryu.charge matches 1 run playsound minecraft:entity.warden.heartbeat player @a ~ ~ ~ 1 1
execute if score @s tenryu.charge matches 7 run playsound minecraft:entity.warden.heartbeat player @a ~ ~ ~ 1 1.3
execute if score @s tenryu.charge matches $SLASH_CHARGE run playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 1.5 0.6
execute if score @s tenryu.charge matches $SLASH_CHARGE.. anchored eyes run particle minecraft:electric_spark ^-0.7 ^-0.2 ^1.4 0.15 0.3 0.15 0.05 2

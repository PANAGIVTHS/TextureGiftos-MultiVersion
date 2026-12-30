# Out of time: it returns to its sheath by itself, wherever the player keeps it
scoreboard players set @s tenryu.energy 0
execute if items entity @s weapon.offhand *[custom_data~{tenryu:"drawn"}] run item modify entity @s weapon.offhand tenryu:sealed
execute if items entity @s player.cursor *[custom_data~{tenryu:"drawn"}] run item modify entity @s player.cursor tenryu:sealed
$SEAL_INVENTORY
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 1 0.8
playsound minecraft:entity.warden.death player @a ~ ~ ~ 0.4 1.6

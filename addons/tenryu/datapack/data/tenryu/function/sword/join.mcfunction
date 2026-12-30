# The bare sword and its sheath become one
scoreboard players set @s tenryu.lock 1
scoreboard players set @s tenryu.charge 0
execute unless items entity @s weapon.offhand *[custom_data~{tenryu:"sheath"}] run return run title @s actionbar {text:"Hold its sheath in your left hand",color:"#5AA6CF"}
item replace entity @s weapon.offhand with minecraft:air
scoreboard players set @s tenryu.energy $ENERGY_MAX
function tenryu:sword/seal
particle minecraft:sculk_soul ~ ~1 ~ 0.4 0.5 0.4 0.05 30

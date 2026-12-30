execute unless score @s tenryu.energy matches 0.. run scoreboard players set @s tenryu.energy $ENERGY_MAX

# Right-click let go: slash if it was held long enough
scoreboard players add @s tenryu.idle 1
execute if score @s tenryu.idle matches 2 if score @s tenryu.charge matches $SLASH_CHARGE.. if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] run function tenryu:slash/start
execute if score @s tenryu.idle matches 2.. run scoreboard players set @s tenryu.charge 0
execute if score @s tenryu.idle matches 6.. run scoreboard players set @s tenryu.lock 0

# Drawn anywhere on the player: time runs out. Otherwise it slowly comes back.
tag @s remove tenryu.drawn
execute if items entity @s container.* *[custom_data~{tenryu:"drawn"}] run tag @s add tenryu.drawn
execute if items entity @s weapon.offhand *[custom_data~{tenryu:"drawn"}] run tag @s add tenryu.drawn
execute if items entity @s player.cursor *[custom_data~{tenryu:"drawn"}] run tag @s add tenryu.drawn
execute if entity @s[tag=tenryu.drawn] run function tenryu:sword/drawn
execute if entity @s[tag=!tenryu.drawn] if score @s tenryu.energy matches ..$ENERGY_LAST run function tenryu:sword/recharge

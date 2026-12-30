# Runs every tick while right-click is held
advancement revoke @s only tenryu:right_click
scoreboard players set @s tenryu.idle 0
execute if score @s tenryu.lock matches 1 run return 0
scoreboard players add @s tenryu.charge 1

# Sneaking draws, seals or sheathes
execute if predicate tenryu:sneaking if score @s tenryu.charge matches 1 if items entity @s weapon.mainhand *[custom_data~{tenryu:"sealed"}] at @s run return run function tenryu:sword/draw
execute if predicate tenryu:sneaking if score @s tenryu.charge matches 1 if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] at @s run return run function tenryu:sword/seal
execute if score @s tenryu.charge matches 1 if items entity @s weapon.mainhand *[custom_data~{tenryu:"bare"}] at @s run return run function tenryu:sword/join

execute if items entity @s weapon.mainhand *[custom_data~{tenryu:"drawn"}] at @s run function tenryu:slash/charge

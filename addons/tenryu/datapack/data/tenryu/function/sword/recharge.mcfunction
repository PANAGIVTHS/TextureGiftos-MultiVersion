scoreboard players add @s tenryu.recharge 1
execute if score @s tenryu.recharge matches $RECHARGE.. run scoreboard players add @s tenryu.energy 1
execute if score @s tenryu.recharge matches $RECHARGE.. run scoreboard players set @s tenryu.recharge 0
execute if items entity @s weapon.mainhand *[custom_data~{tenryu:"sealed"}] run function tenryu:sword/bar_sealed

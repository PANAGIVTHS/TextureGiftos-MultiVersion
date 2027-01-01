# Put #amount above the mob that runs this
execute if entity @s[tag=damage_numbers.hidden] run return 0
execute if score #amount damage_numbers matches 100000.. run scoreboard players set #amount damage_numbers 99999
$TIERS
execute unless score #by_damage damage_numbers matches 1 run function damage_numbers:crit_color
execute store result storage damage_numbers: number.x double 0.01 run random value -12..12
execute store result score #path damage_numbers run random value 0..3
execute if score #path damage_numbers matches 0 run data modify storage damage_numbers: number.path set value "left_near"
execute if score #path damage_numbers matches 1 run data modify storage damage_numbers: number.path set value "left_far"
execute if score #path damage_numbers matches 2 run data modify storage damage_numbers: number.path set value "right_near"
execute if score #path damage_numbers matches 3 run data modify storage damage_numbers: number.path set value "right_far"
scoreboard players operation #rest damage_numbers = #amount damage_numbers
execute store result storage damage_numbers: number.e int 1 run function damage_numbers:digit
execute store result storage damage_numbers: number.d int 1 run function damage_numbers:digit
execute store result storage damage_numbers: number.c int 1 run function damage_numbers:digit
execute store result storage damage_numbers: number.b int 1 run function damage_numbers:digit
execute store result storage damage_numbers: number.a int 1 run function damage_numbers:digit
$LINES
execute if score #amount damage_numbers matches 0..9 run data modify storage damage_numbers: number merge value {a:"",b:"",c:"",d:"",sa:"",sb:"",sc:"",sd:""}
execute if score #amount damage_numbers matches 10..99 run data modify storage damage_numbers: number merge value {a:"",b:"",c:"",sa:"",sb:"",sc:"",sd:"$S"}
execute if score #amount damage_numbers matches 100..999 run data modify storage damage_numbers: number merge value {a:"",b:"",sa:"",sb:"",sc:"$S",sd:"$S"}
execute if score #amount damage_numbers matches 1000..9999 run data modify storage damage_numbers: number merge value {a:"",sa:"",sb:"$S",sc:"$S",sd:"$S"}
execute if score #amount damage_numbers matches 10000.. run data modify storage damage_numbers: number merge value {sa:"$S",sb:"$S",sc:"$S",sd:"$S"}
execute if score @s damage_numbers.height matches 1.. store result storage damage_numbers: number.y double 0.01 run scoreboard players get @s damage_numbers.height
execute if score @s damage_numbers.height matches 1.. run return run function damage_numbers:spawn_at with storage damage_numbers: number
execute anchored eyes positioned ^ ^ ^ positioned ~ ~0.55 ~ run function damage_numbers:spawn with storage damage_numbers: number

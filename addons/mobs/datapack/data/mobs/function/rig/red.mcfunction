# As a mob that was just hit: red for a moment, like any other
scoreboard players set @s mobs.red 7
execute on passengers run data modify entity @s item.components."minecraft:custom_model_data" set value {colors:[16751760]}

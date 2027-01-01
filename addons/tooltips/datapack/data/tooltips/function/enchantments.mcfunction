# Runs as a player: lists the enchantments of each weapon in its tooltip, if they changed
scoreboard players set @s tooltips 0
data modify storage tooltips: todo set value []
execute if items entity @s container.* *[custom_data~{tooltips:{}}] run data modify storage tooltips: todo append from entity @s Inventory[{components:{"minecraft:custom_data":{tooltips:{}}}}]
execute if items entity @s weapon.offhand *[custom_data~{tooltips:{}}] run function tooltips:enchantments/offhand
execute if data storage tooltips: todo[0] run function tooltips:enchantments/next

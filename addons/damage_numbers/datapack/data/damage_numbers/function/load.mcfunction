# Health at the last look, times 10
scoreboard objectives add damage_numbers.health dummy
# Which of 10 groups a mob is in: far mobs are looked at in turns
scoreboard objectives add damage_numbers.group dummy
# The last tick a mob was seen alive
scoreboard objectives add damage_numbers.alive dummy
scoreboard objectives add damage_numbers.age dummy
# Crit level of the last hit, set by other addons
scoreboard objectives add damage_numbers.crits dummy
# How high above its feet the numbers of a mob start, in hundredths of a block. Other datapacks can set it, see of_mob/height
scoreboard objectives add damage_numbers.height dummy
# Everything else, such as #now and the digits
scoreboard objectives add damage_numbers dummy
scoreboard players set #10 damage_numbers 10
execute unless score #by_damage damage_numbers matches 0..1 run scoreboard players set #by_damage damage_numbers $BY_DAMAGE
execute unless data storage damage_numbers: mobs run data modify storage damage_numbers: mobs set value []

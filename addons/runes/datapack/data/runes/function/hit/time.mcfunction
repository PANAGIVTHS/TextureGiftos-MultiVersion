# Waiting damage of effects comes one tick later, or at once with a fast sword: there the next
# hit comes just when the protection of the mob ends
execute store result score #now runes run time query gametime
scoreboard players operation @s runes.hit_at = #now runes
scoreboard players operation @s runes.due = #now runes
scoreboard players add @s runes.due 1
execute if score #speed runes matches 111.. if score @s runes.waiting matches 1 run function runes:effect/deliver

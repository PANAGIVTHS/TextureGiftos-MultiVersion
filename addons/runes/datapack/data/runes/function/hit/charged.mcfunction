# Runs as the player. Datapacks cannot see the charge of a weapon, but only a fully charged one does
# its whole damage. This also notices swings that hit nothing and changes of the held item.
scoreboard players set #charged runes 0
execute store result score #part runes run attribute @s minecraft:attack_damage get 100
execute if score #dealt runes < #part runes run return 0
scoreboard players set #charged runes 1
execute unless predicate runes:in_air run return 0
# Minecraft adds half to a falling hit, from 90% charge on. Without the full charge that is
# somewhere between 1.25 and 1.5 times the damage.
scoreboard players operation #part runes *= #5 runes
scoreboard players operation #part runes /= #4 runes
execute if score #dealt runes < #part runes run return 0
scoreboard players operation #part runes *= #6 runes
scoreboard players operation #part runes /= #5 runes
execute if score #dealt runes < #part runes run scoreboard players set #charged runes 0

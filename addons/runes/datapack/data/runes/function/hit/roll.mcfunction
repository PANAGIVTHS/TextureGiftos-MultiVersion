# #hit: damage of this hit times 100, a crit or not
scoreboard players operation #hit runes = #damage runes
scoreboard players set #crit runes 0
execute store result score #roll runes run random value 0..999
execute if score #roll runes < #crit_chance runes run scoreboard players set #crit runes 1
execute if score #crit runes matches 1 run scoreboard players operation #hit runes *= #crit_damage runes
execute if score #crit runes matches 1 run scoreboard players operation #hit runes /= #100 runes

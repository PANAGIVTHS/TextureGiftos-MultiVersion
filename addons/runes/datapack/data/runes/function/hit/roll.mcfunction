# #hit: damage of this hit times 100. #level: its crit level. Every full 100% of crit chance is a
# sure level, and the rest is the chance for one more.
scoreboard players operation #level runes = #crit_chance runes
scoreboard players operation #level runes /= #1000 runes
scoreboard players operation #part runes = #crit_chance runes
scoreboard players operation #part runes %= #1000 runes
execute store result score #roll runes run random value 0..999
execute if score #roll runes < #part runes run scoreboard players add #level runes 1
function runes:hit/strength

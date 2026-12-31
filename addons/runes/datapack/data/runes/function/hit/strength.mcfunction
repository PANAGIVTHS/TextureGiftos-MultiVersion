# damage x (1 + level x (crit damage - 1))
scoreboard players operation #part runes = #crit_damage runes
scoreboard players remove #part runes 100
scoreboard players operation #part runes *= #level runes
scoreboard players add #part runes 100
scoreboard players operation #hit runes = #damage runes
scoreboard players operation #hit runes *= #part runes
scoreboard players operation #hit runes /= #100 runes

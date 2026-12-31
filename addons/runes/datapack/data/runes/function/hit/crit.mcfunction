$damage @s $(amount) runes:crit by @a[tag=runes.me,limit=1]
# The crit level for the damage number, if that addon is there
scoreboard players operation @s damage_numbers.crits += #level runes
particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.4 12
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 1.1

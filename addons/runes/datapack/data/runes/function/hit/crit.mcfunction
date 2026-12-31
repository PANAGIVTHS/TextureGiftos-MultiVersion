$damage @s $(amount) runes:crit by @a[tag=runes.me,limit=1]
# One crit level more for the damage number, if that addon is there
scoreboard players add @s damage_numbers.crits 1
particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.4 12
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 1.1

# Minecraft protects a mob for half a second after any damage. An effect between two hits of the
# sword would weaken the second one. So the damage is done right after a hit, or at once if
# nobody has hit the mob for a second.
scoreboard players operation #part runes = #now runes
scoreboard players operation #part runes -= @s runes.hit_at
execute if score #part runes matches 0..19 unless score @s runes.due = #now runes run return 0
function runes:effect/deliver

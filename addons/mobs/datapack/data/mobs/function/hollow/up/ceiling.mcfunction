# From their head up: a ceiling that is high enough, and somewhere not right above them
scoreboard players set #up mobs.x 0
execute if block ~ ~ ~ #mobs:open run function mobs:hollow/up/ceiling_on

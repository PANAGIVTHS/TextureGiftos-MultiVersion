# Remembers what the player with the tag mobs.studied looks like and wears, on the part that is its face. Macro: {as}: look or prey
execute as @a[tag=mobs.studied,limit=1] run function mobs:skinwalker/study_player
tag @a remove mobs.studied
$function mobs:skinwalker/keep_look {as:"$(as)"}

# Whoever it just killed is the next one
execute on passengers if entity @s[tag=mobs.is_face] if data entity @s data.prey run data modify entity @s data.look set from entity @s data.prey

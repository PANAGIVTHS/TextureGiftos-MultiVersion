# Only its face and its hand can be seen
execute if score @s mobs.facing matches 0 rotated 0 0 run function mobs:hollow/corner/eyes_at
execute if score @s mobs.facing matches 90 rotated 90 0 run function mobs:hollow/corner/eyes_at
execute if score @s mobs.facing matches 180 rotated 180 0 run function mobs:hollow/corner/eyes_at
execute if score @s mobs.facing matches 270 rotated 270 0 run function mobs:hollow/corner/eyes_at

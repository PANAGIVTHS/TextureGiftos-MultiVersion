# At a wall: along it, to one side, and then to the other
execute store result score #side mobs.x run random value 0..1
execute if score #side mobs.x matches 0 if function mobs:hollow/corner/along_left run return 1
execute if function mobs:hollow/corner/along_right run return 1
execute if score #side mobs.x matches 1 run function mobs:hollow/corner/along_left

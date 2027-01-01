execute store result score #way mobs.x run random value 1..3
execute if score #way mobs.x matches 1 run return run function mobs:wild/behind
function mobs:more/hop_away {far:8}

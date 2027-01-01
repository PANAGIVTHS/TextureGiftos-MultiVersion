execute store result score #way mobs.x run random value 1..3
execute if score #way mobs.x matches 1..2 run function mobs:wild/behind
execute if score #way mobs.x matches 3 run function mobs:more/hop_away {far:14}

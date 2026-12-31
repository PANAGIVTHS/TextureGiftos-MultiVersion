# From `runes: base` and the runes in `runes: sword` to the real stats. Damage and crit damage are
# times 100, chances are out of 1000.
$BASE_STATS
# Crit chance added while falling: the same for all weapons, unless this one has its own
execute store result score #jump_chance runes run data get storage runes: jump_crit_chance
execute if data storage runes: base.jump_crit_chance store result score #jump_chance runes run data get storage runes: base.jump_crit_chance
# More reach in blocks, times 100
execute store result score #reach runes run data get storage runes: base.reach
execute store result storage runes: show.reach double 0.01 run scoreboard players get #reach runes
$SUMS
$APPLY
# What the tooltip shows
scoreboard players operation #whole runes = #damage runes
scoreboard players operation #whole runes /= #100 runes
execute store result storage runes: show.whole int 1 run scoreboard players get #whole runes
scoreboard players operation #part runes = #damage runes
scoreboard players operation #part runes %= #100 runes
scoreboard players operation #part runes /= #10 runes
execute store result storage runes: show.tenth int 1 run scoreboard players get #part runes
scoreboard players operation #rate runes = #speed runes
scoreboard players operation #rate runes *= #rate_base runes
scoreboard players operation #rate runes /= #100 runes
execute store result storage runes: show.speed double 0.01 run scoreboard players get #rate runes
scoreboard players operation #part runes = #rate runes
scoreboard players remove #part runes 400
execute store result storage runes: show.speed_bonus double 0.01 run scoreboard players get #part runes
scoreboard players operation #part runes = #damage runes
scoreboard players remove #part runes 100
execute store result storage runes: show.damage_bonus double 0.01 run scoreboard players get #part runes
data modify storage runes: show.state set value "none"
data modify storage runes: show.state set from storage runes: sword.tenryu
execute store result storage runes: show.rev int 1 run scoreboard players get #rev runes
execute if score #whole runes matches ..9 run data modify storage runes: show.space set value "$SPACE_ONE"
execute if score #whole runes matches 10.. run data modify storage runes: show.space set value "$SPACE_TWO"
$TEXTS

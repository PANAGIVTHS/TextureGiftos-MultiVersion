# Every hit gives two advancements, in any order: one knows how far, the other how hard. Go on when
# both are here. What is left from an earlier tick does not count.
execute store result score #now runes run time query gametime
execute unless score #half_at runes = #now runes run scoreboard players set #half runes 0
scoreboard players operation #half_at runes = #now runes
$execute unless score #half runes matches $(other) run return run scoreboard players set #half runes $(this)
scoreboard players set #half runes 0
function runes:hit/swing

# Names and colors of the two crit levels a weapon can have
$data modify storage runes: show.low set from storage runes: tiers[$(low)]
$data modify storage runes: show.high set from storage runes: tiers[$(high)]
data modify storage runes: show.low_name set from storage runes: show.low.name
data modify storage runes: show.low_color set from storage runes: show.low.color
data modify storage runes: show.high_name set from storage runes: show.high.name
data modify storage runes: show.high_color set from storage runes: show.high.color

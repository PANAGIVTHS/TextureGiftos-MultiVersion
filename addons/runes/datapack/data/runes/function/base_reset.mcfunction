# Back to the normal base stats, for example: /function runes:base_reset {weapon:"tenryu_drawn"}
$data remove storage runes: changed."$(weapon)"
function runes:admin/apply
$tellraw @s "$(weapon) has its normal base stats again."

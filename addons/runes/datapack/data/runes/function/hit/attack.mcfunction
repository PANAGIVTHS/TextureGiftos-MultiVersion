# How far away the mob is, times 100. The advancement knows it even if this hit killed the mob.
$ATTACK_AWAY
advancement revoke @s only runes:attack
function runes:hit/half {this:1,other:2}

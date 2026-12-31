# How hard Minecraft hit the mob, before its armor, times 100
$ATTACK_DEALT
advancement revoke @s only runes:dealt
function runes:hit/half {this:2,other:1}

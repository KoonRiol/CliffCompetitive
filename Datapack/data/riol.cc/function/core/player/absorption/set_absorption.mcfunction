#> riol.cc:core/player/absorption/heal/set_absorption
#
#
#
# @within function riol.cc:core/player/absorption/_

attribute @s max_absorption modifier remove riol_api:set_absorption
effect clear @s minecraft:absorption
effect give @s minecraft:absorption infinite 255 true
$attribute @s max_absorption modifier add riol_api:set_absorption $(Absorption) add_value
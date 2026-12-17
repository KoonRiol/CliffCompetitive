#> riol.assets:core/weapon/001.bow/ultimate/spyglass/_
#
#   望遠鏡モードとの切り替えをします。
#
# @within riol.assets:trigger/offhand/_

execute if items entity @s weapon.offhand emerald run return run item modify entity @s weapon.offhand riol.assets:001.bow/to_spyglass
execute if items entity @s weapon.offhand spyglass run item modify entity @s weapon.offhand riol.assets:001.bow/return/_
execute if items entity @s weapon.offhand spyglass run return run item modify entity @s weapon.offhand riol.assets:001.bow/to_emerald
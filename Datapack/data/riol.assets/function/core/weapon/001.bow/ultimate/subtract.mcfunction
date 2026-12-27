#> riol.assets:core/weapon/001.bow/ultimate/subtract
#
#   必殺技カウントを減算します。
#
# @within riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/shoot

    scoreboard players add @s UltimateDuration 1
    execute if score @s UltimateDuration >= $WindBow.ultimate.ammo _Database run function riol.assets:core/weapon/001.bow/ultimate/remove
scoreboard players operation $Tmp Temporary = @s SkillTick
scoreboard players remove $Tmp Temporary 10
scoreboard players operation $Tmp Temporary /= $10 Temporary
tag @s add riol.cc.sound
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 1 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/1
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 1 at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/1
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 2 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/2
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 2 at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/2
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 3 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/2
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 3 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/3
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 3 at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/3
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 4 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/3
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 4 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/4
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 4 at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/4
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 5 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/3
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 5 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/4
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 5 anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/5
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 5 anchored eyes at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/5
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 6.. anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/3
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 6.. anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/4
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 6.. anchored eyes positioned ^ ^ ^1 run function riol.assets:core/visual/view/bow/weapon_skill/sphere/5
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database if score $Tmp Temporary matches 6.. anchored eyes at @s run function riol.assets:core/visual/sound/bow/weapon_skill/charge/5
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration set value 10
execute if score $Tmp Temporary <= $WindBow.exchargeLimit _Database run scoreboard players set @s WeaponSkillDuration 0
tag @s remove riol.cc.sound
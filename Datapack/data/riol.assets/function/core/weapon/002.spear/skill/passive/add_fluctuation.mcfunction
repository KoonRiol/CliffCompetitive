#> riol.assets:core/weapon/002.spear/skill/passive/add_fluctuation
#
#   パッシブスキル(スキルヒット時)
#
#

function #oh_my_dat:please
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run return run function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/update
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run return run function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/add
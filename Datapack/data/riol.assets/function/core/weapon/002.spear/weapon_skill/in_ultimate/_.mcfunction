#> riol.assets:core/weapon/002.spear/weapon_skill/in_ultimate/_
#
# 必殺中武器スキル
#
# @within function riol.assets:core/weapon/002.spear/weapon_skill/_

### 実行

    # 発動までの時間を設定。
    tag @s add inSkill.weapon_skill
    scoreboard players set @s WeaponSkillDuration 10
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration set value 10i
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation set value 1i

    # 音を鳴らす
    function riol.assets:core/visual/sound/spear/weapon_skill/_

    # 見た目
    function riol.assets:core/visual/view/spear/weapon_skill/_
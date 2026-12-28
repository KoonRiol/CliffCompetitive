#> riol.cc:core/load/once/_
#
#
#
# @within riol.cc:core/load/_

### 初期起動の処理。

# バージョンを記録
data merge storage riol_api: {version:"v2.0.0 Release"}

# デバッグ用設定を記録
data modify storage riol_api: _Debug.Tick set value 1b

# ゲームルール設定
gamerule natural_health_regeneration true
gamerule fall_damage false

# スコアボードを作成
scoreboard objectives add Temporary dummy "一時スコア"
scoreboard objectives add _Database dummy "データベースに使われる"
scoreboard objectives add SkillTick dummy "スキルなどに使用する汎用Tick(召喚物の経過Tickや発射物のTickにも使用される)"
scoreboard objectives add SkillTick2 dummy "スキルなどに使用する汎用Tick2(2つ目が必要なスキル用)"
scoreboard objectives add AttackSpeed dummy "スキルなどに使用する汎用攻撃速度(召喚物の攻撃速度に使用される)"

scoreboard objectives add NormalAttackCD dummy "通常攻撃のクールタイム"
scoreboard objectives add WeaponSkillCD dummy "武器スキルのクールタイム"
scoreboard objectives add Skill1CD dummy "スキル1のクールタイム"
scoreboard objectives add Skill2CD dummy "スキル2のクールタイム"
scoreboard objectives add UltimateCD dummy "必殺技のクールタイム"

scoreboard objectives add NormalAttackDuration dummy "通常攻撃の継続時間表示用"
scoreboard objectives add WeaponSkillDuration dummy "武器スキルの継続時間表示用"
scoreboard objectives add Skill1Duration dummy "スキル1の継続時間表示用"
scoreboard objectives add Skill2Duration dummy "スキル2の継続時間表示用"
scoreboard objectives add UltimateDuration dummy "必殺技の継続時間表示用"

scoreboard objectives add NormalAttack_display dummy "通常攻撃が溜まっているときの表示用"
scoreboard objectives add WeaponSkill_display dummy "武器スキルが溜まっているときの表示用"
scoreboard objectives add Skill1_display dummy "スキル1が溜まっているときの表示用"
scoreboard objectives add Skill2_display dummy "スキル2が溜まっているときの表示用"
scoreboard objectives add Ultimate_display dummy "必殺技が溜まっているときの表示用"

# ミリティック,初期速度100で100に達すると1tickとして記録される
scoreboard objectives add NormalAttackCD_mtick dummy "通常攻撃のクールタイムミリティック"
scoreboard objectives add WeaponSkillCD_mtick dummy "武器スキルのクールタイムミリティック"
scoreboard objectives add Skill1CD_mtick dummy "スキル1のクールタイムミリティック"
scoreboard objectives add Skill2CD_mtick dummy "スキル2のクールタイムミリティック"
scoreboard objectives add UltimateCD_mtick dummy "必殺技のクールタイムミリティック"

scoreboard objectives add NormalAttackDuration_mtick dummy "通常攻撃の継続時間ミリティック"
scoreboard objectives add WeaponSkillDuration_mtick dummy "武器スキルの継続時間ミリティック"
scoreboard objectives add Skill1Duration_mtick dummy "スキル1の継続時間ミリティック"
scoreboard objectives add Skill2Duration_mtick dummy "スキル2の継続時間ミリティック"
scoreboard objectives add UltimateDuration_mtick dummy "必殺技の継続時間ミリティック"

scoreboard objectives add DisplayKill dummy "ディスプレイをキルするためのタイマー"
scoreboard objectives add DeathTrigger deathCount "ゲーム内ダメージ以外での死亡を検知するために使う"
scoreboard objectives add JumpTrigger minecraft.custom:minecraft.jump "ジャンプを検知するために使う"
scoreboard objectives add DamageTaken minecraft.custom:minecraft.damage_taken "vanillaダメージの検知"
scoreboard objectives add DamageAbsorbed minecraft.custom:minecraft.damage_absorbed "vanillaダメージの検知その2"
scoreboard objectives add KDScore dummy "スコア"
scoreboard players set $2 Temporary 2
scoreboard players set $3 Temporary 3
scoreboard players set $4 Temporary 4
scoreboard players set $5 Temporary 5
scoreboard players set $10 Temporary 10
scoreboard players set $20 Temporary 20
scoreboard players set $25 Temporary 25
scoreboard players set $100 Temporary 100
scoreboard players set $1000 Temporary 1000
scoreboard players set $2000 Temporary 2000
scoreboard players set $10000 Temporary 10000
scoreboard players set $20000 Temporary 20000
scoreboard players set $2^19 Temporary 524288

# データベースをリセット
data remove storage riol_api: _Database
scoreboard players reset * _Database
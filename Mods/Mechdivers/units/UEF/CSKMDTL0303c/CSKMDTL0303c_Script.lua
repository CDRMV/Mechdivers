#****************************************************************************
#**
#**  File     :  /units/UEL0303b/UEL0303b_script.lua
#**  Author(s):  CDRMV
#**
#**  Summary  :  UEF Patroit/Emancipator Mech Script
#**
#**  Copyright © 2025, Commander Survival Kit Project
#****************************************************************************

local TWalkingLandUnit = import('/lua/defaultunits.lua').WalkingLandUnit
local DummyTurretWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').DummyTurretWeapon
local EffectUtils = import('/lua/effectutilities.lua')
local Effects = import('/lua/effecttemplates.lua')
local explosion = import('/lua/defaultexplosions.lua')
local CreateDeathExplosion = explosion.CreateDefaultHitExplosionAtBone
local RAMPEN = { { 'Door2', -107 } }          -- eine Heckrampe; Winkel passt zum Modell
local FUSS = -1.30      -- Fuss der offenen Rampe (nach hinten ist negativ)
local OBEN = -0.80      -- Oberkante der Rampe = Heckoeffnung
local REICHWEITE = 9
-- Stellplaetze in Spielkoordinaten (x quer, z nach vorn); Schieber fahren den Platz-Knochen die Rampe entlang
local PLATZ = { { 0, 0 }, }
local PLAETZE = table.getn(PLATZ)
local FRACHT_ID = 'uel0106'       -- nur Mech Marines
local DECK = 0.145
local FAHRT = 1.5

CSKMDTL0303c = Class(TWalkingLandUnit) {

    Weapons = {
		Dummy = Class(DummyTurretWeapon) {
		IdleState = State (DummyTurretWeapon.IdleState) {
        Main = function(self)
                    DummyTurretWeapon.IdleState.Main(self)
                end,
                
        OnGotTarget = function(self)
			if self.unit:GetFireState() == 2 then
			local target = self:GetCurrentTarget()
			if target then
			
			else
			
			local targetposition = self:GetCurrentTargetPos()
			if targetposition then
			if self.unit.LArm and not self.unit.LArm.Dead and self.unit.LBalisticShield == false then
			IssueClearCommands({self.unit.LArm})
			self.unit.LArm:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.LArm}, targetposition)
			end
			if self.unit.RArm and not self.unit.RArm.Dead and self.unit.RBalisticShield == false then
			IssueClearCommands({self.unit.RArm})
			self.unit.RArm:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.RArm}, targetposition)
			end
			if self.unit.Turret and not self.unit.Turret.Dead and self.unit.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret})
			self.unit.Turret:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.Turret}, targetposition)
			end
			if self.unit.Turret2 and not self.unit.Turret2.Dead and self.unit.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret2})
			self.unit.Turret2:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.Turret2}, targetposition)
			end
			end
			end
			elseif self.unit:GetFireState() == 0 then
			if self.unit.LArm and not self.unit.LArm.Dead and self.unit.LBalisticShield == false then
			IssueClearCommands({self.unit.LArm})
			end
			if self.unit.RArm and not self.unit.RArm.Dead and self.unit.RBalisticShield == false then
			IssueClearCommands({self.unit.RArm})
			end
			if self.unit.Turret and not self.unit.Turret.Dead and self.unit.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret})
			end
			if self.unit.Turret2 and not self.unit.Turret2.Dead and self.unit.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret2})
			end
			end
               DummyTurretWeapon.OnGotTarget(self)
        end,                
            },
        
        OnGotTarget = function(self)
			if self.unit:GetFireState() == 2 then
			local target = self:GetCurrentTarget()
			if target then
			
			else
			local targetposition = self:GetCurrentTargetPos()
			if targetposition then
			if self.unit.LArm and not self.unit.LArm.Dead and self.unit.LBalisticShield == false then
			IssueClearCommands({self.unit.LArm})
			self.unit.LArm:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.LArm}, targetposition)
			end
			if self.unit.RArm and not self.unit.RArm.Dead and self.unit.RBalisticShield == false then
			IssueClearCommands({self.unit.RArm})
			self.unit.RArm:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.RArm}, targetposition)
			end
			if self.unit.Turret and not self.unit.Turret.Dead and self.unit.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret})
			self.unit.Turret:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.Turret}, targetposition)
			end
			if self.unit.Turret2 and not self.unit.Turret2.Dead and self.unit.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret2})
			self.unit.Turret2:GetWeapon(1):SetTargetGround(targetposition)
			IssueAttack({self.unit.Turret2}, targetposition)
			end
			end
			end
			elseif self.unit:GetFireState() == 0 then
			if self.unit.LArm and not self.unit.LArm.Dead and self.unit.LBalisticShield == false then
			IssueClearCommands({self.unit.LArm})
			end
			if self.unit.RArm and not self.unit.RArm.Dead and self.unit.RBalisticShield == false then
			IssueClearCommands({self.unit.RArm})
			end
			if self.unit.Turret and not self.unit.Turret.Dead and self.unit.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret})
			end
			if self.unit.Turret2 and not self.unit.Turret2.Dead and self.unit.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret2})
			end
			end
               DummyTurretWeapon.OnGotTarget(self)
        end,
        
        OnLostTarget = function(self)
			if self.unit.LArm and not self.unit.LArm.Dead and self.unit.LBalisticShield == false then
			IssueClearCommands({self.unit.LArm})
			end
			if self.unit.RArm and not self.unit.RArm.Dead and self.unit.RBalisticShield == false then
			IssueClearCommands({self.unit.RArm})
			end
			if self.unit.Turret and not self.unit.Turret.Dead and self.unit.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret})
			end
			if self.unit.Turret2 and not self.unit.Turret2.Dead and self.unit.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
			IssueClearCommands({self.unit.Turret2})
			end
            DummyTurretWeapon.OnLostTarget(self)
        end,  	
		
		},	
    },  
	
	OnStopBeingBuilt = function(self,builder,layer)
        TWalkingLandUnit.OnStopBeingBuilt(self,builder,layer)
					self:HideBone('L_B02', true)
		self:HideBone('R_B01', true)
		self.build = true
		        self.HasLeftPod = false
        self.HasRightPod = false
		self.HasCenterPod = false
		self.Fracht = {}
        self.Rampen = {}
        self.Schieber = {}
        self.Dreher = {}
        self.Kommen = {}
        self.Reihe = {}
		
		ForkThread(function()
		while self and not self.Dead do
		if self:GetFireState() == 0 then
		if self.LArm and not self.LArm.Dead then
		self.LArm:SetFireState(0)
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:SetFireState(0)
		end
		if self.Turret and not self.Turret.Dead and self.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
		self.Turret:SetFireState(0)
		end
		if self.Turret2 and not self.Turret2.Dead and self.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
		self.Turret2:SetFireState(0)
		end
		elseif self:GetFireState() == 1 then
		if self.LArm and not self.LArm.Dead then
		self.LArm:SetFireState(1)
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:SetFireState(1)
		end
		if self.Turret and not self.Turret.Dead and self.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false  then
		self.Turret:SetFireState(1)
		end
		if self.Turret2 and not self.Turret2.Dead and self.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false  then
		self.Turret2:SetFireState(1)
		end
		elseif self:GetFireState() == 2 then
		if self.LArm and not self.LArm.Dead then
		self.LArm:SetFireState(2)
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:SetFireState(2)
		end
		if self.Turret and not self.Turret.Dead and self.Turret:GetScriptBit('RULEUTC_WeaponToggle') == false then
		self.Turret:SetFireState(2)
		end
		if self.Turret2 and not self.Turret2.Dead and self.Turret2:GetScriptBit('RULEUTC_WeaponToggle') == false then
		self.Turret2:SetFireState(2)
		end
		end
		WaitSeconds(1)
		end
		end)
		
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		self.unit = CreateUnitHPR('UEL0106', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.unit:HideBone(0, true)
		--self.unit:HideRifle()
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:RemoveCommandCap('RULEUCC_Transport')
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		self.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0303/CSKMDTL0303_Afold01.sca', false):SetRate(0)
		self.load = true
		self.fold = false
		self.LArm = nil
		self.RArm = nil
		self.LBalisticShield = false
		self.RBalisticShield = false
		self.Turret = nil
		self.Turret2 = nil
		self.Trash:Add(ForkThread(self.Wachen, self))
        self.Schieber[1] = CreateSlider(self, 'Bot', 0, 0, 0, FAHRT)
        self.Trash:Add(self.Schieber[1])
        self.Dreher[1] = CreateRotator(self, 'Bot', 'y', 0, 300)
        self.Trash:Add(self.Dreher[1])
		self.Rampen[1] = CreateRotator(self, 'Rampe', 'x', 0, -110)
        self.Trash:Add(self.Rampen[1])
		local platz = self:PlatzFuer()
		self:Aufnehmen(self.unit, platz)
		--[[
		self.LArm = CreateUnitHPR('L_Shotgun', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftScatterGun')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('Launcher_Attach', self, 'AttachSpecial02')

		self.RArm = CreateUnitHPR('R_Shotgun', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightScatterGun')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('Launcher_Attach', self, 'AttachSpecial03')


		local RandomNumber = math.random(1,4)
		
		if RandomNumber == 1 then

		self:CreateEnhancement('RightAutoCannon')
		self:CreateEnhancement('LeftAutoCannon')
		self:CreateEnhancement('Empty')
		elseif RandomNumber == 2 then

		self:CreateEnhancement('RightGatling')
		self:CreateEnhancement('LeftMissileLauncher')
		self:CreateEnhancement('Empty')
		elseif RandomNumber == 3 then

		self:CreateEnhancement('RightAntiTankCannon')
		self:CreateEnhancement('LeftFlameThrower')
		self:CreateEnhancement('Empty')
		
		elseif RandomNumber == 4 then

		self:CreateEnhancement('RightScatterGun')
		self:CreateEnhancement('LeftBalisticShield')
		self:CreateEnhancement('Empty')
		end
				]]--
		
		self:RemoveCommandCap('RULEUCC_Transport')
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		self.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0303/CSKMDTL0303_Afold01.sca', false):SetRate(0)
		self.load = true
		self.fold = false
		self.LArm = nil
		self.RArm = nil
		self.Turret = nil
		self.Turret2 = nil
		--[[
		
		local RandomNumber = math.random(1,4)
		
		if RandomNumber == 1 then

		self:CreateEnhancement('RightAutoCannon')
		self:CreateEnhancement('LeftAutoCannon')
		self:CreateEnhancement('Empty')
		elseif RandomNumber == 2 then

		self:CreateEnhancement('RightGatling')
		self:CreateEnhancement('LeftMissileLauncher')
		self:CreateEnhancement('Empty')
		elseif RandomNumber == 3 then

		self:CreateEnhancement('RightAntiTankCannon')
		self:CreateEnhancement('LeftFlameThrower')
		self:CreateEnhancement('Empty')
		
		elseif RandomNumber == 4 then

		self:CreateEnhancement('RightScatterGun')
		self:CreateEnhancement('LeftBalisticShield')
		self:CreateEnhancement('Empty')
		end
		]]--
	
    end,
	
	NotifyOfPodDeath = function(self, pod)
        if pod == 'LeftGatling' then
            self:CreateEnhancement('ModularLeftGatlingRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
        elseif pod == 'RightGatling' then
            self:CreateEnhancement('ModularRightGatlingRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
        elseif pod == 'RightAutoCannon' then
            self:CreateEnhancement('ModularRightAutoCannonRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftAutoCannon' then
            self:CreateEnhancement('ModularLeftAutoCannonRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftMissileLauncher' then
            self:CreateEnhancement('ModularLeftMissileLauncherRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'RightMissileLauncher' then
            self:CreateEnhancement('ModularRightMissileLauncherRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'RightAntiTankCannon' then
            self:CreateEnhancement('ModularRightAntiTankCannonRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'RightFlameThrower' then
            self:CreateEnhancement('ModularRightFlameThrowerRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'RightBalisticShield' then
            self:CreateEnhancement('ModularRightBalisticShieldRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'RightScatterGun' then
            self:CreateEnhancement('ModularRightScatterGunRemove')
            self:CreateEnhancement('ModularRightEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftAntiTankCannon' then
            self:CreateEnhancement('ModularLeftAntiTankCannonRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftFlameThrower' then
            self:CreateEnhancement('ModularLeftFlameThrowerRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftBalisticShield' then
            self:CreateEnhancement('ModularLeftBalisticShieldRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'LeftScatterGun' then
            self:CreateEnhancement('ModularLeftScatterGunRemove')
            self:CreateEnhancement('ModularLeftEmpty')
            self:RequestRefreshUI()
		elseif pod == 'AutocannonTurret' then
            self:CreateEnhancement('ModularAutocannonTurretRemove')
            self:CreateEnhancement('ModularRTurretEmpty')
            self:RequestRefreshUI()	
		elseif pod == 'GatlingTurret' then
            self:CreateEnhancement('ModularGatlingTurretRemove')
            self:CreateEnhancement('ModularRTurretEmpty')
            self:RequestRefreshUI()	
		elseif pod == 'AutocannonTurret2' then
            self:CreateEnhancement('ModularAutocannonTurret2Remove')
            self:CreateEnhancement('ModularLTurretEmpty')
            self:RequestRefreshUI()	
		elseif pod == 'GatlingTurret2' then
            self:CreateEnhancement('ModularGatlingTurret2Remove')
            self:CreateEnhancement('ModularLTurretEmpty')
            self:RequestRefreshUI()	
        end
    end,
	
	CreateEnhancement = function(self, enh)
        TWalkingLandUnit.CreateEnhancement(self, enh)
        local bp = self:GetBlueprint().Enhancements[enh]
        if not bp then return end
        if enh == 'ModularLeftGatling' then
		self.RBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_Gatling', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftGatling')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('Gatling_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
        elseif enh == 'ModularRightGatling' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_Gatling', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightGatling')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('Gatling_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightAutoCannon' then
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_Autocannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightAutoCannon')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('Cannon_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightAntiTankCannon' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_AntiTankCannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightAntiTankCannon')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('AntiTankCannon_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightFlameThrower' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_Flamethrower', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightFlameThrower')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('FlameThrower_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightScatterGun' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_Shotgun', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightScatterGun')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('Launcher_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightBalisticShield' then
		self.RBalisticShield = true
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_BalisticShield', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightBalisticShield')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('BalisticShield_Attach', self, 'AttachSpecial03')
		
		if self.LBalisticShield == true then
		self.LArm:RevertAnimation()
		else
		self.RArm:DoAnimation()
		end
		
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightBalisticShieldRemove' then
		self.RArm:Destroy()
		self.RBalisticShield = false
		if self.LArm and self.LBalisticShield == true then
		self.LArm:DoAnimation()
		end
		
		elseif enh == 'ModularLeftAntiTankCannon' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_AntiTankCannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftAntiTankCannon')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('AntiTankCannon_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularLeftFlameThrower' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_Flamethrower', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftFlameThrower')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('FlameThrower_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularLeftScatterGun' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_Shotgun', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftScatterGun')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('Launcher_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularLeftBalisticShield' then
		self.LBalisticShield = true
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_BalisticShield', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftBalisticShield')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('BalisticShield_Attach', self, 'AttachSpecial02')
		
		if self.RBalisticShield == true then
		self.RArm:RevertAnimation()
		else
		self.LArm:DoAnimation()
		end
		
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularLeftBalisticShieldRemove' then
		self.LBalisticShield = false
		self.LArm:Destroy()
		if self.RArm and self.RBalisticShield == true then
		self.RArm:DoAnimation()
		end
		
		elseif enh == 'ModularLeftAutoCannon' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_Autocannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftAutoCannon')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('Cannon_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularLeftMissileLauncher' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial02')
		self.LArm = CreateUnitHPR('L_MissileLauncher', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.LArm:SetParent(self, 'LeftMissileLauncher')
        self.LArm:SetCreator(self)
		self.LArm:AttachBoneTo('MissileLauncher_Attach', self, 'AttachSpecial02')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularRightMissileLauncher' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial03')
		self.RArm = CreateUnitHPR('R_MissileLauncher', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.RArm:SetParent(self, 'RightMissileLauncher')
        self.RArm:SetCreator(self)
		self.RArm:AttachBoneTo('MissileLauncher_Attach', self, 'AttachSpecial03')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularEmpty' then

		
		elseif enh == 'ModularRTurretEmpty' then
		if self.Turret then
		self.Turret:Destroy()
		end
		
		elseif enh == 'ModularLTurretEmpty' then
		if self.Turret2 then
		self.Turret2:Destroy()
		end
		
		elseif enh == 'ModularLeftEmpty' then
		self.LBalisticShield = false
		if self.LArm then
		self.LArm:Destroy()
		end
		
		elseif enh == 'ModularRightEmpty' then
		self.RBalisticShield = false
		if self.RArm then
		self.RArm:Destroy()
		end
		
		elseif enh == 'ModularAutocannonTurret' then
		if self.Turret then
		self.Turret:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial01')
		self.Turret = CreateUnitHPR('Autocannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.Turret:SetParent(self, 'AutocannonTurret')
        self.Turret:SetCreator(self)
		self.Turret:AttachBoneTo(0, self, 'AttachSpecial01')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularGatlingTurret' then
		if self.Turret then
		self.Turret:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial01')
		self.Turret = CreateUnitHPR('Gatling', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.Turret:SetParent(self, 'GatlingTurret')
        self.Turret:SetCreator(self)
		self.Turret:AttachBoneTo(0, self, 'AttachSpecial01')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularAutocannonTurret2' then
		if self.Turret then
		self.Turret:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial04')
		self.Turret2 = CreateUnitHPR('Autocannon', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.Turret2:SetParent(self, 'AutocannonTurret')
        self.Turret2:SetCreator(self)
		self.Turret2:AttachBoneTo(0, self, 'AttachSpecial04')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularGatlingTurret2' then
		if self.Turret then
		self.Turret:Destroy()
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachSpecial04')
		self.Turret2 = CreateUnitHPR('Gatling', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.Turret2:SetParent(self, 'GatlingTurret')
        self.Turret2:SetCreator(self)
		self.Turret2:AttachBoneTo(0, self, 'AttachSpecial04')
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		
		elseif enh == 'ModularDefaultSkin' then
			self:SetMesh(self:GetBlueprint().Display.MeshBlueprint, true)
		elseif enh == 'ModularSkin1' then
			self:SetMesh(self:GetBlueprint().Display.Skin1.Skin1Mesh, true)
		elseif enh == 'ModularDefaultChassis' then
			self:ShowBone('L_B01', true)
			self:ShowBone('R_B01', true)
			self:HideBone('L_B02', true)
			self:HideBone('R_B02', true)
		elseif enh == 'ModularLTurretChassis' then
			self:HideBone('L_B01', true)
			self:ShowBone('R_B01', true)
			self:ShowBone('L_B02', true)
			self:HideBone('R_B02', true)
		elseif enh == 'ModularRTurretChassis' then
			self:ShowBone('L_B01', true)
			self:HideBone('R_B01', true)
			self:HideBone('L_B02', true)
			self:ShowBone('R_B02', true)
		elseif enh == 'ModularBothTurretsChassis' then
			self:HideBone('L_B01', true)
			self:HideBone('R_B01', true)
			self:ShowBone('L_B02', true)
			self:ShowBone('R_B02', true)
        end
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
		if self.fold == true then
		
		elseif self.fold == false then
		if self.DeathAnimManip then
            WaitFor(self.DeathAnimManip)
        end
		end
		

        if self.DeathAnimManip then
            WaitFor(self.DeathAnimManip)
        end

    
        self:DestroyAllDamageEffects()
        self:CreateWreckage( overkillRatio )
		
		if self.PlayDestructionEffects then
            self:CreateDestructionEffects(overkillRatio)
        end

        if self.ShowUnitDestructionDebris and overkillRatio then
            self:CreateUnitDestructionDebris(true, true, overkillRatio > 2)
        end
		
        self:PlayUnitSound('Destroyed')
        self:Destroy()
    end,
	
	
OnScriptBitSet = function(self, bit)
        TWalkingLandUnit.OnScriptBitSet(self, bit)
		ForkThread(function()
		if bit == 1 then 
		self:Entladen()
		self.AnimationManipulator:SetRate(-1)
		WaitFor(self.AnimationManipulator)
		self:SetImmobile(false)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		if self.Turret and not self.Turret.Dead then
		self.Turret:SetFireState(0)
		self.Turret:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:SetFireState(0)
		self.Turret2:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:AddCommandCap('RULEUCC_Attack')
		self.LArm:AddCommandCap('RULEUCC_Stop')
		self.LArm:SetFireState(0)
		self.LArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:AddCommandCap('RULEUCC_Attack')
		self.RArm:AddCommandCap('RULEUCC_Stop')
		self.RArm:SetFireState(0)
		self.RArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		self.fold = false
		elseif bit == 7 then
		self:Entladen()
		self.AnimationManipulator:SetRate(-1)
		WaitFor(self.AnimationManipulator)
		self:SetImmobile(false)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		if self.Turret and not self.Turret.Dead then
		self.Turret:SetFireState(0)
		self.Turret:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:SetFireState(0)
		self.Turret2:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:AddCommandCap('RULEUCC_Attack')
		self.LArm:AddCommandCap('RULEUCC_Stop')
		self.LArm:SetFireState(0)
		self.LArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:AddCommandCap('RULEUCC_Attack')
		self.RArm:AddCommandCap('RULEUCC_Stop')
		self.RArm:SetFireState(0)
		self.RArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		self.fold = false
        end	
		end)
    end,

    OnScriptBitClear = function(self, bit)
        TWalkingLandUnit.OnScriptBitClear(self, bit)
		ForkThread(function()
		if bit == 1 then 
		self:Entladen()
		self.AnimationManipulator:SetRate(-1)
		WaitFor(self.AnimationManipulator)
		self:SetImmobile(false)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		if self.Turret and not self.Turret.Dead then
		self.Turret:SetFireState(0)
		self.Turret:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:SetFireState(0)
		self.Turret2:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:AddCommandCap('RULEUCC_Attack')
		self.LArm:AddCommandCap('RULEUCC_Stop')
		self.LArm:SetFireState(0)
		self.LArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:AddCommandCap('RULEUCC_Attack')
		self.RArm:AddCommandCap('RULEUCC_Stop')
		self.RArm:SetFireState(0)
		self.RArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		self.fold = false
		elseif bit == 7 then
		self:Entladen()
		self.AnimationManipulator:SetRate(-1)
		WaitFor(self.AnimationManipulator)
		self:SetImmobile(false)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		if self.Turret and not self.Turret.Dead then
		self.Turret:SetFireState(0)
		self.Turret:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:SetFireState(0)
		self.Turret2:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:AddCommandCap('RULEUCC_Attack')
		self.LArm:AddCommandCap('RULEUCC_Stop')
		self.LArm:SetFireState(0)
		self.LArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:AddCommandCap('RULEUCC_Attack')
		self.RArm:AddCommandCap('RULEUCC_Stop')
		self.RArm:SetFireState(0)
		self.RArm:AddCommandCap('RULEUCC_RetaliateToggle')
		end
		self.fold = false
		end
		end)
    end,
	
    Rampe = function(self, unten)
        for i, r in RAMPEN do
            self.Rampen[i]:SetGoal(unten and r[2] or 0)
        end
    end,

    -- Einladen: Fahrzeug auswaehlen und den Transporter anklicken (Befehl "Bewachen"). Knopf: ausladen.
    Entladen = function(self)
        if self.Entlaedt then return end
        self.Entlaedt = true
        self.Kommen = {}
        self.Reihe = {}
        self.Trash:Add(ForkThread(self.Ausladen, self))
    end,

    -- ohne Basisfunktion: die wuerde beim Marine die Transport-Faltanimation abspielen
    OnTransportDetach = function(self, attachBone, unit)
        self:MarkWeaponsOnTransport(unit, false)
    end,

    Passt = function(self, v)
        if v == self or v:IsDead() or v.AufDeck or v:GetArmy() ~= self:GetArmy() then return false end
        if v:GetFractionComplete() < 1 or v:IsUnitState('Attached') then return false end
        return string.lower(v:GetUnitId()) == FRACHT_ID
    end,

    -- Platz-Knochen nach (x, hoehe, z) im Fahrzeug schieben und warten
    Schiebe = function(self, i, x, y, z, tempo)
        local s = self.Schieber[i]
        s:SetSpeed(tempo or FAHRT)
        s:SetGoal(x - PLATZ[i][1], y - DECK, z - PLATZ[i][2])
        WaitFor(s)
    end,

    Freier = function(self)
        for i = 1, PLAETZE do
            local v = self.Fracht[i]
            if not v or v:IsDead() then return i end
        end
        return nil
    end,

    -- freier Platz, der vorderste zuerst (laeuft durch niemanden durch)
    PlatzFuer = function(self)
        for i = 1, PLAETZE do                       -- vorderste Plaetze zuerst
            local v = self.Fracht[i]
            if not v or v:IsDead() then return i end
        end
        return nil
    end,

    -- k-ter Wartepunkt: hintereinander von der Rampe weg
    Wartepunkt = function(self, k)
        local r = self:GetPosition('Hinten')
        local m = self:GetPosition()
        local dx, dz = r[1] - m[1], r[3] - m[3]
        local lang = math.sqrt(dx * dx + dz * dz)
        local ab = (k - 1) * 1.1
        return { r[1] + dx / lang * ab, r[2], r[3] + dz / lang * ab }
    end,

    -- nimmt an Bord, wer den Befehl auf den Transporter bekommen hat: Platz fuer Platz der Reihe nach
    Wachen = function(self)
        local ruhe = 0
        while not self:IsDead() do
            if not self.Entlaedt then
                local belegt = 0
                for i = 1, PLAETZE do
                    local f = self.Fracht[i]
                    if f and not f:IsDead() then belegt = belegt + 1 end
                end
                -- neue Anwaerter, die naechsten zuerst
                local neue = {}
                for k, v in self:GetGuards() do
                    if self:Passt(v) and not self.Kommen[v:GetEntityId()]
                        and VDist3(v:GetPosition(), self:GetPosition()) < REICHWEITE then
                        table.insert(neue, { v = v, weit = VDist3(v:GetPosition(), self:GetPosition()), zeit = 0 })
                    end
                end
                table.sort(neue, function(x, y) return x.weit < y.weit end)
                for k, e in neue do
                    if belegt + table.getn(self.Reihe) < PLAETZE then
                        self.Kommen[e.v:GetEntityId()] = true
                        table.insert(self.Reihe, e)
                        IssueClearCommands({ e.v })
                        IssueMove({ e.v }, self:Wartepunkt(table.getn(self.Reihe)))
                    end
                end
                -- Ungueltige aus der Reihe nehmen, dann aufruecken lassen
                for k = table.getn(self.Reihe), 1, -1 do
                    local e = self.Reihe[k]
                    if not self:Passt(e.v) or e.zeit > 80 then
                        self.Kommen[e.v:GetEntityId()] = nil
                        table.remove(self.Reihe, k)
                    end
                end
                if table.getn(self.Reihe) > 0 then
                    ruhe = 0
                    local erster = self.Reihe[1]
                    erster.zeit = erster.zeit + 1
                    for k, e in self.Reihe do
                        if e.v:IsIdleState() and VDist3(e.v:GetPosition(), self:Wartepunkt(k)) > 0.6 then
                            IssueMove({ e.v }, self:Wartepunkt(k))
                        end
                    end
                    local platz = self:PlatzFuer()
                    if platz and VDist3(erster.v:GetPosition(), self:Wartepunkt(1)) < 1.3 then
                        table.remove(self.Reihe, 1)
                        self.Kommen[erster.v:GetEntityId()] = nil
                        self:Aufnehmen(erster.v, platz)
                        for k, e in self.Reihe do                   -- aufruecken
                            if not e.v:IsDead() then
                                IssueClearCommands({ e.v })
                                IssueMove({ e.v }, self:Wartepunkt(k))
                            end
                        end
                    end
                elseif ruhe < 8 then
                    ruhe = ruhe + 1
                    if ruhe == 8 then  end
                end
            end
            WaitTicks(5)
        end
    end,

    -- Laufanimation des Marines an/aus, Tempo passend zum Schieben
    Lauf = function(self, v, an)
        if v:IsDead() then return end
        if v.Lauf then
            v.Lauf:Destroy()
            v.Lauf = nil
        end
        if an then
            local bp = v:GetBlueprint()
            v.Lauf = CreateAnimator(v)
            v.Lauf:PlayAnim(bp.Display.AnimationWalk, true)
            v.Lauf:SetRate((bp.Display.AnimationWalkRate or 1) * FAHRT / bp.Physics.MaxSpeed)
            v.Trash:Add(v.Lauf)
        end
    end,

    Aufnehmen = function(self, v, platz)
	self.AnimationManipulator:SetRate(1)
        local x, z = PLATZ[platz][1], PLATZ[platz][2]
        --self:Schiebe(platz, x, 0.01, FUSS, 100)        -- Knochen an den Fuss der Rampe
        if self:Passt(v) and not self.Entlaedt then
            IssueClearCommands({ v })
            v.AufDeck = true
            v:AttachBoneTo(-2, self, 'Bot')
		v:SetDoNotTarget(true)
		v.CanTakeDamage = false
		v.CanBeKilled = false
		v:SetWeaponEnabledByLabel('ArmCannonTurret', false)
		v:RemoveCommandCap('RULEUCC_Attack')
		v:RemoveCommandCap('RULEUCC_RetaliateToggle')
		v:RemoveCommandCap('RULEUCC_Stop')
		v:SetCollisionShape('Box', 0, 0, 0, 0, 0 ,0)
		v:HideBone(0, true)
		v:SetUnSelectable(true)
            self.Fracht[platz] = v
            self:Lauf(v, true)
           -- self:Schiebe(platz, x, DECK, OBEN)         -- Rampe hoch
           -- self:Schiebe(platz, x, DECK, z)
            self:Lauf(v, false)
			self.AnimationManipulator:SetRate(-1)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:AddCommandCap('RULEUCC_Guard')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		self:SetImmobile(false)
        end
    end,

    Ausladen = function(self)
	self:RemoveCommandCap('RULEUCC_Move')
	self:RemoveCommandCap('RULEUCC_Attack')
	self:RemoveCommandCap('RULEUCC_Patrol')
	self:RemoveCommandCap('RULEUCC_Stop')
	self:SetFireState(1)
	self:RemoveCommandCap('RULEUCC_RetaliateToggle')
	self:RemoveCommandCap('RULEUCC_Guard')
	self:SetImmobile(true)
	self.AnimationManipulator:SetRate(1)
        IssueClearCommands({ self })
        WaitSeconds(1.5)                                  -- laufende Auffahrt zu Ende kommen lassen
        --self:Rampe(true)
        WaitSeconds(1)
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
                self:Lauf(v, true)
                self.Dreher[i]:SetSpeed(300)
                self.Dreher[i]:SetGoal(180)                           -- erst umdrehen
                WaitFor(self.Dreher[i])
                self:Schiebe(i, 0, DECK, OBEN)                        -- vorwaerts zur Rampe
                self:Schiebe(i, 0, 0.01, FUSS)                        -- Rampe runter
                self:Lauf(v, false)
                local blick = v:GetOrientation()  
				-- schaut nach hinten raus
                v:DetachFrom(true)
                v.AufDeck = nil
                local p, m = self:GetPosition('Hinten'), self:GetPosition()
                Warp(v, p, blick)
							v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:SetWeaponEnabledByLabel('ArmCannonTurret', true)
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
			v:ShowBone(0, true)
                IssueClearCommands({ v })
                IssueMove({ v }, { p[1] + (p[1] - m[1]) * (0.4 + (PLAETZE - i + 1) * 0.4), p[2], p[3] + (p[3] - m[3]) * (0.4 + (PLAETZE - i + 1) * 0.4) })
                WaitSeconds(0.6)
            end
            self:Schiebe(i, PLATZ[i][1], DECK, PLATZ[i][2], 100)
            self.Dreher[i]:SetSpeed(10000)
            self.Dreher[i]:SetGoal(0)
            self.Fracht[i] = nil
        end
        WaitSeconds(1)
        --self:Rampe(false)
        self.Entlaedt = nil
    end,
   OnKilled = function(self, instigator, type, overkillRatio)
	ForkThread(function()
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
                v:AttachBoneTo(-2, self, 'Bot')
            end
        end
				 self.Trash:Add(ForkThread(self.Ausladen, self))
			WaitSeconds(5)
			
		if self.Turret and not self.Turret.Dead then
		self.Turret:Destroy()
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:Destroy()
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:Destroy()
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:Destroy()
		end	
			
        self.Dead = true
    
        local bp = self:GetBlueprint()
        if self:GetCurrentLayer() == 'Water' and bp.Physics.MotionType == 'RULEUMT_Hover' then
            self:PlayUnitSound('HoverKilledOnWater')
        end
        
        if self:GetCurrentLayer() == 'Land' and bp.Physics.MotionType == 'RULEUMT_AmphibiousFloating' then
            --Handle ships that can walk on land...
            self:PlayUnitSound('AmphibiousFloatingKilledOnLand')
        else
            self:PlayUnitSound('Killed')
        end
        

        #If factory, destory what I'm building if I die
        if EntityCategoryContains(categories.FACTORY, self) then
            if self.UnitBeingBuilt and not self.UnitBeingBuilt:IsDead() and self.UnitBeingBuilt:GetFractionComplete() != 1 then
                self.UnitBeingBuilt:Kill()
            end
        end

        if self.PlayDeathAnimation and not self:IsBeingBuilt() then
            self:ForkThread(self.PlayAnimationThread, 'AnimationDeath')
            self:SetCollisionShape('None')
        end
        self:OnKilledVO()
        self:DoUnitCallbacks( 'OnKilled' )
        self:DestroyTopSpeedEffects()

        if self.UnitBeingTeleported and not self.UnitBeingTeleported:IsDead() then
            self.UnitBeingTeleported:Destroy()
            self.UnitBeingTeleported = nil
        end

        #Notify instigator that you killed me.
        if instigator and IsUnit(instigator) then
            instigator:OnKilledUnit(self)
        end
        if self.DeathWeaponEnabled != false then
            self:DoDeathWeapon()
        end
        self:DisableShield()
        self:DisableUnitIntel()
        self:ForkThread(self.DeathThread, overkillRatio , instigator)
		end)
    end,
	
			OnReclaimed = function(self, reclaimer)
		 for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
	v:DetachFrom(true)
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:ShowBone(0, true)
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
			
		if self.Turret and not self.Turret.Dead then
		self.Turret:Destroy()
		end
		if self.Turret2 and not self.Turret2.Dead then
		self.Turret2:Destroy()
		end
		if self.LArm and not self.LArm.Dead then
		self.LArm:Destroy()
		end
		if self.RArm and not self.RArm.Dead then
		self.RArm:Destroy()
		end
        end
		end
    end,
	  
}
TypeClass = CSKMDTL0303c
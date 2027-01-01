#****************************************************************************
#**
#**  File     :  /cdimage/units/UEB2101/UEB2101_script.lua
#**  Author(s):  John Comes, David Tomandl, Jessica St. Croix
#**
#**  Summary  :  Terran Light Gun Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local TStructureUnit = import('/lua/defaultunits.lua').MobileUnit
local TDFRiotWeapon = import('/lua/terranweapons.lua').TDFRiotWeapon
local TDFMachineGunWeapon = import('/lua/terranweapons.lua').TDFMachineGunWeapon
local TSAMLauncher = import('/lua/terranweapons.lua').TSAMLauncher
local TDFGaussCannonWeapon = import('/lua/terranweapons.lua').TDFGaussCannonWeapon
local EffectTemplate = import('/lua/EffectTemplates.lua')
local utilities = import('/lua/utilities.lua')
local Util = import('/lua/utilities.lua')
local RandomFloat = Util.GetRandomFloat
local EffectUtils = import('/lua/effectutilities.lua')
local Effects = import('/lua/effecttemplates.lua')
local explosion = import('/lua/defaultexplosions.lua')
local CreateDeathExplosion = explosion.CreateDefaultHitExplosionAtBone
local TIFHighBallisticMortarWeapon = import('/lua/terranweapons.lua').TIFHighBallisticMortarWeapon
local SCHUETZE_ID = 'uel0106'      -- Mech Marine
local REICHWEITE = 6               -- Marines mit Befehl auf den Turm, bis zu dieser Entfernung
local NAH = 2.5                    -- wartende Marines am Turm (Sammelpunkt) steigen von selbst ein
local HAENGT = 17                  -- Grad: so haengen die Rohre ohne Schuetzen
local FUSS = { 0, -0.345, -0.79 }  -- Fuss der Stufen, vom Sitz aus (quer, hoch, vor)

UEBMD0110 = Class(TStructureUnit) {
    Weapons = {
		MG = Class(TDFGaussCannonWeapon) {
		
		PlayFxRackSalvoReloadSequence = function(self)
		ForkThread( function()
		local OldFireState = self.unit:GetFireState()
		self.unit:SetFireState('HoldFire')
		local turretpitchmin, turretpitchmax = self:GetTurretPitchMinMax()
		self:SetTurretPitch(0,0)
		self.unit:HideBone('Shell01', true)
		self.unit:ShowBone('Shell02', true)
        local bp = self.Blueprint
			self.unit:ShowBone('Shell01', true)
            self.unit.Animator:PlayAnim('/Mods/Mechdivers/units/UEF/Structures/UEBMD0110/UEBMD0110_Reload.sca', false):SetRate(2)
			if self.unit.Animator == nil then

			else
			WaitFor(self.unit.Animator)
			end
			self.unit:HideBone('Shell01', true)
			self.unit:ShowBone('Shell02', true)
			self:SetTurretPitch(turretpitchmin, turretpitchmax)
			self.unit:SetFireState(OldFireState)
			end)
		end,
		
		
	--[[
		PlayFxMuzzleSequence = function(self, muzzle)
		TDFGaussCannonWeapon.PlayFxMuzzleSequence(self, muzzle)
		if muzzle == 'Turret_Muzzle01' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell01', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		if muzzle == 'R_Cannon_Muzzle02' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell02', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		end,
	]]--	
		},
		WallMG = Class(TDFGaussCannonWeapon) {
		
		PlayFxRackSalvoReloadSequence = function(self)
		ForkThread( function()
		local turretpitchmin, turretpitchmax = self:GetTurretPitchMinMax()
		self:SetTurretPitch(0,0)
		self.unit:HideBone('Shell01', true)
		self.unit:ShowBone('Shell02', true)
        local bp = self.Blueprint
			self.unit:ShowBone('Shell01', true)
            self.unit.Animator:PlayAnim('/Mods/Mechdivers/units/UEF/Structures/UEBMD0110/UEBMD0110_Reload.sca', false):SetRate(2)
			if self.unit.Animator == nil then

			else
			WaitFor(self.unit.Animator)
			end
			self.unit:HideBone('Shell01', true)
			self.unit:ShowBone('Shell02', true)
			self:SetTurretPitch(turretpitchmin, turretpitchmax)
			end)
		end,
		
		
	--[[
		PlayFxMuzzleSequence = function(self, muzzle)
		TDFGaussCannonWeapon.PlayFxMuzzleSequence(self, muzzle)
		if muzzle == 'Turret_Muzzle01' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell01', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		if muzzle == 'R_Cannon_Muzzle02' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell02', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		end,
	]]--	
		},
    },
	OnCreate = function(self)
		self:HideBone( 'Pod', true )
		self:HideBone( 'Wall01', true )
		self:ShowBone( 'CallBeacon', true )
		self:SetDoNotTarget(true)
		self:SetWeaponEnabledByLabel('WallMG', false)
		self:SetWeaponEnabledByLabel('MG', true)
		local animator = CreateAnimator(self)
        self.Animator = animator
        TStructureUnit.OnCreate(self)
    end,
	
	CreateEnhancement = function(self, enh)
        TStructureUnit.CreateEnhancement(self, enh)
        local bp = self:GetBlueprint().Enhancements[enh]
        if not bp then return end
        if enh == 'PODWall' then
		self:AddToggleCap('RULEUTC_WeaponToggle')
		self:AddToggleCap('RULEUTC_SpecialToggle')
		self:SetWeaponEnabledByLabel('WallMG', true)
		self:SetWeaponEnabledByLabel('MG', false)	
		self:SetMaxHealth(4000)
		self:SetHealth(self, 4000)
		self.WallUpgrade = true
        elseif enh == 'PODWallRemove' then
		self:RemoveToggleCap('RULEUTC_WeaponToggle')
		self:RemoveToggleCap('RULEUTC_SpecialToggle')
		self:SetWeaponEnabledByLabel('WallMG', false)
		self:SetWeaponEnabledByLabel('MG', true)
		self:SetMaxHealth(1000)
		self:SetHealth(self, 1000)
		self.WallUpgrade = false
		elseif enh == 'WallTurretArmor' then
		self:SetWeaponEnabledByLabel('WallMG', true)
		self:SetWeaponEnabledByLabel('MG', false)	
		self:SetMaxHealth(4500)
		self:SetHealth(self, 4500)
        elseif enh == 'WallTurretArmorRemove' then
		self:SetWeaponEnabledByLabel('WallMG', false)
		self:SetWeaponEnabledByLabel('MG', true)
		self:SetMaxHealth(1000)
		self:SetHealth(self, 1000)
		elseif enh == 'TurretArmor' then
		self:SetMaxHealth(1500)
		self:SetHealth(self, 1500)
        elseif enh == 'TurretArmorRemove' then
		self:SetMaxHealth(1000)
		self:SetHealth(self, 1000)
        end
    end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        TStructureUnit.OnStopBeingBuilt(self,builder,layer)
			ForkThread( function()
		self.ClapDummy = import('/lua/sim/Entity.lua').Entity()
		ClapDummy = '/mods/Mechdivers/projectiles/DropClap/DropClap_proj_mesh',
        self.ClapDummy:AttachBoneTo( -2, self, 'Main_Clap1' )
        self.ClapDummy:SetMesh(ClapDummy)
        self.ClapDummy:SetDrawScale(0.50)
        self.ClapDummy:SetVizToAllies('Intel')
        self.ClapDummy:SetVizToNeutrals('Intel')
        self.ClapDummy:SetVizToEnemies('Intel')
			self:RemoveCommandCap('RULEUCC_Transport')
			self.Rotate = CreateRotator(self, 'Wall01', 'y', nil, 0, 0, 0)
			self.RotateValue = 0
			self.TurretRotate = CreateRotator(self, 'Turret', 'y', nil, 0, 0, 0)
			self.TurretRotateValue = 0
		local army = self:GetArmy()
        local position = self:GetPosition()
		local orientation = RandomFloat(0,2*math.pi)
		self.Beam = AttachBeamEntityToEntity(self, 'CallBeacon_Muzzle', self, 'Pod', army, '/mods/Mechdivers/effects/emitters/beacon_beam_01_emit.bp' )
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		if not self.AnimationManipulator3 then
            self.AnimationManipulator3 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator3)
        end
        self.AnimationManipulator3:PlayAnim(self:GetBlueprint().Display.AnimationUnpack2, false):SetRate(0)	
        self.AnimationManipulator:PlayAnim(self:GetBlueprint().Display.AnimationArrival, false):SetRate(2)	
		self.ArmSlider1 = CreateSlider(self, 'Pod')
        self.Trash:Add(self.ArmSlider1)
		self.ArmSlider1:SetGoal(0, 1000, 0)
		self.ArmSlider1:SetSpeed(1000)
		self:HideBone( 'Pod', true )
        self:SetUnSelectable(true)	
		WaitSeconds(1)			
		self.ArmSlider1 = CreateSlider(self, 'Pod')
		self.Trash:Add(self.ArmSlider1)        
		self.ArmSlider1:SetGoal(0, -1000, 0)
		self.ArmSlider1:SetSpeed(100)
		self.Dummy = import('/lua/sim/Entity.lua').Entity()
		Dummy = '/mods/Mechdivers/projectiles/Asteroid/Mesh/Asteroid_mesh',
        self.Dummy:AttachBoneTo( -1, self, 'Effect' )
        self.Dummy:SetMesh(Dummy)
        self.Dummy:SetDrawScale(0.000)
        self.Dummy:SetVizToAllies('Intel')
        self.Dummy:SetVizToNeutrals('Intel')
        self.Dummy:SetVizToEnemies('Intel')
		self.ArrivalEffect1 = CreateAttachedEmitter(self.Dummy,0,self:GetArmy(), '/effects/emitters/nuke_munition_launch_trail_04_emit.bp'):ScaleEmitter(4):OffsetEmitter(0,-1,0)
		self.ArrivalEffect2 = CreateAttachedEmitter(self.Dummy,0,self:GetArmy(), '/effects/emitters/nuke_munition_launch_trail_06_emit.bp'):ScaleEmitter(4):OffsetEmitter(0,-1,0)
		self.ArrivalEffect3 = CreateAttachedEmitter(self.Dummy,0,self:GetArmy(), '/mods/Mechdivers/effects/emitters/fire_trail_08_emit.bp'):ScaleEmitter(4):OffsetEmitter(0,-1,0)
		self.ArrivalEffect4 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust01', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self.ArrivalEffect5 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust02', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self.ArrivalEffect6 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust03', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self.ArrivalEffect7 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust04', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self.ArrivalEffect8 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust05', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self.ArrivalEffect9 = CreateBeamEmitterOnEntity(self, 'Pod_Exhaust06', self:GetArmy(), '/effects/emitters/missile_exhaust_fire_beam_06_emit.bp')
		self:ShowBone( 0, true )
		self:HideBone( 'Turret_Armor', true )
		self:HideBone( 'Wall01', true )
		self:HideBone( 'Turret', true )
		WaitSeconds(10)
		CreateEmitterOnEntity(self,self:GetArmy(), '/effects/emitters/destruction_explosion_flash_04_emit.bp')
		CreateEmitterOnEntity(self,self:GetArmy(), '/effects/emitters/destruction_explosion_flash_05_emit.bp')
        DamageArea(self, position, 4, 10, 'Force', false, false)
        DamageArea(self, position, 4, 10, 'Fire', false, false)
        CreateDecal(position, orientation, 'Scorch_010_albedo', '', 'Albedo', 2, 2, 500, 600, army)
        CreateDecal(position, orientation, 'Crater05_normals', '', 'Normals', 2, 2, 500, 600, army)
        CreateDecal(position, orientation, 'Crater05_normals', '', 'Normals', 2, 2, 500, 600, army)
	    self.ArrivalEffect1:Destroy()
		self.ArrivalEffect2:Destroy()
		self.ArrivalEffect3:Destroy()
		self.ArrivalEffect4:Destroy()
		self.ArrivalEffect5:Destroy()
		self.ArrivalEffect6:Destroy()
		self.ArrivalEffect7:Destroy()
		self.ArrivalEffect8:Destroy()
		self.ArrivalEffect9:Destroy()
		self:HideBone( 'CallBeacon', true )
		self.Beam:Destroy()
		if not self.AnimationManipulator2 then
            self.AnimationManipulator2 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator2)
        end
        self.AnimationManipulator2:PlayAnim(self:GetBlueprint().Display.AnimationUnpack, false):SetRate(1)	
		self:SetUnSelectable(false)	
		self:SetDoNotTarget(false)
		self:ShowBone( 'Turret', true )
		self:HideBone( 'Turret_Armor', true )
		self:HideBone( 'Wall01', true )
		local x = math.random(-1, 1)
		local z = math.random(-1, 1)
		self.Clap = self:CreateProjectile('/Mods/Mechdivers/projectiles/DropClap/DropClap_proj.bp', 0, 0.5, 0, x, 7, z)
		self.ClapDummy:DetachFrom(true)
		self.ClapDummy:AttachBoneTo( -2, self.Clap, -2 )
		WaitFor(self.AnimationManipulator2)
		self.AnimationManipulator3:PlayAnim(self:GetBlueprint().Display.AnimationUnpack2, false):SetRate(2)	
		WaitFor(self.AnimationManipulator3)
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		self.load = false
		self.WallUpgrade = false
		self:AddToggleCap('RULEUTC_ProductionToggle')
		self:SetWeaponEnabledByLabel('WallMG', false)
		self:SetWeaponEnabledByLabel('MG', false)
		self.Kipp = CreateRotator(self, 'AttachPoint', 'x', HAENGT, 40)
        self.Sitz = CreateSlider(self, 'AttachPoint', 0, 0, 0, 1.2)
        self.Trash:Add(self.Kipp)
        self.Trash:Add(self.Sitz)
        self.SitzDreh = CreateRotator(self, 'AttachPoint', 'y', 0, 300)
        self.Trash:Add(self.SitzDreh)
        self.Weg = {}                  -- abgestiegene: nicht von selbst wieder einsteigen
        self:Besetzt(false)
        self.Trash:Add(ForkThread(self.Wachen, self))
		end
		)
    end,
	
	OnScriptBitSet = function(self, bit)
        TStructureUnit.OnScriptBitSet(self, bit)
        if bit == 1 then 
		self.Blocker:Destroy()
		self.Blocker2:Destroy()
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		local position = self:GetPosition()
		self.RotateValue = self.RotateValue - 90
		self.Rotate:SetGoal(self.RotateValue)
		self.Rotate:SetSpeed(90)
		self.Rotate:SetTargetSpeed(90)
		self.TurretRotateValue = self.TurretRotateValue - 90
		self.TurretRotate:SetGoal(self.TurretRotateValue)
		self.TurretRotate:SetSpeed(90)
		self.TurretRotate:SetTargetSpeed(90)
		LOG(self.RotateValue)
		if self.RotateValue == 0 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		elseif bit == 4 then 
		self:SetScriptBit('RULEUTC_ProductionToggle', false)
		elseif bit == 7 then 
		self.Blocker:Destroy()
		self.Blocker2:Destroy()
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		local position = self:GetPosition()
		self.RotateValue = self.RotateValue + 90
		self.Rotate:SetGoal(self.RotateValue)
		self.Rotate:SetSpeed(90)
		self.Rotate:SetTargetSpeed(90)
		self.TurretRotateValue = self.TurretRotateValue + 90
		self.TurretRotate:SetGoal(self.TurretRotateValue)
		self.TurretRotate:SetSpeed(90)
		self.TurretRotate:SetTargetSpeed(90)
		LOG(self.RotateValue)
		if self.RotateValue == 0 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
        end	
    end,

    OnScriptBitClear = function(self, bit)
        TStructureUnit.OnScriptBitClear(self, bit)
        if bit == 1 then 
		self.Blocker:Destroy()
		self.Blocker2:Destroy()
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		local position = self:GetPosition()
		self.RotateValue = self.RotateValue - 90
		self.Rotate:SetGoal(self.RotateValue)
		self.Rotate:SetSpeed(90)
		self.Rotate:SetTargetSpeed(90)
		self.TurretRotateValue = self.TurretRotateValue - 90
		self.TurretRotate:SetGoal(self.TurretRotateValue)
		self.TurretRotate:SetSpeed(90)
		self.TurretRotate:SetTargetSpeed(90)
		LOG(self.RotateValue)
		if self.RotateValue == 0 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		elseif bit == 4 then 
		self.Trash:Add(ForkThread(self.Absteigen, self))
		elseif bit == 7 then 
		self.Blocker:Destroy()
		self.Blocker2:Destroy()
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 0 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		local position = self:GetPosition()
		self.RotateValue = self.RotateValue + 90
		self.Rotate:SetGoal(self.RotateValue)
		self.Rotate:SetSpeed(90)
		self.Rotate:SetTargetSpeed(90)
		self.TurretRotateValue = self.TurretRotateValue + 90
		self.TurretRotate:SetGoal(self.TurretRotateValue)
		self.TurretRotate:SetSpeed(90)
		self.TurretRotate:SetTargetSpeed(90)
		LOG(self.RotateValue)
		if self.RotateValue == 0 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == -270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == -360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 90 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 180 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		if self.RotateValue == 270 then
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z+1, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x, position.y, position.z-1, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 0.1, 0.6, 1)
		end
		if self.RotateValue == 360 then
		self.RotateValue = 0
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		self.Blocker = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x+1, position.y, position.z, 0, 0, 0)
		self.Blocker2 = CreateUnitHPR('UEBMD0001', self:GetArmy(), position.x-1, position.y, position.z, 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:SetCollisionShape('Box', 0, 0, 0, 1, 0.6, 0.1)
		end
		end
    end,
	
    Besetzt = function(self, ja)
        self:SetWeaponEnabledByLabel('MG', ja)
        self.Kipp:SetGoal(ja and 0 or HAENGT)
        if ja then

        else

        end
    end,
	
    -- ohne Basisfunktion: die wuerde beim Marine die Transport-Faltanimation abspielen
    OnTransportDetach = function(self, attachBone, unit)
        self:MarkWeaponsOnTransport(unit, false)
    end,

    Passt = function(self, v)
        if v:IsDead() or v:GetArmy() ~= self:GetArmy() then return false end
        if v:GetFractionComplete() < 1 or v:IsUnitState('Attached') then return false end
        return string.lower(v:GetUnitId()) == SCHUETZE_ID
    end,

    -- Marine auswaehlen und den Turm anklicken (Befehl "Bewachen")
    Wachen = function(self)
        while not self:IsDead() do
            if self.Schuetze and self.Schuetze:IsDead() then
                self.Schuetze = nil
                self:Besetzt(false)
            end
            if not self.Schuetze and not self.Wechselt then
                local v = self.Anwaerter
                if v and (not self:Passt(v) or self.Geduld > 60) then
                    v, self.Anwaerter = nil, nil
                end
                if not v then
                    v = self:Suche()
                    if v then
                        self.Anwaerter, self.Geduld = v, 0
                        IssueClearCommands({ v })
                        IssueMove({ v }, self:GetPosition('Aufstieg'))
                    end
                end
                if v then
                    self.Geduld = self.Geduld + 1
                    local d = VDist3(v:GetPosition(), self:GetPosition())
                    if VDist3(v:GetPosition(), self:GetPosition('Aufstieg')) < 1.2 then
                        self.Anwaerter = nil
                        self:Aufsteigen(v)
                    elseif self.Geduld > 4 and v:IsIdleState() then     -- erst loslaufen lassen
                        if d < NAH + 1 then
                            self.Anwaerter = nil
                            self:Aufsteigen(v)
                        else
                            IssueMove({ v }, self:GetPosition('Aufstieg'))
                        end
                    end
                end
            end
            WaitTicks(5)
        end
    end,

    -- erst wer den Befehl auf den Turm hat (auch Sammelpunkt der Fabrik auf den Turm), sonst wer daneben wartet
    Suche = function(self)
        local bester, weit = nil, REICHWEITE
        for k, v in self:GetGuards() do
            if self:Passt(v) then
                local d = VDist3(v:GetPosition(), self:GetPosition())
                if d < weit then bester, weit = v, d end
            end
        end
        if bester then return bester end
        local da = self:GetAIBrain():GetUnitsAroundPoint(categories.uel0106, self:GetPosition(), NAH, 'Ally')
        for k, v in da or {} do
            if self:Passt(v) and v:IsIdleState() and not self.Weg[v:GetEntityId()] then return v end
        end
        return nil
    end,

    Schiebe = function(self, x, y, z, tempo)
        self.Sitz:SetSpeed(tempo)
        self.Sitz:SetGoal(x, y, z)
        WaitFor(self.Sitz)
    end,

    Waffen = function(self, v, an)
        for i = 1, v:GetWeaponCount() do
            v:GetWeapon(i):SetWeaponEnabled(an)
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
            v.Lauf:SetRate((bp.Display.AnimationWalkRate or 1) * 1.2 / bp.Physics.MaxSpeed)
            v.Trash:Add(v.Lauf)
        end
    end,

    Aufsteigen = function(self, v)
        self.Wechselt = true
        self:Schiebe(FUSS[1], FUSS[2], FUSS[3], 100)
        if self:Passt(v) then
            IssueClearCommands({ v })
            v:AttachBoneTo(-2, self, 'AttachPoint')
            --self:Waffen(v, false)
            self.Schuetze = v
            self:Lauf(v, true)
            self:Schiebe(0, 0, 0, 1.2)
            self:Lauf(v, false)
			v:SetDoNotTarget(true)
			v:SetUnSelectable(true)
			v.CanTakeDamage = false
			v.CanBeKilled = false
			v:RemoveCommandCap('RULEUCC_Attack')
			v:RemoveCommandCap('RULEUCC_RetaliateToggle')
			v:RemoveCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('None')
            v.AnimationManipulator = CreateAnimator(v)
            v.Trash:Add(v.AnimationManipulator)
			v.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/Structures/UEBMD0110/Bot.sca', false):SetRate(1)
            if not v:IsDead() then self:Besetzt(true) end
        end
        self.Wechselt = nil
		if self.WallUpgrade == true then
			self:SetWeaponEnabledByLabel('WallMG', true)
		elseif self.WallUpgrade == false then
			self:SetWeaponEnabledByLabel('MG', true)
		end
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Stop')
    end,

    Absteigen = function(self)
		self:RemoveCommandCap('RULEUCC_Attack')
		self:RemoveCommandCap('RULEUCC_RetaliateToggle')
		self:RemoveCommandCap('RULEUCC_Stop')
		if self.WallUpgrade == true then
			self:SetWeaponEnabledByLabel('WallMG', false)
		elseif self.WallUpgrade == false then
			self:SetWeaponEnabledByLabel('MG', false)
		end
        local v = self.Schuetze
		v.AnimationManipulator:Destroy()
        if not v or self.Wechselt then return end
        self.Wechselt = true
        local ziel = self:GetWeaponManipulatorByLabel('MG')
        if ziel then ziel:SetHeadingPitch(0, 0) end       -- Turm zurueck, Stufen sind hinten
        WaitTicks(5)
        self:Besetzt(false)
        self.Weg[v:GetEntityId()] = true
        self:Lauf(v, true)
        self.SitzDreh:SetGoal(180)                        -- erst umdrehen
        WaitFor(self.SitzDreh)
        self:Schiebe(FUSS[1], FUSS[2], FUSS[3], 1.2)
        if not v:IsDead() then
            self:Lauf(v, false)
            local blick = v:GetOrientation()
            v:DetachFrom(true)
           --self:Waffen(v, true)
            local p, m = self:GetPosition('Aufstieg'), self:GetPosition()
            Warp(v, p, blick)
            IssueClearCommands({ v })
            IssueMove({ v }, { p[1] + (p[1] - m[1]) * 1.5, p[2], p[3] + (p[3] - m[3]) * 1.5 })
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
        end
        self.Schuetze = nil
        self:Schiebe(0, 0, 0, 100)
        self.SitzDreh:SetSpeed(10000)
        self.SitzDreh:SetGoal(0)
        WaitTicks(2)
        self.SitzDreh:SetSpeed(300)
        self.Wechselt = nil
    end,

    OnKilled = function(self, instigator, type, overkillRatio)
		if self.ClapDummy then
		self.ClapDummy:Destroy()
		end
		
		if self.Blocker and self.Blocker2 then
		self.Blocker:Destroy()
		self.Blocker2:Destroy()
		end
		
		local v = self.Schuetze
        if v and not v:IsDead() then
            v:DetachFrom(true)
			v:Kill()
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
		 v.CanBeKilled =true
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
		local army = self:GetArmy()

    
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
	
		OnReclaimed = function(self, reclaimer)
		if self.ClapDummy then
		self.ClapDummy:Destroy()
		end
		
			local v = self.Schuetze
        if v and not v:IsDead() then
	v:DetachFrom(true)
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v.AnimationManipulator:Destroy()
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
        end
    end,
}

TypeClass = UEBMD0110
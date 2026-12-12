#****************************************************************************
#**
#**  File     :  /cdimage/units/UEB3101/UEB3101_script.lua
#**  Author(s):  John Comes, David Tomandl, Jessica St. Croix
#**
#**  Summary  :  UEF Light Radar Installation Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local StructureUnit = import('/lua/defaultunits.lua').StructureUnit
local modpath = '/mods/Mechdivers/effects/emitters/'
local GetDistanceBetweenTwoEntities = import("/lua/utilities.lua").GetDistanceBetweenTwoEntities
local CCSWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').CCSWeapon

UEBMD00500 = Class(StructureUnit) {

    Weapons = {
        CCS = Class(CCSWeapon) {},
    },

	OnCreate = function(self)
		StructureUnit.OnCreate(self)
		if not self.AnimationManipulator1 then
         self.AnimationManipulator1 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator1)
        end
		self.AnimationManipulator1:PlayAnim('/mods/Mechdivers/units/UEF/Structures/UEBMD00500/UEBMD00500_Unpack.sca', false):SetRate(0)
		self.Effect01 = nil
		self.Effect02 = nil
		self.Effect03 = nil
		self.Effect04 = nil
		self.Effect05 = nil
		self.Effect06 = nil
		self.CheckforSupportPylonThreadHandle = self:ForkThread(self.CheckforSupportPylonThread)
		self.Radius = 20
		self.pyloncount = 0
    end,

	OnScriptBitSet = function(self, bit)
        StructureUnit.OnScriptBitSet(self, bit)
		ForkThread(function()
        if bit == 7 then 
			self.AnimationManipulator1:SetRate(1)
			WaitFor(self.AnimationManipulator1)
			self.Effect01 = CreateAttachedEmitter(self, 'Smoke1', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
			self.Effect02 = CreateAttachedEmitter(self, 'Smoke2', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
			self.Effect03 = CreateAttachedEmitter(self, 'Smoke3', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
			self.Effect04 = CreateAttachedEmitter(self, 'Smoke4', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
			self.Effect05 = CreateAttachedEmitter(self, 'Smoke5', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
			self.Effect06 = CreateAttachedEmitter(self, 'Smoke6', self:GetArmy(), modpath .. 'chemical_smoke_01_emit.bp' ):SetEmitterParam('LIFETIME', -1)
        end
		self.DoCCSThreadHandle = self:ForkThread(self.DoCCSThread)
		self:SetMaintenanceConsumptionActive()
		end)
    end,

    OnScriptBitClear = function(self, bit)
        StructureUnit.OnScriptBitClear(self, bit)
		ForkThread(function()
        if bit == 7 then 
			self.Effect01:Destroy()
			self.Effect02:Destroy()
			self.Effect03:Destroy()
			self.Effect04:Destroy()
			self.Effect05:Destroy()
			self.Effect06:Destroy()
			self.AnimationManipulator1:SetRate(-1)
			KillThread(self.DoCCSThreadHandle)
			self:SetMaintenanceConsumptionInactive()
        end
		end)
    end,
	
	CheckforSupportPylonThread = function(self)
			local unitPos = self:GetPosition()
			local wep = self:GetWeaponByLabel('CCS')
			while not self:IsDead() do
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.SUPPORTPYLON, unitPos, 20, 'Ally')
			self.pyloncount = table.getn(units)
            for _,unit in units do
			if unit:GetFractionComplete() == 1 and unit:IsDead() then
				if GetDistanceBetweenTwoEntities(unit, self) < 12 then
				   unit:DeleteSail(self)
				end
				if GetDistanceBetweenTwoEntities(unit, self) > 14 then
				end 
			end
			
			if unit:GetFractionComplete() == 1 and not unit:IsDead() then
				if self.pyloncount == 0 then
					wep:ChangeMaxRadius(20)
					self:SetIntelRadius('vision', 20)
					self.Radius = 20
				end
				if self.pyloncount == 1 then
					wep:ChangeMaxRadius(30)
					self:SetIntelRadius('vision', 30)
					self.Radius = 30
				end
				if self.pyloncount == 2 then
					wep:ChangeMaxRadius(40)
					self:SetIntelRadius('vision', 40)
					self.Radius = 40
				end
				if self.pyloncount == 3 then
					wep:ChangeMaxRadius(50)
					self:SetIntelRadius('vision', 50)
					self.Radius = 50
				end
				if self.pyloncount == 4 then
					wep:ChangeMaxRadius(60)
					self:SetIntelRadius('vision', 60)
					self.Radius = 60
				end
				if self.pyloncount <= 4 then
			    if GetDistanceBetweenTwoEntities(unit, self) < 12 then
					unit:GetWeaponByLabel('Dummy'):SetTargetGround(self:GetPosition())
				   unit:Playunpack()
				   unit:CreateSail(self)
				end
				end
				if GetDistanceBetweenTwoEntities(unit, self) > 14 then
				end  
            end
            end
			WaitSeconds(0.1)
			end
    end,
	
	DoCCSThread = function(self)
			local unitPos = self:GetPosition()
			while not self:IsDead() do
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.TERMINIDS * categories.MOBILE, unitPos, self.Radius, 'Enemy')
            for _,unit in units do
			if unit:GetFractionComplete() == 1 and not unit:IsDead() then
			Damage(self, self:GetPosition(), unit, 1, 'Normal')
			end
            end
			WaitSeconds(1)
			end
    end,
	
	OnKilled = function(self, instigator, type, overkillRatio)
	local unitPos = self:GetPosition()
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.SUPPORTPYLON, unitPos, 20, 'Ally')
            for _,unit in units do
			if unit:GetFractionComplete() == 1 and not unit:IsDead() then
			    if GetDistanceBetweenTwoEntities(unit, self) < 12 then
				   IssueClearCommands({unit})
				   unit:DeleteSail(self)
				end
				if GetDistanceBetweenTwoEntities(unit, self) > 14 then
				end  
            end
            end


    StructureUnit.OnKilled(self, instigator, type, overkillRatio)	
    end,

	OnReclaimed = function(self, reclaimer)
	local unitPos = self:GetPosition()
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.SUPPORTPYLON, unitPos, 20, 'Ally')
            for _,unit in units do
			if unit:GetFractionComplete() == 1 and not unit:IsDead() then
			    if GetDistanceBetweenTwoEntities(unit, self) < 12 then
				   IssueClearCommands({unit})
				   unit:DeleteSail(self)
				end
				if GetDistanceBetweenTwoEntities(unit, self) > 14 then
				end  
            end
            end
    end,
}

TypeClass = UEBMD00500
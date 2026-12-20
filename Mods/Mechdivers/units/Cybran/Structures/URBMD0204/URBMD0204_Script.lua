local CStructureUnit = import('/lua/defaultunits.lua').StructureUnit
local DummyTurretWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').DummyTurretWeapon
local Buff = import('/lua/sim/Buff.lua')
local GetDistanceBetweenTwoEntities = import("/lua/utilities.lua").GetDistanceBetweenTwoEntities

URBMD0204 = Class(CStructureUnit) {

    Weapons = {
		Dummy = Class(DummyTurretWeapon) {},
    },
	
    OnStopBeingBuilt = function(self,builder,layer)
        CStructureUnit.OnStopBeingBuilt(self,builder,layer)
			self:SetScriptBit('RULEUTC_ProductionToggle', true)
			self:SetScriptBit('RULEUTC_ProductionToggle', false)
			self.AuraEffect = nil	
    end,
	
	OnScriptBitSet = function(self, bit)
        CStructureUnit.OnScriptBitSet(self, bit)
        if bit == 4 then 
		if self.AuraEffect then
		self.AuraEffect:Destroy()
		end
		KillThread(self.AutomaticForceFieldThreadHandle)
		self:SetMaintenanceConsumptionInactive()
		end
    end,

    OnScriptBitClear = function(self, bit)
        CStructureUnit.OnScriptBitClear(self, bit)
        if bit == 4 then
		ForkThread(function()
		self.AutomaticForceFieldThreadHandle = self:ForkThread(self.AutomaticForceFieldThread)
		self:SetMaintenanceConsumptionActive()
		end)		
		end
    end,
	
	AutomaticForceFieldThread = function(self)
	self.AuraEffect = CreateAttachedEmitter( self, 'Effect', self:GetArmy(), '/effects/emitters/seraphim_regenerative_aura_01_emit.bp' )
			local unitPos = self:GetPosition()
			local radius = self:GetBlueprint().Intel.VisionRadius
            if not Buffs['MonolithRegenAura'] then
                BuffBlueprint {
                    Name = 'MonolithRegenAura',
                    DisplayName = 'MonolithRegenAura',
                    BuffType = 'COMMANDERAURA',
                    Stacks = 'REPLACE',
                    Duration = 5,
                    Affects = {
                        RegenPercent = {
                            Add = 0,
                            Mult = 0.0055555555 or 0.1,
                            Ceil = 75,
                            Floor = 0,
                        },
                    },
                }
                
            end
			while not self:IsDead() do
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.MOBILE + categories.LAND, unitPos, radius, 'Ally')
            for _,unit in units do
			if unit:GetFractionComplete() == 1 then
			    if GetDistanceBetweenTwoEntities(unit, self) < 10 then
				if not Buff.HasBuff(unit, 'MonolithRegenAura') then
					Buff.ApplyBuff(unit, 'MonolithRegenAura')
				end	
				end
				if GetDistanceBetweenTwoEntities(unit, self) > 12 then
				if Buff.HasBuff(unit, 'MonolithRegenAura') then
					Buff.RemoveBuff(unit, 'MonolithRegenAura')
				end	
				end  
            end
            end
			WaitSeconds(5)
			end
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
		self:SetScriptBit('RULEUTC_ProductionToggle', true)
		if self.Effect1 then
		self.Effect1:Destroy()
		end
		
        self:DestroyAllDamageEffects()
		local army = self:GetArmy()

		if self.PlayDestructionEffects then
            self:CreateDestructionEffects(overkillRatio)
        end

        if self.ShowUnitDestructionDebris and overkillRatio then
            self:CreateUnitDestructionDebris(true, true, overkillRatio > 2)
        end
		
		self:CreateWreckage(overkillRatio or self.overkillRatio)

        self:PlayUnitSound('Destroyed')
        self:Destroy()
    end,
	
	OnReclaimed = function(self, reclaimer)
		self:SetScriptBit('RULEUTC_ProductionToggle', true)
		if self.Effect1 then
		self.Effect1:Destroy()
		end
    end,
}

TypeClass = URBMD0204

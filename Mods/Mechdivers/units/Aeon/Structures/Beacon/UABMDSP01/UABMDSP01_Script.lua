local AStructureUnit = import('/lua/defaultunits.lua').MobileUnit

UABMDSP01 = Class(AStructureUnit) {
	OnCreate = function(self)
		AStructureUnit.OnCreate(self)
		self:HideBone(0, true)
	end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        AStructureUnit.OnStopBeingBuilt(self,builder,layer)
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		CreateUnitHPR('CSKMDAA0400', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:Destroy()
    end,
	
}

TypeClass = UABMDSP01

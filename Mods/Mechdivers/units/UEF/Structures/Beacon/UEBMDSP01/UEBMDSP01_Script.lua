local TStructureUnit = import('/lua/defaultunits.lua').MobileUnit

UEBMDSP01 = Class(TStructureUnit) {
	OnCreate = function(self)
		TStructureUnit.OnCreate(self)
		self:HideBone(0, true)
	end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        TStructureUnit.OnStopBeingBuilt(self,builder,layer)
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		CreateUnitHPR('CSKMDTA0400', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:Destroy()
    end,
	
}

TypeClass = UEBMDSP01

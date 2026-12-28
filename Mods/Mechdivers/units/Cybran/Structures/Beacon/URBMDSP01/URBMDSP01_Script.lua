local CStructureUnit = import('/lua/defaultunits.lua').MobileUnit

URBMDSP01 = Class(CStructureUnit) {
	OnCreate = function(self)
		CStructureUnit.OnCreate(self)
		self:HideBone(0, true)
	end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        CStructureUnit.OnStopBeingBuilt(self,builder,layer)
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		CreateUnitHPR('CSKMDCA0400', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:Destroy()
    end,
	
}

TypeClass = URBMDSP01

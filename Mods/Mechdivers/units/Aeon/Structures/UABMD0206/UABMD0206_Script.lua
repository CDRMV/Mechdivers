#****************************************************************************
#**
#**  File     :  /cdimage/units/UAB2101/UAB2101_script.lua
#**  Author(s):  John Comes, David Tomandl
#**
#**  Summary  :  Aeon Light Laser Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local AShieldStructureUnit = import('/lua/defaultunits.lua').StructureUnit

UABMD0206 = Class(AShieldStructureUnit) {

	OnCreate = function(self)
		self:HideBone('B01', true)
        AShieldStructureUnit.OnCreate(self)
    end,

    OnStopBeingBuilt = function(self,builder,layer)
        AShieldStructureUnit.OnStopBeingBuilt(self,builder,layer)
		self:HideBone('B01', true)
    end,

    OnShieldEnabled = function(self)
        AShieldStructureUnit.OnShieldEnabled(self)
		self:ShowBone('B01', true)
        if not self.OrbManip1 then
            self.OrbManip1 = CreateRotator(self, 'Spinner', 'y', nil, 0, 45, -45)
            self.Trash:Add(self.OrbManip1)
        end
        self.OrbManip1:SetTargetSpeed(45)
    end,

    OnShieldDisabled = function(self)
        AShieldStructureUnit.OnShieldDisabled(self)
		self:HideBone('B01', true)
        if self.OrbManip1 then
            self.OrbManip1:SetTargetSpeed(0)
        end
    end,
    
    OnKilled = function(self, instigator, type, overkillRatio)
        AShieldStructureUnit.OnKilled(self, instigator, type, overkillRatio)
		self:HideBone('B01', true)
        if self.OrbManip1 then
            self.OrbManip1:Destroy()
            self.OrbManip1 = nil
        end
    end,   
}

TypeClass = UABMD0206
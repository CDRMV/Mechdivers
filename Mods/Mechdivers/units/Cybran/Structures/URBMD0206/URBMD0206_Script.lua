#****************************************************************************
#**
#**  File     :  /cdimage/units/URB2301/URB2301_script.lua
#**  Author(s):  John Comes, David Tomandl, Jessica St. Croix
#**
#**  Summary  :  Cybran Heavy Gun Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local CRadarUnit = import('/lua/defaultunits.lua').RadarUnit
local RemoteViewing = import('/lua/RemoteViewing.lua').RemoteViewing
CRadarUnit = RemoteViewing( CRadarUnit )

URBMD0206 = Class(CRadarUnit) {
    OnIntelDisabled = function(self)
        CRadarUnit.OnIntelDisabled(self)
		if self.Dish1Rotator then
        self.Dish1Rotator:SetTargetSpeed(0)
		end
    end,

    OnIntelEnabled = function(self)
        CRadarUnit.OnIntelEnabled(self)
        if self.Dish1Rotator then
			self.Dish1Rotator:SetTargetSpeed(180)
		end
        if not self.Dish1Rotator then
            self.Dish1Rotator = CreateRotator(self, 'Spinner', 'y', nil, 0, 60, 360):SetTargetSpeed(180)
            self.Trash:Add(self.Dish1Rotator)
        end
    end,

}

TypeClass = URBMD0206
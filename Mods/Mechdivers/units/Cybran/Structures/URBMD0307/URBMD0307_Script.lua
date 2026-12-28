#****************************************************************************
#**
#**  File     :  /cdimage/units/URB2301/URB2301_script.lua
#**  Author(s):  John Comes, David Tomandl, Jessica St. Croix
#**
#**  Summary  :  Cybran Heavy Gun Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local CStructureUnit = import('/lua/defaultunits.lua').FactoryUnit

URBMD0307 = Class(CStructureUnit) {
    OnFailedToBuild = function(self)
        TFactoryUnit.OnFailedToBuild(self)
		self:RequestRefreshUI()
    end,

}

TypeClass = URBMD0307
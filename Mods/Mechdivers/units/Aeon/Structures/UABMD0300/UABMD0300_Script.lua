#****************************************************************************
#**
#**  File     :  /cdimage/units/UAB2101/UAB2101_script.lua
#**  Author(s):  John Comes, David Tomandl
#**
#**  Summary  :  Aeon Light Laser Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local AStructureUnit = import('/lua/defaultunits.lua').FactoryUnit
local DummyTurretWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').DummyTurretWeapon
local GetDistanceBetweenTwoEntities = import("/lua/utilities.lua").GetDistanceBetweenTwoEntities
local Explosion = import('/lua/defaultexplosions.lua')

UABMD0300 = Class(AStructureUnit) {
    OnFailedToBuild = function(self)
        TFactoryUnit.OnFailedToBuild(self)
		self:RequestRefreshUI()
    end,
	OnStopBeingBuilt = function(self,builder,layer)
        AStructureUnit.OnStopBeingBuilt(self,builder,layer)
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
        self.AnimationManipulator:PlayAnim('/mods/Mechdivers/units/Aeon/Structures/UABMD0300/UABMD0300_AOpen.sca', true):SetRate(0.2)
		self.Effect1 = CreateAttachedEmitter( self, 'Effect', self:GetArmy(), '/mods/Mechdivers/effects/emitters/aeon_gateeffect01_emit.bp' ):ScaleEmitter(0.6)
		self.Effect2 = CreateAttachedEmitter( self, 'Effect', self:GetArmy(), '/mods/Mechdivers/effects/emitters/aeon_gateeffect02_emit.bp' ):ScaleEmitter(0.6)
	end,
}

TypeClass = UABMD0300
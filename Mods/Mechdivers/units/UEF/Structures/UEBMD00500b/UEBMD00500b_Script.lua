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
local DummyTurretWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').DummyTurretWeapon
local Effects = '/mods/Mechdivers/effects/emitters/sail_emit.bp'


UEBMD00500b = Class(StructureUnit) {
	Weapons = {
		Dummy = Class(DummyTurretWeapon) {},	
	},	

	OnCreate = function(self)
		StructureUnit.OnCreate(self)
		if not self.AnimationManipulator1 then
         self.AnimationManipulator1 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator1)
        end
		self.AnimationManipulator1:PlayAnim('/mods/Mechdivers/units/UEF/Structures/UEBMD00500b/UEBMD00500b_Unpack.sca', false):SetRate(0)
		self.Unpack = false
		self.Sail = nil
		self.InstalledSail = false
    end,
	
	Playunpack = function(self)
		if self.Unpack == false then
		self.AnimationManipulator1:SetRate(1)
		self.Unpack = true
		end
    end,
	
	Playrepack = function(self)
		if self.Unpack == true then
		self.AnimationManipulator1:SetRate(-1)
		self.Unpack = false
		end
    end,
	
	CreateSail = function(self, otherunit)	
		if self.InstalledSail == false then
		self.InstalledSail = true
		self.Sail = AttachBeamEntityToEntity(self, 'Sail', otherunit, 'Sail', self:GetArmy(), Effects )
		end
    end,
	
	DeleteSail = function(self, otherunit)	
		if self.InstalledSail == true then
		self.InstalledSail = false
		self.Sail:Destroy()
		end
    end,
	
}

TypeClass = UEBMD00500b
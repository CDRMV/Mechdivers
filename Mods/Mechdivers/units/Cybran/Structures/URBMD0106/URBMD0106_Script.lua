#****************************************************************************
#**
#**  File     :  /cdimage/units/URB2101/URB2101_script.lua
#**  Author(s):  John Comes, David Tomandl
#**
#**  Summary  :  Cybran Light Gun Tower Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local CStructureUnit = import('/lua/defaultunits.lua').MobileUnit
local CDFLaserHeavyWeapon = import('/lua/cybranweapons.lua').CDFLaserHeavyWeapon
local SCHUETZE_ID = 'cskmdcl0100'      -- Trooper
local REICHWEITE = 6               -- Marines mit Befehl auf den Turm, bis zu dieser Entfernung
local NAH = 2.5                    -- wartende Marines am Turm (Sammelpunkt) steigen von selbst ein
local HAENGT = 17                  -- Grad: so haengen die Rohre ohne Schuetzen
local FUSS = { 0, -0.345, -0.79 }  -- Fuss der Stufen, vom Sitz aus (quer, hoch, vor)

URBMD0106 = Class(CStructureUnit) {

    Weapons = {
        MainGun = Class(CDFLaserHeavyWeapon) {}
    },
	
	OnCreate = function(self)
        CStructureUnit.OnCreate(self)
		self:HideBone('Bot', true)
		self:ShowBone('Barrel', true)
    end,
	
	OnReceiveAdjacencyBuffTo = function(self, adjacentUnit) 
	
	end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        CStructureUnit.OnStopBeingBuilt(self,builder,layer)
		if self:GetAIBrain().BrainType == 'Human' then
		self.Kipp = CreateRotator(self, 'AttachPoint', 'x', HAENGT, 40)
        self.Sitz = CreateSlider(self, 'AttachPoint', 0, 0, 0, 1.2)
        self.Trash:Add(self.Kipp)
        self.Trash:Add(self.Sitz)
        self.SitzDreh = CreateRotator(self, 'AttachPoint', 'y', 0, 300)
        self.Trash:Add(self.SitzDreh)
        self.Weg = {}                  -- abgestiegene: nicht von selbst wieder einsteigen
        self:Besetzt(false)
        self.Trash:Add(ForkThread(self.Wachen, self))
		self.load = false
		self:RemoveCommandCap('RULEUCC_Transport')
		self:SetWeaponEnabledByLabel('MainGun', false)
		self:RemoveCommandCap('RULEUCC_Attack')
		self:RemoveCommandCap('RULEUCC_RetaliateToggle')
		self:RemoveCommandCap('RULEUCC_Stop')
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
        self.AnimationManipulator:PlayAnim(self:GetBlueprint().Display.Animation, false):SetRate(1)	
		else
		ForkThread(function()
		self.Kipp = CreateRotator(self, 'AttachPoint', 'x', HAENGT, 40)
        self.Sitz = CreateSlider(self, 'AttachPoint', 0, 0, 0, 1.2)
        self.Trash:Add(self.Kipp)
        self.Trash:Add(self.Sitz)
        self.SitzDreh = CreateRotator(self, 'AttachPoint', 'y', 0, 300)
        self.Trash:Add(self.SitzDreh)
        self.Weg = {}                  -- abgestiegene: nicht von selbst wieder einsteigen
        self:Besetzt(false)
        self.Trash:Add(ForkThread(self.Wachen, self))
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition('AttachPoint')
		self.unit = CreateUnitHPR('CSKMDCL0100', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
        self.AnimationManipulator:PlayAnim(self:GetBlueprint().Display.Animation, false):SetRate(1)	
		self.load = true
		self:Aufsteigen(self.unit)
		end)
		end
    end,
	
		
		
	OnScriptBitSet = function(self, bit)
        CStructureUnit.OnScriptBitSet(self, bit)
		if bit == 7 then 
		self.Trash:Add(ForkThread(self.Absteigen, self))
        end	
    end,

    OnScriptBitClear = function(self, bit)
        CStructureUnit.OnScriptBitClear(self, bit)
		if bit == 7 then 
		self.Trash:Add(ForkThread(self.Absteigen, self))
		end
    end,
	
	Besetzt = function(self, ja)
        self:SetWeaponEnabledByLabel('MainGun', ja)
        self.Kipp:SetGoal(ja and 0 or HAENGT)
        if ja then

        else

        end
    end,
	
    -- ohne Basisfunktion: die wuerde beim Marine die Transport-Faltanimation abspielen
    OnTransportDetach = function(self, attachBone, unit)
        self:MarkWeaponsOnTransport(unit, false)
    end,

    Passt = function(self, v)
        if v:IsDead() or v:GetArmy() ~= self:GetArmy() then return false end
        if v:GetFractionComplete() < 1 or v:IsUnitState('Attached') then return false end
        return string.lower(v:GetUnitId()) == SCHUETZE_ID
    end,

    -- Marine auswaehlen und den Turm anklicken (Befehl "Bewachen")
    Wachen = function(self)
        while not self:IsDead() do
            if self.Schuetze and self.Schuetze:IsDead() then
                self.Schuetze = nil
                self:Besetzt(false)
            end
            if not self.Schuetze and not self.Wechselt then
                local v = self.Anwaerter
                if v and (not self:Passt(v) or self.Geduld > 60) then
                    v, self.Anwaerter = nil, nil
                end
                if not v then
                    v = self:Suche()
                    if v then
                        self.Anwaerter, self.Geduld = v, 0
                        IssueClearCommands({ v })
                        IssueMove({ v }, self:GetPosition('Aufstieg'))
                    end
                end
                if v then
                    self.Geduld = self.Geduld + 1
                    local d = VDist3(v:GetPosition(), self:GetPosition())
                    if VDist3(v:GetPosition(), self:GetPosition('Aufstieg')) < 1.2 then
                        self.Anwaerter = nil
                        self:Aufsteigen(v)
                    elseif self.Geduld > 4 and v:IsIdleState() then     -- erst loslaufen lassen
                        if d < NAH + 1 then
                            self.Anwaerter = nil
                            self:Aufsteigen(v)
                        else
                            IssueMove({ v }, self:GetPosition('Aufstieg'))
                        end
                    end
                end
            end
            WaitTicks(5)
        end
    end,

    -- erst wer den Befehl auf den Turm hat (auch Sammelpunkt der Fabrik auf den Turm), sonst wer daneben wartet
    Suche = function(self)
        local bester, weit = nil, REICHWEITE
        for k, v in self:GetGuards() do
            if self:Passt(v) then
                local d = VDist3(v:GetPosition(), self:GetPosition())
                if d < weit then bester, weit = v, d end
            end
        end
        if bester then return bester end
        local da = self:GetAIBrain():GetUnitsAroundPoint(categories.cskmdcl0100, self:GetPosition(), NAH, 'Ally')
        for k, v in da or {} do
            if self:Passt(v) and v:IsIdleState() and not self.Weg[v:GetEntityId()] then return v end
        end
        return nil
    end,

    Schiebe = function(self, x, y, z, tempo)
        self.Sitz:SetSpeed(tempo)
        self.Sitz:SetGoal(x, y, z)
        WaitFor(self.Sitz)
    end,

    Waffen = function(self, v, an)
        for i = 1, v:GetWeaponCount() do
            v:GetWeapon(i):SetWeaponEnabled(an)
        end
    end,

    -- Laufanimation des Marines an/aus, Tempo passend zum Schieben
    Lauf = function(self, v, an)
        if v:IsDead() then return end
        if v.Lauf then
            v.Lauf:Destroy()
            v.Lauf = nil
        end
        if an then
            local bp = v:GetBlueprint()
            v.Lauf = CreateAnimator(v)
            v.Lauf:PlayAnim(bp.Display.AnimationWalk, true)
            v.Lauf:SetRate((bp.Display.AnimationWalkRate or 1) * 1.2 / bp.Physics.MaxSpeed)
            v.Trash:Add(v.Lauf)
        end
    end,

    Aufsteigen = function(self, v)
        self.Wechselt = true
        self:Schiebe(FUSS[1], FUSS[2], FUSS[3], 100)
        if self:Passt(v) then
            IssueClearCommands({ v })
            v:AttachBoneTo(-2, self, 'AttachPoint')
            --self:Waffen(v, false)
            self.Schuetze = v
            self:Lauf(v, true)
            self:Schiebe(0, 0, 0, 1.2)
            self:Lauf(v, false)
			v:SetDoNotTarget(true)
			v:SetUnSelectable(true)
			v.CanTakeDamage = false
			v.CanBeKilled = false
			v:RemoveCommandCap('RULEUCC_Attack')
			v:RemoveCommandCap('RULEUCC_RetaliateToggle')
			v:RemoveCommandCap('RULEUCC_Stop')
			v.AnimationManipulator2 = CreateAnimator(v)
            v.Trash:Add(v.AnimationManipulator2)
			v.AnimationManipulator2:PlayAnim('/Mods/Mechdivers/units/Cybran/Structures/URBMD0106/Bot.sca', false):SetRate(1)
			v:SetCollisionShape('None')
			v:HideRifle()
            if not v:IsDead() then self:Besetzt(true) end
        end
        self.Wechselt = nil
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Stop')
		self.AnimationManipulator:SetRate(-1)	
    end,

    Absteigen = function(self)
		self:RemoveCommandCap('RULEUCC_Attack')
		self:RemoveCommandCap('RULEUCC_RetaliateToggle')
		self:RemoveCommandCap('RULEUCC_Stop')
		self.AnimationManipulator:SetRate(1)	
        local v = self.Schuetze
        if not v or self.Wechselt then return end
        self.Wechselt = true
        local ziel = self:GetWeaponManipulatorByLabel('MainGun')
        if ziel then ziel:SetHeadingPitch(0, 0) end       -- Turm zurueck, Stufen sind hinten
        WaitTicks(5)
        self:Besetzt(false)
        self.Weg[v:GetEntityId()] = true
        self:Lauf(v, true)
        self.SitzDreh:SetGoal(180)                        -- erst umdrehen
        WaitFor(self.SitzDreh)
        self:Schiebe(FUSS[1], FUSS[2], FUSS[3], 1.2)
        if not v:IsDead() then
            self:Lauf(v, false)
            local blick = v:GetOrientation()
            v:DetachFrom(true)
            --self:Waffen(v, true)
            local p, m = self:GetPosition('Aufstieg'), self:GetPosition()
            Warp(v, p, blick)
            IssueClearCommands({ v })
            IssueMove({ v }, { p[1] + (p[1] - m[1]) * 1.5, p[2], p[3] + (p[3] - m[3]) * 1.5 })
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v.AnimationManipulator2:Destroy()
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
			v:ShowRifle()
        end
        self.Schuetze = nil
        self:Schiebe(0, 0, 0, 100)
        self.SitzDreh:SetSpeed(10000)
        self.SitzDreh:SetGoal(0)
        WaitTicks(2)
        self.SitzDreh:SetSpeed(300)
        self.Wechselt = nil
    end,
	
    OnKilled = function(self, instigator, type, overkillRatio)
		
		local v = self.Schuetze
        if v and not v:IsDead() then
            v:DetachFrom(true)
			v:Kill()
        end
			
	self.Dead = true
    
        local bp = self:GetBlueprint()
        if self:GetCurrentLayer() == 'Water' and bp.Physics.MotionType == 'RULEUMT_Hover' then
            self:PlayUnitSound('HoverKilledOnWater')
        end
        
        if self:GetCurrentLayer() == 'Land' and bp.Physics.MotionType == 'RULEUMT_AmphibiousFloating' then
            --Handle ships that can walk on land...
            self:PlayUnitSound('AmphibiousFloatingKilledOnLand')
        else
            self:PlayUnitSound('Killed')
        end
        

        #If factory, destory what I'm building if I die
        if EntityCategoryContains(categories.FACTORY, self) then
            if self.UnitBeingBuilt and not self.UnitBeingBuilt:IsDead() and self.UnitBeingBuilt:GetFractionComplete() != 1 then
                self.UnitBeingBuilt:Kill()
            end
        end

        self:OnKilledVO()
        self:DoUnitCallbacks( 'OnKilled' )
        self:DestroyTopSpeedEffects()

        if self.UnitBeingTeleported and not self.UnitBeingTeleported:IsDead() then
            self.UnitBeingTeleported:Destroy()
            self.UnitBeingTeleported = nil
        end

        #Notify instigator that you killed me.
        if instigator and IsUnit(instigator) then
            instigator:OnKilledUnit(self)
        end
        if self.DeathWeaponEnabled != false then
            self:DoDeathWeapon()
        end
        self:DisableShield()
        self:DisableUnitIntel()
        self:ForkThread(self.DeathThread, overkillRatio , instigator)	
		 v.CanBeKilled =true
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
		local army = self:GetArmy()

    
        self:DestroyAllDamageEffects()
        self:CreateWreckage( overkillRatio )
		
		if self.PlayDestructionEffects then
            self:CreateDestructionEffects(overkillRatio)
        end

        if self.ShowUnitDestructionDebris and overkillRatio then
            self:CreateUnitDestructionDebris(true, true, overkillRatio > 2)
        end
		
        self:PlayUnitSound('Destroyed')
        self:Destroy()
    end,
	
		OnReclaimed = function(self, reclaimer)
			local v = self.Schuetze
        if v and not v:IsDead() then
	v:DetachFrom(true)
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v.AnimationManipulator2:Destroy()
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
			v:ShowRifle()
        end
    end,
}

TypeClass = URBMD0106

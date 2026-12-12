local Weapon = import('/lua/sim/Weapon.lua').Weapon
local WeaponFile = import('/lua/sim/DefaultWeapons.lua')
local KamikazeWeapon = WeaponFile.KamikazeWeapon
local CollisionBeams = import('/lua/defaultcollisionbeams.lua')
local ModCollisionBeams = import('/mods/Mechdivers/lua/CSKMDBeams.lua')
local BareBonesWeapon = WeaponFile.BareBonesWeapon
local DefaultProjectileWeapon = WeaponFile.DefaultProjectileWeapon2
local DefaultBeamWeapon = WeaponFile.DefaultBeamWeapon
local GinsuCollisionBeam = CollisionBeams.GinsuCollisionBeam
local EffectTemplate = import('/lua/EffectTemplates.lua')
local ModEffects = '/mods/Mechdivers/effects/emitters/'
local RandomFloat = import('/lua/utilities.lua').GetRandomFloat
local ModEffectTemplate = import('/mods/Mechdivers/lua/CSKMDEffectTemplates.lua')

DummyTurretWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = {},
}

AcidWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = {},
}

CCSWeapon = Class(Weapon) { 	
}

MineExplosion = Class(KamikazeWeapon){

}

TIFMediumArtilleryStrike = Class(DefaultProjectileWeapon) {
    
}

ADFPlasmaWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = {},
    FxChargeMuzzleFlash = {}, ####EffectTemplate.SExperimentalUnstablePhasonLaserMuzzle01,
    FxRackChargeMuzzleFlash = EffectTemplate.CMicrowaveLaserCharge01,
    FxRackChargeEffectScale = 0.1,
}


ADFQuantumBeam = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.QuantumCollisionBeam,
    FxChargeMuzzleFlash = {
		'/effects/emitters/oblivion_cannon_flash_01_emit.bp',
        '/effects/emitters/oblivion_cannon_flash_02_emit.bp',
        '/effects/emitters/oblivion_cannon_flash_03_emit.bp',
    },
}

ADFQuantumBeam3 = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.QuantumCollisionBeam,
}


ADFDustSwirl = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.DustSwirl,
}

ADFQuantumBeam2 = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.QuantumCollisionBeam2,
    FxChargeMuzzleFlash = {
		'/effects/emitters/oblivion_cannon_flash_01_emit.bp',
        '/effects/emitters/oblivion_cannon_flash_02_emit.bp',
        '/effects/emitters/oblivion_cannon_flash_03_emit.bp',
    },
}

ADFLightningBeam = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.LightningCollisionBeam,
    FxMuzzleFlash = {},
    FxChargeMuzzleFlash = {}, ####EffectTemplate.SExperimentalUnstablePhasonLaserMuzzle01,
    FxUpackingChargeEffects = EffectTemplate.CMicrowaveLaserCharge01,
    FxUpackingChargeEffectScale = 0.1,
}

TDFHeatBeam = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.HeatCollisionBeam,
    FxChargeMuzzleFlash = {

    },
}

CDFTronBeam = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.TronCollisionBeam,
    FxChargeMuzzleFlash = {

    },
}

CDFLaserHydrogenWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CHydrogenLaserMuzzleFlash,
}

CDFHLaserHydrogenWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CHydrogenLaserMuzzleFlash,
	FxRackChargeMuzzleFlash = {
		ModEffects .. 'heavyHydrogen_flash_01_emit.bp',
        ModEffects .. 'heavyHydrogen_flash_02_emit.bp',
        ModEffects .. 'heavyHydrogen_flash_03_emit.bp',
    },
}

CDFLaserFusionWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CFusionLaserMuzzleFlash,
}

CDFHLaserFusionWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CFusionLaserMuzzleFlash,
	FxChargeMuzzleFlash = {
		ModEffects .. 'heavyfusion_flash_01_emit.bp',
        ModEffects .. 'heavyfusion_flash_02_emit.bp',
        ModEffects .. 'heavyfusion_flash_03_emit.bp',
    },
}

CDFHLaserFusionWeapon2 = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CFusionLaserMuzzleFlash,
	FxRackChargeMuzzleFlash  = {
		ModEffects .. 'heavyfusion_flash_01_emit.bp',
        ModEffects .. 'heavyfusion_flash_02_emit.bp',
        ModEffects .. 'heavyfusion_flash_03_emit.bp',
    },
}

CDFHLaserFusionWeapon3 = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CFusionLaserMuzzleFlash,
	FxRackChargeMuzzleFlash  = {
		ModEffects .. 'heavyfusion_flash_01_emit.bp',
        ModEffects .. 'heavyfusion_flash_02_emit.bp',
        ModEffects .. 'heavyfusion_flash_03_emit.bp',
    },
	 FxRackChargeEffectScale = 1,
}

CDFFusionMortarWeapon = Class(DefaultProjectileWeapon) {
    FxMuzzleFlash = ModEffectTemplate.CFusionMortarMuzzleFlash,
}


TDFLightningBeam = Class(DefaultBeamWeapon) {
    BeamType = ModCollisionBeams.TerranLightningCollisionBeam,
    FxMuzzleFlash = {},
    FxChargeMuzzleFlash = {}, ####EffectTemplate.SExperimentalUnstablePhasonLaserMuzzle01,
    FxUpackingChargeEffects = EffectTemplate.CMicrowaveLaserCharge01,
    FxUpackingChargeEffectScale = 0.1,
}

TMobileKamikazeBombWeapon = Class(KamikazeWeapon){
	FxDeath = EffectTemplate.TAPDSHit01,
    OnFire = function(self)
		local army = self.unit:GetArmy()
        for k, v in self.FxDeath do
            CreateEmitterAtBone(self.unit,-2,army,v):ScaleEmitter(1)
        end 
        CreateLightParticle( self.unit, -1, -1, 15, 10, 'flare_lens_add_02', 'ramp_red_10' ) 
		KamikazeWeapon.OnFire(self)
    end,
}
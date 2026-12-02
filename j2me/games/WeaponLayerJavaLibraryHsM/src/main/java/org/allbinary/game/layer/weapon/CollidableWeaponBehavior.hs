{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.weapon
module CollidableWeaponBehavior (module CollidableWeaponBehavior, module CollidableDestroyableDamageableBehavior) where

import CollidableDestroyableDamageableBehavior hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getNullInstance, getNullInstance_super, getNullInstance_impl, init, init_super, init_impl, isCollision, isCollision_super, isCollision_impl, collide, collide_super, collide_impl, isCollisionInterface, isCollisionInterface_super, isCollisionInterface_impl, collideInterface, collideInterface_super, collideInterface_impl, getCollisionTypeWith, getCollisionTypeWith_super, getCollisionTypeWith_impl, isCollided, isCollided_super, isCollided_impl, setCollided, setCollided_super, setCollided_impl, nULL_COLLIDABLE_WEAPON_BEHAVIOR, collided, collisionHelper)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified DamageUtil -- same package or java.lang
import qualified LayerCollisionUtil -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified CollidableHelperFactory -- org.allbinary.game.collision.CollidableHelperFactory
import qualified CollidableInterfaceCompositeInterface -- org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import qualified CollisionHelper -- org.allbinary.game.collision.CollisionHelper
import qualified CollisionType -- org.allbinary.game.collision.CollisionType
import qualified CollisionTypeFactory -- org.allbinary.game.collision.CollisionTypeFactory
import qualified DamageableInterface -- org.allbinary.game.combat.damage.DamageableInterface
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified CollidableDestroyableDamageableBehavior -- org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data CollidableWeaponBehavior = CollidableWeaponBehavior
    { header_ :: JavaHeader
    , base :: CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior
    , collided :: IORef (Bool)
    , collisionHelper :: IORef (CollisionHelper.CollisionHelper)
    }

instance JavaNull CollidableWeaponBehavior where
    javaNull = javaNullRecord "CollidableWeaponBehavior"

instance JavaEquals CollidableWeaponBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CollidableWeaponBehavior where
    (==) = jrecordEquals

instance JavaObjectClass CollidableWeaponBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.weapon.CollidableWeaponBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CollidableDestroyableDamageableBehavior.CollidableDestroyableDamageableBehavior) a => JavaFieldOf.JFieldOf n CollidableWeaponBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "collided" CollidableWeaponBehavior a where
    jfieldOf object = object.collided

instance (a ~ (CollisionHelper.CollisionHelper)) => JavaFieldOf.JFieldOf "collisionHelper" CollidableWeaponBehavior a where
    jfieldOf object = object.collisionHelper

{-# NOINLINE nULL_COLLIDABLE_WEAPON_BEHAVIOR #-}
nULL_COLLIDABLE_WEAPON_BEHAVIOR = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO CollidableWeaponBehavior
newRecord_ = do
    base <- CollidableDestroyableDamageableBehavior.newRecord_
    let header_ = base.header_
    collided <- newIORef False
    collisionHelper <- newIORef javaNull
    let this = CollidableWeaponBehavior header_ base collided collisionHelper
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "isCollision" (\() -> isCollision_impl this)
    jregisterMethod header_ "collide" (\() -> collide_impl this)
    jregisterMethod header_ "isCollisionInterface" (\() -> isCollisionInterface_impl this)
    jregisterMethod header_ "collideInterface" (\() -> collideInterface_impl this)
    jregisterMethod header_ "getCollisionTypeWith" (\() -> getCollisionTypeWith_impl this)
    jregisterMethod header_ "isCollided" (\() -> isCollided_impl this)
    jregisterMethod header_ "setCollided" (\() -> setCollided_impl this)
    pure this

initFields_ :: CollidableWeaponBehavior -> IO ()
initFields_ this = do
    pure ()


getNullInstance :: IO (CollidableWeaponBehavior)
getNullInstance = do
        readIORef CollidableWeaponBehavior.nULL_COLLIDABLE_WEAPON_BEHAVIOR >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_1 False))
            jset CollidableWeaponBehavior.nULL_COLLIDABLE_WEAPON_BEHAVIOR (assignedValue)
        jpure ((javaCast (jget CollidableWeaponBehavior.nULL_COLLIDABLE_WEAPON_BEHAVIOR) :: CollidableWeaponBehavior))

new_1 :: Bool -> IO CollidableWeaponBehavior
new_1 collidable = do
    this <- newRecord_
    init_1 this collidable
    pure this

init_1 :: CollidableWeaponBehavior -> Bool -> IO ()
init_1 this collidable = do
        CollidableDestroyableDamageableBehavior.init_1 this.base (collidable)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (CollidableWeaponBehavior.setCollided this False)
        Control.Monad.void (CollidableDestroyableDamageableBehavior.setCollidable this True)
        assignedValue <- (CollidableHelperFactory.getInstance)
        jset (this).collisionHelper (assignedValue)
        pure ()


init :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
init object_ a1 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1

init_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
init_super object_ a1 = (init_impl (javaCast object_ :: CollidableWeaponBehavior)) a1

init_impl :: CollidableWeaponBehavior -> AllBinaryLayer.AllBinaryLayer -> IO (())
init_impl this sourceLayerInterface = do
        Control.Monad.void (CollidableWeaponBehavior.setCollided this False)
        Control.Monad.void (CollisionHelper.setOwnerLayerInterface ((jget (this).collisionHelper)) sourceLayerInterface)
        pure ()


isCollision :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision object_ a1 a2 = jmethod object_ "isCollision" (\() -> (isCollision_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1 a2

isCollision_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision_super object_ a1 a2 = (isCollision_impl (javaCast object_ :: CollidableWeaponBehavior)) a1 a2

isCollision_impl :: CollidableWeaponBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (Bool)
isCollision_impl this ownerLayer collisionLayer = do
    javaCatchReturn $ do
        (CollisionHelper.isCollidable ((jget (this).collisionHelper)) collisionLayer) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            when ((jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (0)) /= (jindex ((jio (CollidableCompositeLayer.getGroupInterface collisionLayer))) (0))) $ do
                javaReturn =<< (CollidableDestroyableDamageableBehavior.isCollision_super this.base ownerLayer collisionLayer)
        jpure (False)


-- throws Exception
collide :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide object_ a1 a2 = jmethod object_ "collide" (\() -> (collide_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1 a2

collide_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide_super object_ a1 a2 = (collide_impl (javaCast object_ :: CollidableWeaponBehavior)) a1 a2

collide_impl :: CollidableWeaponBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableCompositeLayer.CollidableCompositeLayer -> IO (())
collide_impl this ownerLayer collisionLayer = do
        Control.Monad.void (CollidableDestroyableDamageableBehavior.collide_super this.base ownerLayer collisionLayer)
        jset (this).collided (True)
        pure ()


isCollisionInterface :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface object_ a1 a2 = jmethod object_ "isCollisionInterface" (\() -> (isCollisionInterface_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1 a2

isCollisionInterface_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface_super object_ a1 a2 = (isCollisionInterface_impl (javaCast object_ :: CollidableWeaponBehavior)) a1 a2

isCollisionInterface_impl :: CollidableWeaponBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (Bool)
isCollisionInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
    javaCatchReturn $ do
        (CollisionHelper.isCollidable ((jget (this).collisionHelper)) (javaCast collidableInterfaceCompositeInterface :: CollidableCompositeLayer.CollidableCompositeLayer)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            layerInterface <- jpure ((javaCast collidableInterfaceCompositeInterface :: AllBinaryLayer.AllBinaryLayer))
            when ((jindex ((jio (CollidableCompositeLayer.getGroupInterface ownerLayer))) (0)) /= (jindex ((jio (AllBinaryLayer.getGroupInterface layerInterface))) (0))) $ do
                (LayerCollisionUtil.isCollision ((jget (JavaFieldOf.jfieldOf @"layerCollisionUtil" (this)))) (javaCast ownerLayer) layerInterface) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                    javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
collideInterface :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface object_ a1 a2 = jmethod object_ "collideInterface" (\() -> (collideInterface_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1 a2

collideInterface_super :: (JavaObjectClass this_) => this_ -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface_super object_ a1 a2 = (collideInterface_impl (javaCast object_ :: CollidableWeaponBehavior)) a1 a2

collideInterface_impl :: CollidableWeaponBehavior -> CollidableCompositeLayer.CollidableCompositeLayer -> CollidableInterfaceCompositeInterface.CollidableInterfaceCompositeInterface -> IO (())
collideInterface_impl this ownerLayer collidableInterfaceCompositeInterface = do
        ownerDamageableInterface <- jpure ((javaCast ownerLayer :: DamageableInterface.DamageableInterface))
        damageableInterface <- jpure ((javaCast collidableInterfaceCompositeInterface :: DamageableInterface.DamageableInterface))
        Control.Monad.void (DamageUtil.process ((jget (JavaFieldOf.jfieldOf @"damageUtil" (this)))) ownerDamageableInterface damageableInterface)
        jset (this).collided (True)
        pure ()


getCollisionTypeWith :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (CollisionType.CollisionType)
getCollisionTypeWith object_ a1 = jmethod object_ "getCollisionTypeWith" (\() -> (getCollisionTypeWith_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1

getCollisionTypeWith_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (CollisionType.CollisionType)
getCollisionTypeWith_super object_ a1 = (getCollisionTypeWith_impl (javaCast object_ :: CollidableWeaponBehavior)) a1

getCollisionTypeWith_impl :: CollidableWeaponBehavior -> AllBinaryLayer.AllBinaryLayer -> IO (CollisionType.CollisionType)
getCollisionTypeWith_impl this layerInterface = do
        jpure ((jget ((jio (CollisionTypeFactory.getInstance))).cOLLISION))


isCollided :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCollided object_ = jmethod object_ "isCollided" (\() -> (isCollided_impl (javaCast object_ :: CollidableWeaponBehavior))) ()

isCollided_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCollided_super object_ = (isCollided_impl (javaCast object_ :: CollidableWeaponBehavior))

isCollided_impl :: CollidableWeaponBehavior -> IO (Bool)
isCollided_impl this = do
        jpure ((jget (this).collided))


setCollided :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setCollided object_ a1 = jmethod object_ "setCollided" (\() -> (setCollided_impl (javaCast object_ :: CollidableWeaponBehavior))) () a1

setCollided_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setCollided_super object_ a1 = (setCollided_impl (javaCast object_ :: CollidableWeaponBehavior)) a1

setCollided_impl :: CollidableWeaponBehavior -> Bool -> IO (())
setCollided_impl this collided = do
        jset (this).collided (collided)
        pure ()



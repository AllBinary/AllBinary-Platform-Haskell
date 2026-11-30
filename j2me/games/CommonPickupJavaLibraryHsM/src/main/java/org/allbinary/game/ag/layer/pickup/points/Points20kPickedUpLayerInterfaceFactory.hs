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
-- package org.allbinary.game.ag.layer.pickup.points
module Points20kPickedUpLayerInterfaceFactory (module Points20kPickedUpLayerInterfaceFactory, module PickedUpLayerInterfaceFactory) where

import PickedUpLayerInterfaceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, init, init_super, init_impl, getTotal, getTotal_super, getTotal_impl, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, pickedUpLayerInterfaceFactoryInterface, pool)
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
import qualified PointsLayerCircularStaticPool -- same package or java.lang
import qualified PointsLayerFactory -- same package or java.lang
import qualified PointsResources -- same package or java.lang
import qualified AnimationInterfaceFactoryInterface -- same package or java.lang
import qualified FeaturedAnimationInterfaceFactoryInterfaceFactory -- org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
import qualified GameConfigurationUtil -- org.allbinary.game.configuration.GameConfigurationUtil
import qualified CountedPickedUpLayerInterfaceFactory -- org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
import qualified IconLayerFactory -- org.allbinary.game.layer.pickup.IconLayerFactory
import qualified PickedUpLayerInterfaceFactory -- org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory
import qualified PickedUpLayerInterfaceFactoryInterface -- org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
import qualified PickedUpLayerTypeFactory -- org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
import qualified PickupProcessorInterface -- org.allbinary.game.layer.pickup.PickupProcessorInterface
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer

default (Int, Int64, Double)

-- implements PickupProcessorInterface
data Points20kPickedUpLayerInterfaceFactory = Points20kPickedUpLayerInterfaceFactory
    { header_ :: JavaHeader
    , base :: PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory
    , pool :: IORef (PointsLayerCircularStaticPool.PointsLayerCircularStaticPool)
    }

instance JavaNull Points20kPickedUpLayerInterfaceFactory where
    javaNull = javaNullRecord "Points20kPickedUpLayerInterfaceFactory"

instance JavaEquals Points20kPickedUpLayerInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Points20kPickedUpLayerInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass Points20kPickedUpLayerInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.layer.pickup.points.Points20kPickedUpLayerInterfaceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PickedUpLayerInterfaceFactory.PickedUpLayerInterfaceFactory) a => JavaFieldOf.JFieldOf n Points20kPickedUpLayerInterfaceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (PointsLayerCircularStaticPool.PointsLayerCircularStaticPool)) => JavaFieldOf.JFieldOf "pool" Points20kPickedUpLayerInterfaceFactory a where
    jfieldOf object = object.pool

pickedUpLayerInterfaceFactoryInterface :: IORef (PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface)
{-# NOINLINE pickedUpLayerInterfaceFactoryInterface #-}
pickedUpLayerInterfaceFactoryInterface = unsafePerformIO (newIORef ((javaCast CountedPickedUpLayerInterfaceFactory.nULL_COUNTED_PICKUP_LAYER_FACTORY :: PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface)))

newRecord_ :: IO Points20kPickedUpLayerInterfaceFactory
newRecord_ = do
    base <- PickedUpLayerInterfaceFactory.newRecord_
    let header_ = base.header_
    pool <- newIORef javaNull
    let this = Points20kPickedUpLayerInterfaceFactory header_ base pool
    jregisterLevel header_ this
    PickupProcessorInterface.registerInterface_ header_
    jregisterMethod header_ "getTotal" (\() -> getTotal_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: Points20kPickedUpLayerInterfaceFactory -> IO ()
initFields_ this = do
    jset this.pool =<< (PointsLayerCircularStaticPool.new_2 (javaCast (jio (PointsLayerFactory.new_1 ((jio (GameConfigurationUtil.getCompetitionValue ((jio (GameConfigurationUtil.getInstance))))) * 20000)))) 1)
    pure ()


-- throws Exception
init :: IO (())
init = do
        assignedValue <- (fmap (\value_ -> javaCast value_ :: PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface) (new_))
        jset Points20kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface (assignedValue)
        pure ()

new_ :: IO Points20kPickedUpLayerInterfaceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Points20kPickedUpLayerInterfaceFactory -> IO ()
init_ this = do
        PickedUpLayerInterfaceFactory.init_3 this.base (jget ((jio (PickedUpLayerTypeFactory.getInstance))).pOINTS) (jio (IconLayerFactory.getInstance (jio (AnimationInterfaceFactoryInterface.getInstance ((jio (FeaturedAnimationInterfaceFactoryInterfaceFactory.get ((jio (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))) (jget ((jio (PointsResources.getInstance))).rESOURCE_2)))) 0)) 10 10)) (jio (AnimationInterfaceFactoryInterface.getInstance ((jio (FeaturedAnimationInterfaceFactoryInterfaceFactory.get ((jio (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))) (jget ((jio (PointsResources.getInstance))).rESOURCE_2)))) 0))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getTotal :: (JavaObjectClass this_) => this_ -> IO (Int)
getTotal object_ = jmethod object_ "getTotal" (\() -> (getTotal_impl (javaCast object_ :: Points20kPickedUpLayerInterfaceFactory))) ()

getTotal_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getTotal_super object_ = (getTotal_impl (javaCast object_ :: Points20kPickedUpLayerInterfaceFactory))

getTotal_impl :: Points20kPickedUpLayerInterfaceFactory -> IO (Int)
getTotal_impl this = do
        jpure (1)


getInstance :: IO (PickedUpLayerInterfaceFactoryInterface.PickedUpLayerInterfaceFactoryInterface)
getInstance = do
        jpure ((jget Points20kPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface))


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
process object_ a1 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: Points20kPickedUpLayerInterfaceFactory))) () a1

process_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
process_super object_ a1 = (process_impl (javaCast object_ :: Points20kPickedUpLayerInterfaceFactory)) a1

process_impl :: Points20kPickedUpLayerInterfaceFactory -> AllBinaryLayer.AllBinaryLayer -> IO (())
process_impl this sourceLayerInterface = do
        Control.Monad.void (PointsLayerCircularStaticPool.visit ((jget (this).pool)) sourceLayerInterface)
        pure ()



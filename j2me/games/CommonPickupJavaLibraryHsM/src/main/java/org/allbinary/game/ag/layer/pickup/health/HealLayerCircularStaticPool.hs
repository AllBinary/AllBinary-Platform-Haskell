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
-- package org.allbinary.game.ag.layer.pickup.health
module HealLayerCircularStaticPool (module HealLayerCircularStaticPool, module AllBinaryLayerCircularPool) where

import AllBinaryLayerCircularPool hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, visit, visit_super, visit_impl)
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
import qualified HealLayer -- same package or java.lang
import qualified HealthInterface -- org.allbinary.game.health.HealthInterface
import qualified HealthInterfaceCompositeInterface -- org.allbinary.game.health.HealthInterfaceCompositeInterface
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerCircularPool -- org.allbinary.layer.AllBinaryLayerCircularPool
import qualified AllBinaryLayerFactoryInterface -- org.allbinary.layer.AllBinaryLayerFactoryInterface

default (Int, Int64, Double)

data HealLayerCircularStaticPool = HealLayerCircularStaticPool
    { header_ :: JavaHeader
    , base :: AllBinaryLayerCircularPool.AllBinaryLayerCircularPool
    }

instance JavaNull HealLayerCircularStaticPool where
    javaNull = javaNullRecord "HealLayerCircularStaticPool"

instance JavaEquals HealLayerCircularStaticPool where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HealLayerCircularStaticPool where
    (==) = jrecordEquals

instance JavaObjectClass HealLayerCircularStaticPool where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.layer.pickup.health.HealLayerCircularStaticPool"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinaryLayerCircularPool.AllBinaryLayerCircularPool) a => JavaFieldOf.JFieldOf n HealLayerCircularStaticPool a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO HealLayerCircularStaticPool
newRecord_ = do
    base <- AllBinaryLayerCircularPool.newRecord_
    let header_ = base.header_
    let this = HealLayerCircularStaticPool header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    pure this

initFields_ :: HealLayerCircularStaticPool -> IO ()
initFields_ this = do
    pure ()

new_2 :: AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface -> Int -> IO HealLayerCircularStaticPool
new_2 allbinaryLayerFactoryInterface total = do
    this <- newRecord_
    init_2 this allbinaryLayerFactoryInterface total
    pure this

init_2 :: HealLayerCircularStaticPool -> AllBinaryLayerFactoryInterface.AllBinaryLayerFactoryInterface -> Int -> IO ()
init_2 this allbinaryLayerFactoryInterface total = do
        AllBinaryLayerCircularPool.init_ this.base
        initFields_ this
        Control.Monad.void (AllBinaryLayerCircularPool.initAllBinaryLayerCircularPool_super this.base allbinaryLayerFactoryInterface total)
        pure ()


-- throws Exception
visit :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
visit object_ a1 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: HealLayerCircularStaticPool))) () a1

visit_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (())
visit_super object_ a1 = (visit_impl (javaCast object_ :: HealLayerCircularStaticPool)) a1

visit_impl :: HealLayerCircularStaticPool -> AllBinaryLayer.AllBinaryLayer -> IO (())
visit_impl this sourceLayerInterface = do
        healLayer <- jpure ((javaCast (jio (AllBinaryLayerCircularPool.getNextInstance this)) :: HealLayer.HealLayer))
        healthInterfaceCompositeInterface <- jpure ((javaCast sourceLayerInterface :: HealthInterfaceCompositeInterface.HealthInterfaceCompositeInterface))
        healthInterface <- (fmap (\value_ -> javaCast value_ :: HealthInterface.HealthInterface) (HealthInterfaceCompositeInterface.getHealthInterface healthInterfaceCompositeInterface))
        Control.Monad.void (HealLayer.visit healLayer healthInterface)
        pure ()



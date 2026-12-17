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
-- package org.allbinary.game.ag.ai.scroller
module FlockingAI (module FlockingAI, module BasicAI) where

import BasicAI hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, processAI, processAI_super, processAI_impl, getXYDistance, getXYDistance_super, getXYDistance_impl, allowedDistance)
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
import qualified BasePatrolAI -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified BasicAI -- org.allbinary.game.ai.BasicAI
import qualified BasicGroupFactory -- org.allbinary.game.identification.BasicGroupFactory
import qualified GameInput -- org.allbinary.game.input.GameInput
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified WeaponLayer -- org.allbinary.game.layer.weapon.WeaponLayer
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified MathUtil -- org.allbinary.logic.math.MathUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data FlockingAI = FlockingAI
    { header_ :: JavaHeader
    , base :: BasicAI.BasicAI
    , allowedDistance :: IORef (Int)
    }

instance JavaNull FlockingAI where
    javaNull = javaNullRecord "FlockingAI"

instance JavaEquals FlockingAI where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FlockingAI where
    (==) = jrecordEquals

instance JavaObjectClass FlockingAI where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.ai.scroller.FlockingAI"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicAI.BasicAI) a => JavaFieldOf.JFieldOf n FlockingAI a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "allowedDistance" FlockingAI a where
    jfieldOf object = object.allowedDistance

newRecord_ :: IO FlockingAI
newRecord_ = do
    base <- BasicAI.newRecord_
    let header_ = base.header_
    allowedDistance <- newIORef 0
    let this = FlockingAI header_ base allowedDistance
    jregisterLevel header_ this
    jregisterMethod header_ "processAI" (\() -> processAI_impl this)
    jregisterMethod header_ "getXYDistance" (\() -> getXYDistance_impl this)
    pure this

initFields_ :: FlockingAI -> IO ()
initFields_ this = do
    pure ()

new_3 :: ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO FlockingAI
new_3 hashtable ownerLayerInterface gameInput = do
    this <- newRecord_
    init_3 this hashtable ownerLayerInterface gameInput
    pure this

init_3 :: FlockingAI -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO ()
init_3 this hashtable ownerLayerInterface gameInput = do
        BasicAI.init_2 this.base (ownerLayerInterface) (gameInput)
        initFields_ this
        pure () -- super(...) is in the record above
        allowedDistance <- jpure ((javaCast (jio (ABHashtable.get hashtable (BasePatrolAI.mAX_DISTANCE))) :: Int))
        jset (this).allowedDistance (allowedDistance)
        pure ()


-- throws Exception
processAI :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI object_ a1 = jmethod object_ "processAI" (\() -> (processAI_impl (javaCast object_ :: FlockingAI))) () a1

processAI_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_super object_ a1 = (processAI_impl (javaCast object_ :: FlockingAI)) a1

processAI_impl :: FlockingAI -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_impl this allBinaryLayerManager = do
        maxDistance <- newIORef =<< jpure (0 :: Int)
        farAllbinaryLayer <- newIORef =<< jpure (AllBinaryLayer.nULL_ALLBINARY_LAYER)
        groupLayerManagerListener <- (GroupLayerManagerListener.getInstance)
        list <- (GroupLayerManagerListener.getList groupLayerManagerListener (jget ((jio (BasicGroupFactory.getInstance))).eNEMY))
        size <- (BasicArrayList.size list)
        allBinaryLayer <- newIORef =<< jpure (javaNull)
        ownerLayerInterface <- newIORef =<< jpure (javaNull)
        Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset allBinaryLayer ((javaCast (jio (BasicArrayList.get list index)) :: AllBinaryLayer.AllBinaryLayer))
            (AllBinaryLayer.getType ((jget allBinaryLayer))) >>= \javaGuardValue_ -> when (javaGuardValue_ /= (jio (WeaponLayer.getStaticType))) $ do
                distance <- (FlockingAI.getXYDistance this (jget allBinaryLayer))
                when (distance > (jget maxDistance)) $ do
                    jset maxDistance (distance)
                    jset farAllbinaryLayer ((jget allBinaryLayer))
                    when (distance > (jget (this).allowedDistance)) $ do
                        throwIO JavaBreak
        readIORef maxDistance >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget (this).allowedDistance)) $ do
            readIORef farAllbinaryLayer >>= \javaGuardValue_ -> when (javaGuardValue_ /= AllBinaryLayer.nULL_ALLBINARY_LAYER) $ do
                assignedValue <- (BasicAI.getOwnerLayerInterface this)
                jset ownerLayerInterface (assignedValue)
                (AllBinaryLayer.getXP ((jget farAllbinaryLayer))) >>= \javaGuardValue_ -> if (javaGuardValue_ < (jio (AllBinaryLayer.getXP ((jget ownerLayerInterface))))) then do
                    Control.Monad.void (BasicAI.processKeyAI this (Canvas.lEFT))
                else (AllBinaryLayer.getXP ((jget farAllbinaryLayer))) >>= \javaGuardValue_ -> if (javaGuardValue_ > (jio (AllBinaryLayer.getXP ((jget ownerLayerInterface))))) then do
                    Control.Monad.void (BasicAI.processKeyAI this (Canvas.rIGHT))
                else (AllBinaryLayer.getYP ((jget farAllbinaryLayer))) >>= \javaGuardValue_ -> if (javaGuardValue_ > (jio (AllBinaryLayer.getYP ((jget ownerLayerInterface))))) then do
                    Control.Monad.void (BasicAI.processKeyAI this (Canvas.uP))
                else (AllBinaryLayer.getYP ((jget farAllbinaryLayer))) >>= \javaGuardValue_ -> when (javaGuardValue_ < (jio (AllBinaryLayer.getYP ((jget ownerLayerInterface))))) $ do
                    Control.Monad.void (BasicAI.processKeyAI this (Canvas.dOWN))
        pure ()


getXYDistance :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (Int)
getXYDistance object_ a1 = jmethod object_ "getXYDistance" (\() -> (getXYDistance_impl (javaCast object_ :: FlockingAI))) () a1

getXYDistance_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayer.AllBinaryLayer -> IO (Int)
getXYDistance_super object_ a1 = (getXYDistance_impl (javaCast object_ :: FlockingAI)) a1

getXYDistance_impl :: FlockingAI -> AllBinaryLayer.AllBinaryLayer -> IO (Int)
getXYDistance_impl this allBinaryLayer = do
        ownerLayerInterface <- (BasicAI.getOwnerLayerInterface this)
        xTotalDistance <- jpure (((((jio (AllBinaryLayer.getXP allBinaryLayer)) + (jio (AllBinaryLayer.getHalfWidth allBinaryLayer)))) - (((jio (AllBinaryLayer.getXP ownerLayerInterface)) + (jio (AllBinaryLayer.getHalfWidth ownerLayerInterface))))))
        yTotalDistance <- jpure (((((jio (AllBinaryLayer.getYP allBinaryLayer)) + (jio (AllBinaryLayer.getHalfHeight allBinaryLayer)))) - (((jio (AllBinaryLayer.getYP ownerLayerInterface)) + (jio (AllBinaryLayer.getHalfHeight ownerLayerInterface))))))
        mathUtil <- (MathUtil.getInstance)
        totalDistance <- jpure (((jio (MathUtil.abs mathUtil xTotalDistance)) + (jio (MathUtil.abs mathUtil yTotalDistance))))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (totalDistance) :: Int32) :: Int))



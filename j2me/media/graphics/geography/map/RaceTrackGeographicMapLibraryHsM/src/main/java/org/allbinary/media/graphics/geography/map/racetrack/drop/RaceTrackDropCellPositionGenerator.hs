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
-- package org.allbinary.media.graphics.geography.map.racetrack.drop
module RaceTrackDropCellPositionGenerator (module RaceTrackDropCellPositionGenerator, module BaseDropCellPositionGenerator) where

import BaseDropCellPositionGenerator hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, isDropAllowedAt, isDropAllowedAt_super, isDropAllowedAt_impl, update, update_super, update_impl, processTick, processTick_super, processTick_impl, drop, drop_super, drop_impl, list, timeDelayHelper, sTRAIGHTAWAY, raceTrackGeographicMap, raceTrackGeographicMapCellTypeFactory, basicArrayListUtil)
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
import qualified GameTickTimeDelayHelper -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellHistory -- org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellTypeFactory -- org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import qualified BaseDropCellPositionGenerator -- org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator
import qualified BaseRaceTrackGeographicMap -- org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
import qualified NullRaceTrackGeographicMap -- org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap
import qualified RaceTrackGeographicMapCellType -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
import qualified RaceTrackGeographicMapCellTypeFactory -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory
import qualified RaceTrackGeographicMapInterface -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface
import qualified RaceTrackRoadsGeographicMapCellHistoryFactory -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data RaceTrackDropCellPositionGenerator = RaceTrackDropCellPositionGenerator
    { header_ :: JavaHeader
    , base :: BaseDropCellPositionGenerator.BaseDropCellPositionGenerator
    , list :: IORef (BasicArrayList.BasicArrayList)
    , timeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , sTRAIGHTAWAY :: IORef (Int)
    , raceTrackGeographicMap :: IORef (RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface)
    , raceTrackGeographicMapCellTypeFactory :: IORef (GeographicMapCellTypeFactory.GeographicMapCellTypeFactory)
    , basicArrayListUtil :: IORef (BasicArrayListUtil.BasicArrayListUtil)
    }

instance JavaNull RaceTrackDropCellPositionGenerator where
    javaNull = javaNullRecord "RaceTrackDropCellPositionGenerator"

instance JavaEquals RaceTrackDropCellPositionGenerator where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RaceTrackDropCellPositionGenerator where
    (==) = jrecordEquals

instance JavaObjectClass RaceTrackDropCellPositionGenerator where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseDropCellPositionGenerator.BaseDropCellPositionGenerator) a => JavaFieldOf.JFieldOf n RaceTrackDropCellPositionGenerator a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "list" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.list

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "timeDelayHelper" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.timeDelayHelper

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "sTRAIGHTAWAY" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.sTRAIGHTAWAY

instance (a ~ (RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface)) => JavaFieldOf.JFieldOf "raceTrackGeographicMap" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.raceTrackGeographicMap

instance (a ~ (GeographicMapCellTypeFactory.GeographicMapCellTypeFactory)) => JavaFieldOf.JFieldOf "raceTrackGeographicMapCellTypeFactory" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.raceTrackGeographicMapCellTypeFactory

instance (a ~ (BasicArrayListUtil.BasicArrayListUtil)) => JavaFieldOf.JFieldOf "basicArrayListUtil" RaceTrackDropCellPositionGenerator a where
    jfieldOf object = object.basicArrayListUtil

newRecord_ :: IO RaceTrackDropCellPositionGenerator
newRecord_ = do
    base <- BaseDropCellPositionGenerator.newRecord_
    let header_ = base.header_
    list <- newIORef javaNull
    timeDelayHelper <- newIORef javaNull
    sTRAIGHTAWAY <- newIORef 0
    raceTrackGeographicMap <- newIORef javaNull
    raceTrackGeographicMapCellTypeFactory <- newIORef javaNull
    basicArrayListUtil <- newIORef javaNull
    let this = RaceTrackDropCellPositionGenerator header_ base list timeDelayHelper sTRAIGHTAWAY raceTrackGeographicMap raceTrackGeographicMapCellTypeFactory basicArrayListUtil
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "isDropAllowedAt" (\() -> isDropAllowedAt_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "processTick" (\() -> processTick_impl this)
    jregisterMethod header_ "drop" (\() -> drop_impl this)
    pure this

initFields_ :: RaceTrackDropCellPositionGenerator -> IO ()
initFields_ this = do
    jset this.list =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    jset this.sTRAIGHTAWAY (4)
    jset this.raceTrackGeographicMap ((javaCast NullRaceTrackGeographicMap.nULL_RACE_TRACK_GEOGRAPHIC_MAP :: RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface))
    jset this.raceTrackGeographicMapCellTypeFactory =<< (GeographicMapCellTypeFactory.getInstance)
    jset this.basicArrayListUtil =<< (BasicArrayListUtil.getInstance)
    pure ()

new_ :: IO RaceTrackDropCellPositionGenerator
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: RaceTrackDropCellPositionGenerator -> IO ()
init_ this = do
        BaseDropCellPositionGenerator.init_ this.base
        initFields_ this
        assignedValue <- (TimeDelayHelper.new_1 10000)
        jset (this).timeDelayHelper (assignedValue)
        pure ()


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))

init_impl :: RaceTrackDropCellPositionGenerator -> IO (())
init_impl this = do
        Control.Monad.void (BasicArrayList.clear ((jget (this).list)))
        pure ()


-- throws Exception
isDropAllowedAt :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
isDropAllowedAt object_ a1 = jmethod object_ "isDropAllowedAt" (\() -> (isDropAllowedAt_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))) () a1

isDropAllowedAt_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
isDropAllowedAt_super object_ a1 = (isDropAllowedAt_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator)) a1

isDropAllowedAt_impl :: RaceTrackDropCellPositionGenerator -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (Bool)
isDropAllowedAt_impl this geographicMapCellPosition = do
    javaCatchReturn $ do
        raceTrackGeographicMapCellType <- jpure ((javaCast (jio (RaceTrackGeographicMapInterface.getCellTypeAt ((jget (this).raceTrackGeographicMap)) geographicMapCellPosition)) :: RaceTrackGeographicMapCellType.RaceTrackGeographicMapCellType))
        raceTrackGeographicMapCellTypeFactory <- jpure ((javaCast (jget (this).raceTrackGeographicMapCellTypeFactory) :: RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory))
        when ((raceTrackGeographicMapCellType == (jget (raceTrackGeographicMapCellTypeFactory).hORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (raceTrackGeographicMapCellType == (jget (raceTrackGeographicMapCellTypeFactory).vERTICAL_STRAIGHT_ROAD_CELL_TYPE))) $ do
            javaReturn (True :: Bool)
        jpure (False)


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> BasicGeographicMap.BasicGeographicMap -> IO (())
update object_ a1 a2 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))) () a1 a2

update_super :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> BasicGeographicMap.BasicGeographicMap -> IO (())
update_super object_ a1 a2 = (update_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator)) a1 a2

update_impl :: RaceTrackDropCellPositionGenerator -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> BasicGeographicMap.BasicGeographicMap -> IO (())
update_impl this allBinaryGameLayerManager geographicMapInterface = do
        Control.Monad.void (RaceTrackDropCellPositionGenerator.init this)
        baseRaceTrackGeographicMap <- jpure ((javaCast geographicMapInterface :: BaseRaceTrackGeographicMap.BaseRaceTrackGeographicMap))
        jset (this).raceTrackGeographicMap ((javaCast baseRaceTrackGeographicMap :: RaceTrackGeographicMapInterface.RaceTrackGeographicMapInterface))
        jset (this).raceTrackGeographicMapCellTypeFactory ((javaCast (javaCast (jio (BaseRaceTrackGeographicMap.getGeographicMapCellTypeFactory baseRaceTrackGeographicMap)) :: RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory) :: GeographicMapCellTypeFactory.GeographicMapCellTypeFactory))
        roadGeographicMapCellHistory <- (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance)
        trackedList <- (GeographicMapCellHistory.getTracked roadGeographicMapCellHistory)
        geographicMapCellPosition <- newIORef =<< jpure (javaNull)
        lastIndex <- jpure (((jio (BasicArrayList.size trackedList)) - 1))
        total <- newIORef =<< jpure (0 :: Int)
        ahead <- newIORef =<< jpure (0 :: Int)
        forM_ [lastIndex, lastIndex + (-1) .. 0 + 1] $ \index -> javaIteration (pure ()) $ do
            jset geographicMapCellPosition ((javaCast (jio (BasicArrayList.get trackedList index)) :: GeographicMapCellPosition.GeographicMapCellPosition))
            jset total (0)
            jset ahead (index)
            Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> (RaceTrackDropCellPositionGenerator.isDropAllowedAt this (javaCast (jio (BasicArrayList.get trackedList (jget ahead))) :: GeographicMapCellPosition.GeographicMapCellPosition)) >>= \javaGuardValue_ -> when javaGuardValue_ $ javaIteration (loop) $ do
                jset total ((jget total) + 1)
                readIORef total >>= \javaGuardValue_ -> when (javaGuardValue_ > (jget (this).sTRAIGHTAWAY)) $ do
                    Control.Monad.void (BasicArrayList.add ((jget (this).list)) (jget geographicMapCellPosition))
                    throwIO JavaBreak
                jset ahead ((jget ahead) + 1)
                readIORef ahead >>= \javaGuardValue_ -> when (javaGuardValue_ > lastIndex) $ do
                    throwIO JavaBreak
        size <- (BasicArrayList.size ((jget (this).list)))
        forM_ [(size - 1), (size - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (RaceTrackDropCellPositionGenerator.drop this (javaCast allBinaryGameLayerManager) index)
        pure ()


-- throws Exception
processTick :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick object_ a1 = jmethod object_ "processTick" (\() -> (processTick_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))) () a1

processTick_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick_super object_ a1 = (processTick_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator)) a1

processTick_impl :: RaceTrackDropCellPositionGenerator -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processTick_impl this allBinaryLayerManager = do
        (TimeDelayHelper.isTime ((jget (this).timeDelayHelper)) (jget ((jio (GameTickTimeDelayHelperFactory.getInstance))).startTime)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            index <- (BasicArrayListUtil.getRandomIndex ((jget (this).basicArrayListUtil)) (jget (this).list))
            Control.Monad.void (RaceTrackDropCellPositionGenerator.drop this allBinaryLayerManager index)
        pure ()


-- throws Exception
drop :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> Int -> IO (())
drop object_ a1 a2 = jmethod object_ "drop" (\() -> (drop_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator))) () a1 a2

drop_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> Int -> IO (())
drop_super object_ a1 a2 = (drop_impl (javaCast object_ :: RaceTrackDropCellPositionGenerator)) a1 a2

drop_impl :: RaceTrackDropCellPositionGenerator -> AllBinaryLayerManager.AllBinaryLayerManager -> Int -> IO (())
drop_impl this allBinaryLayerManager index = do
        javaThrow ((JavaException "Exception" (jget ((jio (CommonStrings.getInstance))).nOT_IMPLEMENTED)))
        pure ()



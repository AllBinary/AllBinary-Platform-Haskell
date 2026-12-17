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
-- package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackGeographicMapCellPositionFactoryInitVisitor where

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
import qualified BasePathFindingInfoFactory -- same package or java.lang
import qualified RaceTrackRoadsGeographicMapCellHistoryFactory -- same package or java.lang
import qualified GeographicMapCellPositionFactoryInterface -- same package or java.lang
import qualified GeographicMapCellHistory -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellTypeFactory -- org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import qualified PathFindingInfo -- org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
import qualified PathFindingNode -- org.allbinary.media.graphics.geography.pathfinding.PathFindingNode
import qualified GeographicMapCellPositionFactoryInitVisitorInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface
import qualified CommonSeps -- org.allbinary.string.CommonSeps

default (Int, Int64, Double)

-- implements GeographicMapCellPositionFactoryInitVisitorInterface
data RaceTrackGeographicMapCellPositionFactoryInitVisitor = RaceTrackGeographicMapCellPositionFactoryInitVisitor
    { header_ :: JavaHeader
    , jouter :: IORef (BasePathFindingInfoFactory.BasePathFindingInfoFactory)
    , startLineId :: IORef (Int)
    , finishLineId :: IORef (Int)
    , pathFindingInfoFactory :: IORef (BasePathFindingInfoFactory.BasePathFindingInfoFactory)
    , geographicMapInterface :: IORef (BasicGeographicMap.BasicGeographicMap)
    , pathFindingInfo :: IORef (PathFindingInfo.PathFindingInfo)
    , mapArray :: IORef (JavaArray (JavaArray (Int)))
    }

instance JavaNull RaceTrackGeographicMapCellPositionFactoryInitVisitor where
    javaNull = javaNullRecord "RaceTrackGeographicMapCellPositionFactoryInitVisitor"

instance JavaEquals RaceTrackGeographicMapCellPositionFactoryInitVisitor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RaceTrackGeographicMapCellPositionFactoryInitVisitor where
    (==) = jrecordEquals

instance JavaObjectClass RaceTrackGeographicMapCellPositionFactoryInitVisitor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellPositionFactoryInitVisitor"

instance (a ~ (BasePathFindingInfoFactory.BasePathFindingInfoFactory)) => JavaFieldOf.JFieldOf "jouter" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.jouter

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "startLineId" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.startLineId

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "finishLineId" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.finishLineId

instance (a ~ (BasePathFindingInfoFactory.BasePathFindingInfoFactory)) => JavaFieldOf.JFieldOf "pathFindingInfoFactory" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.pathFindingInfoFactory

instance (a ~ (BasicGeographicMap.BasicGeographicMap)) => JavaFieldOf.JFieldOf "geographicMapInterface" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.geographicMapInterface

instance (a ~ (PathFindingInfo.PathFindingInfo)) => JavaFieldOf.JFieldOf "pathFindingInfo" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.pathFindingInfo

instance (a ~ (JavaArray (JavaArray (Int)))) => JavaFieldOf.JFieldOf "mapArray" RaceTrackGeographicMapCellPositionFactoryInitVisitor a where
    jfieldOf object = object.mapArray

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO RaceTrackGeographicMapCellPositionFactoryInitVisitor
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    startLineId <- newIORef 0
    finishLineId <- newIORef 0
    pathFindingInfoFactory <- newIORef javaNull
    geographicMapInterface <- newIORef javaNull
    pathFindingInfo <- newIORef javaNull
    mapArray <- newIORef javaNull
    let this = RaceTrackGeographicMapCellPositionFactoryInitVisitor header_ jouter startLineId finishLineId pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray
    jregisterLevel header_ this
    GeographicMapCellPositionFactoryInitVisitorInterface.registerInterface_ header_
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    pure this

initFields_ :: RaceTrackGeographicMapCellPositionFactoryInitVisitor -> IO ()
initFields_ this = do
    pure ()

new_5 :: BasePathFindingInfoFactory.BasePathFindingInfoFactory -> BasePathFindingInfoFactory.BasePathFindingInfoFactory -> BasicGeographicMap.BasicGeographicMap -> PathFindingInfo.PathFindingInfo -> JavaArray (JavaArray (Int)) -> IO RaceTrackGeographicMapCellPositionFactoryInitVisitor
new_5 jouter pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray = do
    this <- newRecord_
    init_5 this jouter pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray
    pure this

init_5 :: RaceTrackGeographicMapCellPositionFactoryInitVisitor -> BasePathFindingInfoFactory.BasePathFindingInfoFactory -> BasePathFindingInfoFactory.BasePathFindingInfoFactory -> BasicGeographicMap.BasicGeographicMap -> PathFindingInfo.PathFindingInfo -> JavaArray (JavaArray (Int)) -> IO ()
init_5 this jouter pathFindingInfoFactory geographicMapInterface pathFindingInfo mapArray = do
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).pathFindingInfoFactory (pathFindingInfoFactory)
        jset (this).geographicMapInterface (geographicMapInterface)
        jset (this).pathFindingInfo (pathFindingInfo)
        jset (this).mapArray (mapArray)
        raceTrackGeographicMapCellTypeFactory <- (BasicGeographicMap.getGeographicMapCellTypeFactory geographicMapInterface)
        assignedValue <- (GeographicMapCellTypeFactory.getStartType raceTrackGeographicMapCellTypeFactory)
        jset (this).startLineId (assignedValue)
        assignedValue <- (GeographicMapCellTypeFactory.getEndType raceTrackGeographicMapCellTypeFactory)
        jset (this).finishLineId (assignedValue)
        pure ()


-- throws Exception
visit :: (JavaObjectClass this_) => this_ -> AllBinaryTiledLayer.AllBinaryTiledLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
visit object_ a1 a2 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: RaceTrackGeographicMapCellPositionFactoryInitVisitor))) () a1 a2

visit_super :: (JavaObjectClass this_) => this_ -> AllBinaryTiledLayer.AllBinaryTiledLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
visit_super object_ a1 a2 = (visit_impl (javaCast object_ :: RaceTrackGeographicMapCellPositionFactoryInitVisitor)) a1 a2

visit_impl :: RaceTrackGeographicMapCellPositionFactoryInitVisitor -> AllBinaryTiledLayer.AllBinaryTiledLayer -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (())
visit_impl this tiledLayer cellPosition = do
        row <- (GeographicMapCellPosition.getRow cellPosition)
        column <- (GeographicMapCellPosition.getColumn cellPosition)
        Control.Exception.handle (\(e :: JavaException) -> do
            commonSeps <- (CommonSeps.getInstance)
            Control.Monad.void (LogUtil.put ((jget ((jget (this).pathFindingInfoFactory)).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget (commonSeps).bRACKET_OPEN)))) row))) (jget (commonSeps).bRACKET_CLOSE)))) (jget (commonSeps).bRACKET_OPEN)))) column))) "] in ["))) (jlength (jget (this).mapArray))))) (jget (commonSeps).bRACKET_CLOSE)))) (jget (commonSeps).bRACKET_OPEN)))) (jlength (jindex ((jget (this).mapArray)) (0)))))) (jget (commonSeps).bRACKET_CLOSE)))))) this "visit" e)
            javaThrow (e)
            ) $ do
            cellTypeId <- jpure ((jindex ((jindex ((jget (this).mapArray)) (row))) (column)))
            geographicCellType <- (BasicGeographicMap.getCellTypeFromMapCellTypeInt ((jget (this).geographicMapInterface)) cellTypeId)
            when (geographicCellType == (jget (this).startLineId)) $ do
                Control.Monad.void (BasePathFindingInfoFactory.addStartPathFindingNode ((jget (this).pathFindingInfoFactory)) (jget (this).pathFindingInfo) cellPosition)
            when (geographicCellType == (jget (this).finishLineId)) $ do
                if (geographicCellType == (jget (this).startLineId)) then do
                    Control.Monad.void (BasePathFindingInfoFactory.addEndPathFindingNode ((jget (this).pathFindingInfoFactory)) (jget (this).pathFindingInfo) (jio (GeographicMapCellPositionFactoryInterface.getInstance ((jio (BasicGeographicMap.getGeographicMapCellPositionFactoryInterface ((jget (this).geographicMapInterface))))) (jget (this).geographicMapInterface) (jio (GeographicMapCellPosition.getColumn cellPosition)) (jio (GeographicMapCellPosition.getRow cellPosition)) (jio (AllBinaryTiledLayer.getColumns tiledLayer)) (jio (AllBinaryTiledLayer.getRows tiledLayer)) (jio (AllBinaryTiledLayer.getCellWidth tiledLayer)) (jio (AllBinaryTiledLayer.getCellHeight tiledLayer)))))
                else do
                    Control.Monad.void (BasePathFindingInfoFactory.addEndPathFindingNode ((jget (this).pathFindingInfoFactory)) (jget (this).pathFindingInfo) cellPosition)
            raceTrackGeographicMapCellTypeFactory <- (BasicGeographicMap.getGeographicMapCellTypeFactory ((jget (this).geographicMapInterface)))
            geographicMapCellTypeFactory <- (GeographicMapCellTypeFactory.getInstance)
            (GeographicMapCellTypeFactory.isPath raceTrackGeographicMapCellTypeFactory (jio (GeographicMapCellTypeFactory.get geographicMapCellTypeFactory geographicCellType))) >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (GeographicMapCellHistory.track ((jio (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance))) cellPosition)
            else do
                pure ()
        pure ()



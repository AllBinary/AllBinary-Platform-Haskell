{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer.waypoint
module MultipassNoCacheWaypoint (module MultipassNoCacheWaypoint, module WaypointBase) where

import WaypointBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setAllBinaryGameLayerManager, setAllBinaryGameLayerManager_super, setAllBinaryGameLayerManager_impl, releaseCachedPaths, releaseCachedPaths_super, releaseCachedPaths_impl, getPathFindingInfo, getPathFindingInfo_super, getPathFindingInfo_impl, getPathsList, getPathsList_super, getPathsList_impl, getEndGeographicMapCellPosition, getEndGeographicMapCellPosition_super, getEndGeographicMapCellPosition_impl, onEvent, onEvent_super, onEvent_impl, onBuildingEvent, onBuildingEvent_super, onBuildingEvent_impl, reset, reset_super, reset_impl, visit, visit_super, visit_impl, logUtil, ownerLayer)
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
import qualified LayerManager -- same package or java.lang
import qualified SimpleGeographicMap -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasePathFindingInfoFactory -- same package or java.lang
import qualified BaseRaceTrackGeographicMap -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified RTSLayerEvent -- org.allbinary.game.layer.RTSLayerEvent
import qualified BuildingEventListenerInterface -- org.allbinary.game.layer.building.event.BuildingEventListenerInterface
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified UnitWaypointBehavior -- org.allbinary.game.layer.unit.UnitWaypointBehavior
import qualified PathFindingInfoFactory -- org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified EventStrings -- org.allbinary.logic.util.event.EventStrings
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified GeographicMapCellTypeFactory -- org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified CustomMapGenerator -- org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator
import qualified RaceTrackGeographicMap -- org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
import qualified MultipassState -- org.allbinary.media.graphics.geography.pathfinding.MultipassState
import qualified PathFindingInfo -- org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
import qualified PathGenerator -- org.allbinary.media.graphics.geography.pathfinding.PathGenerator
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil
import qualified WaypointBase

default (Int, Int64, Double)

-- implements BuildingEventListenerInterface
data MultipassNoCacheWaypoint = MultipassNoCacheWaypoint
    { header_ :: JavaHeader
    , base :: WaypointBase.WaypointBase
    , logUtil :: IORef (LogUtil.LogUtil)
    , ownerLayer :: IORef (PathFindingLayerInterface.PathFindingLayerInterface)
    }

instance JavaNull MultipassNoCacheWaypoint where
    javaNull = javaNullRecord "MultipassNoCacheWaypoint"

instance JavaEquals MultipassNoCacheWaypoint where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MultipassNoCacheWaypoint where
    (==) = jrecordEquals

instance JavaObjectClass MultipassNoCacheWaypoint where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (WaypointBase.WaypointBase) a => JavaFieldOf.JFieldOf n MultipassNoCacheWaypoint a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" MultipassNoCacheWaypoint a where
    jfieldOf object = object.logUtil

instance (a ~ (PathFindingLayerInterface.PathFindingLayerInterface)) => JavaFieldOf.JFieldOf "ownerLayer" MultipassNoCacheWaypoint a where
    jfieldOf object = object.ownerLayer

newRecord_ :: IO MultipassNoCacheWaypoint
newRecord_ = do
    base <- WaypointBase.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    ownerLayer <- newIORef javaNull
    let this = MultipassNoCacheWaypoint header_ base logUtil ownerLayer
    jregisterLevel header_ this
    BuildingEventListenerInterface.registerInterface_ header_
    jregisterMethod header_ "setAllBinaryGameLayerManager" (\() -> setAllBinaryGameLayerManager_impl this)
    jregisterMethod header_ "releaseCachedPaths" (\() -> releaseCachedPaths_impl this)
    jregisterMethod header_ "getPathFindingInfo" (\() -> getPathFindingInfo_impl this)
    jregisterMethod header_ "getPathsList" (\() -> getPathsList_impl this)
    jregisterMethod header_ "getEndGeographicMapCellPosition" (\() -> getEndGeographicMapCellPosition_impl this)
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onBuildingEvent" (\() -> onBuildingEvent_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    pure this

initFields_ :: MultipassNoCacheWaypoint -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: PathFindingLayerInterface.PathFindingLayerInterface -> Sound.Sound -> IO MultipassNoCacheWaypoint
new_2 ownerLayer sound = do
    this <- newRecord_
    init_2 this ownerLayer sound
    pure this

init_2 :: MultipassNoCacheWaypoint -> PathFindingLayerInterface.PathFindingLayerInterface -> Sound.Sound -> IO ()
init_2 this ownerLayer sound = do
        WaypointBase.init_1 this.base (sound)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).ownerLayer (ownerLayer)
        pure ()


-- throws Exception
setAllBinaryGameLayerManager :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> IO (())
setAllBinaryGameLayerManager object_ a1 = jmethod object_ "setAllBinaryGameLayerManager" (\() -> (setAllBinaryGameLayerManager_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

setAllBinaryGameLayerManager_super :: (JavaObjectClass this_) => this_ -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> IO (())
setAllBinaryGameLayerManager_super object_ a1 = (setAllBinaryGameLayerManager_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

setAllBinaryGameLayerManager_impl :: MultipassNoCacheWaypoint -> AllBinaryGameLayerManager.AllBinaryGameLayerManager -> IO (())
setAllBinaryGameLayerManager_impl this allBinaryGameLayerManager = do
        Control.Monad.void (WaypointBase.setAllBinaryGameLayerManager_super this.base allBinaryGameLayerManager)
        pure ()


releaseCachedPaths :: (JavaObjectClass this_) => this_ -> IO (())
releaseCachedPaths object_ = jmethod object_ "releaseCachedPaths" (\() -> (releaseCachedPaths_impl (javaCast object_ :: MultipassNoCacheWaypoint))) ()

releaseCachedPaths_super :: (JavaObjectClass this_) => this_ -> IO (())
releaseCachedPaths_super object_ = (releaseCachedPaths_impl (javaCast object_ :: MultipassNoCacheWaypoint))

releaseCachedPaths_impl :: MultipassNoCacheWaypoint -> IO (())
releaseCachedPaths_impl this = do
        pure ()


-- throws Exception
getPathFindingInfo :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (PathFindingInfo.PathFindingInfo)
getPathFindingInfo object_ a1 = jmethod object_ "getPathFindingInfo" (\() -> (getPathFindingInfo_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

getPathFindingInfo_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (PathFindingInfo.PathFindingInfo)
getPathFindingInfo_super object_ a1 = (getPathFindingInfo_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

getPathFindingInfo_impl :: MultipassNoCacheWaypoint -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (PathFindingInfo.PathFindingInfo)
getPathFindingInfo_impl this geographicMapCellPosition = do
    javaCatchReturn $ do
        startGeographicMapCellPosition <- jpure (geographicMapCellPosition)
        endGeographicMapCellPosition <- (MultipassNoCacheWaypoint.getEndGeographicMapCellPosition this startGeographicMapCellPosition)
        when (endGeographicMapCellPosition == javaNull) $ do
            javaReturn (PathFindingInfo.nULL_PATH_FINDING_INFO)
        when (startGeographicMapCellPosition == endGeographicMapCellPosition) $ do
            if (jio (PathFindingLayerInterface.shouldHandleStartSameAsEnd ((jget (this).ownerLayer)))) then do
                javaReturn (PathFindingInfo.nULL_PATH_FINDING_INFO)
            else do
                javaThrow ((JavaException "Exception" ("Start should not be End: " ++ jconcatObject GeographicMapCellPosition.toString endGeographicMapCellPosition)))
        geographicMapCompositeInterface <- jpure ((javaCast (jget (JavaFieldOf.jfieldOf @"allBinaryGameLayerManagerP" (this))) :: GeographicMapCompositeInterface.GeographicMapCompositeInterface))
        geographicMapInterface <- jpure ((jindex ((jio (GeographicMapCompositeInterface.getGeographicMapInterface geographicMapCompositeInterface))) (0)))
        raceTrackGeographicMap <- jpure ((javaCast geographicMapInterface :: RaceTrackGeographicMap.RaceTrackGeographicMap))
        raceTrackGeographicMapCellTypeFactory <- (RaceTrackGeographicMap.getGeographicMapCellTypeFactory raceTrackGeographicMap)
        customMapGenerator <- jpure ((javaCast (jio (RaceTrackGeographicMap.getCustomMapGenerator raceTrackGeographicMap)) :: CustomMapGenerator.CustomMapGenerator))
        Control.Monad.void (CustomMapGenerator.copyMapIntoCustomMap customMapGenerator)
        customMapArray <- (CustomMapGenerator.getCustomMapArray customMapGenerator)
        assignedValue <- (GeographicMapCellTypeFactory.getStartType raceTrackGeographicMapCellTypeFactory)
        jsetIndex ((jindex customMapArray ((jio (GeographicMapCellPosition.getRow startGeographicMapCellPosition))))) ((jio (GeographicMapCellPosition.getColumn startGeographicMapCellPosition))) (assignedValue)
        assignedValue <- (GeographicMapCellTypeFactory.getEndType raceTrackGeographicMapCellTypeFactory)
        jsetIndex ((jindex customMapArray ((jio (GeographicMapCellPosition.getRow endGeographicMapCellPosition))))) ((jio (GeographicMapCellPosition.getColumn endGeographicMapCellPosition))) (assignedValue)
        pathFindingInfo <- (PathFindingInfoFactory.getInstancePathFindingInfo ((jio (PathFindingInfoFactory.getInstance))) (javaCast raceTrackGeographicMap) customMapArray)
        jpure (pathFindingInfo)


-- throws Exception
getPathsList :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> PathFindingInfo.PathFindingInfo -> MultipassState.MultipassState -> IO (BasicArrayList.BasicArrayList)
getPathsList object_ a1 a2 a3 = jmethod object_ "getPathsList" (\() -> (getPathsList_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1 a2 a3

getPathsList_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> PathFindingInfo.PathFindingInfo -> MultipassState.MultipassState -> IO (BasicArrayList.BasicArrayList)
getPathsList_super object_ a1 a2 a3 = (getPathsList_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1 a2 a3

getPathsList_impl :: MultipassNoCacheWaypoint -> GeographicMapCellPosition.GeographicMapCellPosition -> PathFindingInfo.PathFindingInfo -> MultipassState.MultipassState -> IO (BasicArrayList.BasicArrayList)
getPathsList_impl this geographicMapCellPosition pathFindingInfo multipassState = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "getPathsList" e)
            javaReturn =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))
            ) $ do
            when (pathFindingInfo == javaNull) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("pathFindingInfo: " ++ jconcatObject PathFindingInfo.toString pathFindingInfo) this "getPathsList")
                javaReturn =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))
            geographicMapCompositeInterface <- jpure ((javaCast (jget (JavaFieldOf.jfieldOf @"allBinaryGameLayerManagerP" (this))) :: GeographicMapCompositeInterface.GeographicMapCompositeInterface))
            geographicMapInterface <- jpure ((jindex ((jio (GeographicMapCompositeInterface.getGeographicMapInterface geographicMapCompositeInterface))) (0)))
            list <- (PathGenerator.createN ((jio (PathGenerator.getInstance))) geographicMapInterface pathFindingInfo 2 multipassState)
            when ((list /= javaNull) && (list /= (jio (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))))) $ do
                when ((jio (BasicArrayList.size list)) < 1) $ do
                    javaThrow ((JavaException "Exception" "Path may have been cleared by clearing caching"))
                javaReturn (list)
            javaReturn =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))


-- throws Exception
getEndGeographicMapCellPosition :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getEndGeographicMapCellPosition object_ a1 = jmethod object_ "getEndGeographicMapCellPosition" (\() -> (getEndGeographicMapCellPosition_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

getEndGeographicMapCellPosition_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getEndGeographicMapCellPosition_super object_ a1 = (getEndGeographicMapCellPosition_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

getEndGeographicMapCellPosition_impl :: MultipassNoCacheWaypoint -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (GeographicMapCellPosition.GeographicMapCellPosition)
getEndGeographicMapCellPosition_impl this startGeographicMapCellPosition = do
        endList <- (PathFindingLayerInterface.getEndGeographicMapCellPositionList ((jget (this).ownerLayer)))
        endGeographicMapCellPosition <- newIORef =<< jpure ((javaCast (jio (BasicArrayListUtil.getRandom ((jio (BasicArrayListUtil.getInstance))) endList)) :: GeographicMapCellPosition.GeographicMapCellPosition))
        when (startGeographicMapCellPosition == (jget endGeographicMapCellPosition)) $ do
            Control.Exception.handle (\JavaBreak -> pure ()) $ forM_ [((jio (BasicArrayList.size endList)) - 1), ((jio (BasicArrayList.size endList)) - 1) + (-1) .. 0] $ \index -> javaIteration (pure ()) $ do
                jset endGeographicMapCellPosition ((javaCast (jio (BasicArrayList.get endList index)) :: GeographicMapCellPosition.GeographicMapCellPosition))
                when (startGeographicMapCellPosition /= (jget endGeographicMapCellPosition)) $ do
                    throwIO JavaBreak
        jpure ((jget endGeographicMapCellPosition))


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

onEvent_impl :: MultipassNoCacheWaypoint -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jio (EventStrings.getInstance))).pERFORMANCE_MESSAGE) this)
        pure ()


-- throws Exception
onBuildingEvent :: (JavaObjectClass this_) => this_ -> RTSLayerEvent.RTSLayerEvent -> IO (())
onBuildingEvent object_ a1 = jmethod object_ "onBuildingEvent" (\() -> (onBuildingEvent_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

onBuildingEvent_super :: (JavaObjectClass this_) => this_ -> RTSLayerEvent.RTSLayerEvent -> IO (())
onBuildingEvent_super object_ a1 = (onBuildingEvent_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

onBuildingEvent_impl :: MultipassNoCacheWaypoint -> RTSLayerEvent.RTSLayerEvent -> IO (())
onBuildingEvent_impl this event = do
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: MultipassNoCacheWaypoint))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: MultipassNoCacheWaypoint))

reset_impl :: MultipassNoCacheWaypoint -> IO (())
reset_impl this = do
        Control.Monad.void (BasicArrayList.clear ((jio (WaypointBase.getConnectedWaypointList this))))
        pure ()


-- throws Exception
visit :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
visit object_ a1 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: MultipassNoCacheWaypoint))) () a1

visit_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
visit_super object_ a1 = (visit_impl (javaCast object_ :: MultipassNoCacheWaypoint)) a1

visit_impl :: MultipassNoCacheWaypoint -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
visit_impl this unitLayer = do
    javaCatchReturn $ do
        when ((jindex ((jio (PathFindingLayerInterface.getGroupInterface unitLayer))) (0)) /= (jindex ((jio (PathFindingLayerInterface.getGroupInterface ((jget (this).ownerLayer))))) (0))) $ do
            javaReturn (())
        size <- (BasicArrayList.size ((jio (WaypointBase.getConnectedWaypointList this))))
        when (size > 0) $ do
            unitWaypointBehavior <- jpure ((javaCast (jio (PathFindingLayerInterface.getWaypointBehavior unitLayer)) :: UnitWaypointBehavior.UnitWaypointBehavior))
            Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when ((jio (BasicArrayList.size ((jio (WaypointBase.getConnectedWaypointList this))))) > 0) $ javaIteration (loop) $ do
                rtsLayer <- jpure ((javaCast (jio (BasicArrayList.get ((jio (WaypointBase.getConnectedWaypointList this))) 0)) :: CollidableDestroyableDamageableLayer.CollidableDestroyableDamageableLayer))
                if (jio (CollidableDestroyableDamageableLayer.isDestroyed rtsLayer)) then do
                    Control.Monad.void (BasicArrayList.remove ((jio (WaypointBase.getConnectedWaypointList this))) rtsLayer)
                else do
                    Control.Monad.void (PathFindingLayerInterface.handleCost unitLayer (jget (this).ownerLayer))
                    Control.Monad.void (UnitWaypointBehavior.insertWaypoint unitWaypointBehavior 0 rtsLayer)
                    throwIO JavaBreak
    pure ()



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
-- package org.allbinary.game.layer.unit
module BuildingSteeringVisitor (module BuildingSteeringVisitor, module SteeringVisitor) where

import SteeringVisitor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, visit, visit_super, visit_impl, getPositionList, getPositionList_super, getPositionList_impl, jouter, positionList)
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
import qualified UnitWaypointBehavior2 -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified SteeringVisitor -- org.allbinary.game.layer.SteeringVisitor
import qualified AdvancedRTSGameLayer -- org.allbinary.game.layer.AdvancedRTSGameLayer
import qualified MultipassWaypointPathRunnable -- org.allbinary.game.layer.MultipassWaypointPathRunnable
import qualified RTSLayer -- org.allbinary.game.layer.RTSLayer
import qualified WaypointPathRunnable -- org.allbinary.game.layer.WaypointPathRunnable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified WaypointPathRunnableBase -- org.allbinary.game.layer.WaypointPathRunnableBase
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified WaypointBase -- org.allbinary.game.layer.waypoint.WaypointBase
import qualified TrackingEventHandler -- org.allbinary.game.tracking.TrackingEventHandler
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified BooleanFactory -- org.allbinary.logic.java.bool.BooleanFactory
import qualified LayerDistanceUtil -- org.allbinary.math.LayerDistanceUtil
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified SimpleGeographicMapCellPositionFactory -- org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified ThreadPool -- org.allbinary.thread.ThreadPool
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data BuildingSteeringVisitor = BuildingSteeringVisitor
    { header_ :: JavaHeader
    , base :: SteeringVisitor.SteeringVisitor
    , jouter :: IORef (UnitWaypointBehavior2.UnitWaypointBehavior2)
    , positionList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull BuildingSteeringVisitor where
    javaNull = javaNullRecord "BuildingSteeringVisitor"

instance JavaEquals BuildingSteeringVisitor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BuildingSteeringVisitor where
    (==) = jrecordEquals

instance JavaObjectClass BuildingSteeringVisitor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.unit.BuildingSteeringVisitor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SteeringVisitor.SteeringVisitor) a => JavaFieldOf.JFieldOf n BuildingSteeringVisitor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (UnitWaypointBehavior2.UnitWaypointBehavior2)) => JavaFieldOf.JFieldOf "jouter" BuildingSteeringVisitor a where
    jfieldOf object = object.jouter

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "positionList" BuildingSteeringVisitor a where
    jfieldOf object = object.positionList

newRecord_ :: IO BuildingSteeringVisitor
newRecord_ = do
    base <- SteeringVisitor.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    positionList <- newIORef javaNull
    let this = BuildingSteeringVisitor header_ base jouter positionList
    jregisterLevel header_ this
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    jregisterMethod header_ "getPositionList" (\() -> getPositionList_impl this)
    pure this

initFields_ :: BuildingSteeringVisitor -> IO ()
initFields_ this = do
    jset this.positionList =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()


visit :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit object_ a1 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: BuildingSteeringVisitor))) () (jtoObject a1)

visit_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit_super object_ a1 = (visit_impl (javaCast object_ :: BuildingSteeringVisitor)) (jtoObject a1)

visit_impl :: BuildingSteeringVisitor -> JavaObject -> IO (Any.Any)
visit_impl this anyTypeObject_ = do
    let anyType = jtoObject anyTypeObject_
    javaCatchReturn $ do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this "visit" e)
            javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))
            ) $ do
            when ((jio (BasicArrayList.size ((jio (SteeringVisitor.getList this))))) > 0) $ do
                allbinaryLayer <- jpure ((javaCast (jio (BasicArrayList.get ((jio (SteeringVisitor.getList this))) 0)) :: AllBinaryLayer.AllBinaryLayer))
                cellPosition <- jpure ((javaCast (jio (BasicArrayList.get ((jio (BuildingSteeringVisitor.getPositionList this))) 0)) :: GeographicMapCellPosition.GeographicMapCellPosition))
                clear <- (UnitWaypointBehavior2.buildingChase ((jget (this).jouter)) allbinaryLayer cellPosition)
                when clear $ do
                    Control.Monad.void (BasicArrayList.clear ((jio (SteeringVisitor.getList this))))
                    Control.Monad.void (BasicArrayList.clear ((jget (this).positionList)))
                    javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))
                javaReturn ((jtoObject (jget ((jio (BooleanFactory.getInstance))).fALSE)))
            javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))


getPositionList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPositionList object_ = jmethod object_ "getPositionList" (\() -> (getPositionList_impl (javaCast object_ :: BuildingSteeringVisitor))) ()

getPositionList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPositionList_super object_ = (getPositionList_impl (javaCast object_ :: BuildingSteeringVisitor))

getPositionList_impl :: BuildingSteeringVisitor -> IO (BasicArrayList.BasicArrayList)
getPositionList_impl this = do
        jpure ((jget (this).positionList))

new_1 :: UnitWaypointBehavior2.UnitWaypointBehavior2 -> IO BuildingSteeringVisitor
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: BuildingSteeringVisitor -> UnitWaypointBehavior2.UnitWaypointBehavior2 -> IO ()
init_1 this jouter = do
        SteeringVisitor.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



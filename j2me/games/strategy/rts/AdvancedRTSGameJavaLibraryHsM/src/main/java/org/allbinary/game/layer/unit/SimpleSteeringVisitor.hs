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
module SimpleSteeringVisitor (module SimpleSteeringVisitor, module SteeringVisitor) where

import SteeringVisitor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, visit, visit_super, visit_impl, jouter)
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
import qualified CollidableUnitBehavior -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified CollidableBaseBehavior -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified SteeringVisitor -- org.allbinary.game.layer.SteeringVisitor
import qualified AdvancedRTSGameLayer -- org.allbinary.game.layer.AdvancedRTSGameLayer
import qualified CollidableCompositeLayer -- org.allbinary.game.layer.CollidableCompositeLayer
import qualified CollidableRTSBehavior -- org.allbinary.game.layer.CollidableRTSBehavior
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified GameKeyEventFactory -- org.allbinary.game.input.event.GameKeyEventFactory
import qualified AllBinaryTiledLayer -- org.allbinary.game.layer.AllBinaryTiledLayer
import qualified TiledLayerUtil -- org.allbinary.game.layer.TiledLayerUtil
import qualified LayerPartialCellPositionsUtil -- org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BooleanFactory -- org.allbinary.logic.java.bool.BooleanFactory
import qualified AngleInfo -- org.allbinary.math.AngleInfo
import qualified BasicGeographicMap -- org.allbinary.media.graphics.geography.map.BasicGeographicMap
import qualified GeographicMapCompositeInterface -- org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import qualified DropCellPositionHistory -- org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data SimpleSteeringVisitor = SimpleSteeringVisitor
    { header_ :: JavaHeader
    , base :: SteeringVisitor.SteeringVisitor
    , jouter :: IORef (CollidableUnitBehavior.CollidableUnitBehavior)
    }

instance JavaNull SimpleSteeringVisitor where
    javaNull = javaNullRecord "SimpleSteeringVisitor"

instance JavaEquals SimpleSteeringVisitor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SimpleSteeringVisitor where
    (==) = jrecordEquals

instance JavaObjectClass SimpleSteeringVisitor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.unit.SimpleSteeringVisitor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SteeringVisitor.SteeringVisitor) a => JavaFieldOf.JFieldOf n SimpleSteeringVisitor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (CollidableUnitBehavior.CollidableUnitBehavior)) => JavaFieldOf.JFieldOf "jouter" SimpleSteeringVisitor a where
    jfieldOf object = object.jouter

newRecord_ :: IO SimpleSteeringVisitor
newRecord_ = do
    base <- SteeringVisitor.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    let this = SimpleSteeringVisitor header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "visit" (\() -> visit_impl this)
    pure this

initFields_ :: SimpleSteeringVisitor -> IO ()
initFields_ this = do
    pure ()


visit :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit object_ a1 = jmethod object_ "visit" (\() -> (visit_impl (javaCast object_ :: SimpleSteeringVisitor))) () (jtoObject a1)

visit_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit_super object_ a1 = (visit_impl (javaCast object_ :: SimpleSteeringVisitor)) (jtoObject a1)

visit_impl :: SimpleSteeringVisitor -> JavaObject -> IO (Any.Any)
visit_impl this anyTypeObject_ = do
    let anyType = jtoObject anyTypeObject_
    javaCatchReturn $ do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this "visit" e)
            javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))
            ) $ do
            ownerLayer <- jpure ((javaCast anyType :: CollidableCompositeLayer.CollidableCompositeLayer))
            when ((jio (BasicArrayList.size ((jio (SteeringVisitor.getList this))))) > 0) $ do
                allbinaryLayer <- jpure ((javaCast (jio (BasicArrayList.get ((jio (SteeringVisitor.getList this))) 0)) :: CollidableCompositeLayer.CollidableCompositeLayer))
                clear <- (CollidableUnitBehavior.steer ((jget (this).jouter)) ownerLayer allbinaryLayer)
                when clear $ do
                    Control.Monad.void (BasicArrayList.clear ((jio (SteeringVisitor.getList this))))
                    javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))
                javaReturn ((jtoObject (jget ((jio (BooleanFactory.getInstance))).tRUE)))
            javaReturn ((jtoObject (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

new_1 :: CollidableUnitBehavior.CollidableUnitBehavior -> IO SimpleSteeringVisitor
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: SimpleSteeringVisitor -> CollidableUnitBehavior.CollidableUnitBehavior -> IO ()
init_1 this jouter = do
        SteeringVisitor.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



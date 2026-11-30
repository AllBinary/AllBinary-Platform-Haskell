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
-- package org.allbinary.game.input.form
module AdvancedRTSGameLayerPositionFinder where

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
import qualified LayerPositionFinderInterface -- org.allbinary.game.input.LayerPositionFinderInterface
import qualified WaypointCellPositionHistory -- org.allbinary.game.layer.waypoint.WaypointCellPositionHistory
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified DropCellPositionHistory -- org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory

default (Int, Int64, Double)

-- implements LayerPositionFinderInterface
data AdvancedRTSGameLayerPositionFinder = AdvancedRTSGameLayerPositionFinder
    { header_ :: JavaHeader
    }

instance JavaNull AdvancedRTSGameLayerPositionFinder where
    javaNull = javaNullRecord "AdvancedRTSGameLayerPositionFinder"

instance JavaEquals AdvancedRTSGameLayerPositionFinder where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdvancedRTSGameLayerPositionFinder where
    (==) = jrecordEquals

instance JavaObjectClass AdvancedRTSGameLayerPositionFinder where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder"

instance_ :: AdvancedRTSGameLayerPositionFinder
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AdvancedRTSGameLayerPositionFinder
newRecord_ = do
    header_ <- newJavaHeader
    let this = AdvancedRTSGameLayerPositionFinder header_
    jregisterLevel header_ this
    LayerPositionFinderInterface.registerInterface_ header_
    jregisterMethod header_ "getLayerInterface" (\() -> getLayerInterface_impl this)
    pure this

initFields_ :: AdvancedRTSGameLayerPositionFinder -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (AdvancedRTSGameLayerPositionFinder)
getInstance = do
        jpure (AdvancedRTSGameLayerPositionFinder.instance_)

new_ :: IO AdvancedRTSGameLayerPositionFinder
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdvancedRTSGameLayerPositionFinder -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getLayerInterface :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (AllBinaryLayer.AllBinaryLayer)
getLayerInterface object_ a1 = jmethod object_ "getLayerInterface" (\() -> (getLayerInterface_impl (javaCast object_ :: AdvancedRTSGameLayerPositionFinder))) () a1

getLayerInterface_super :: (JavaObjectClass this_) => this_ -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (AllBinaryLayer.AllBinaryLayer)
getLayerInterface_super object_ a1 = (getLayerInterface_impl (javaCast object_ :: AdvancedRTSGameLayerPositionFinder)) a1

getLayerInterface_impl :: AdvancedRTSGameLayerPositionFinder -> GeographicMapCellPosition.GeographicMapCellPosition -> IO (AllBinaryLayer.AllBinaryLayer)
getLayerInterface_impl this geographicMapCellPosition = do
        layerInterface <- newIORef =<< (DropCellPositionHistory.getLayerInterface ((jio (DropCellPositionHistory.getInstance))) (javaCast geographicMapCellPosition))
        when ((jget layerInterface) == AllBinaryLayer.nULL_ALLBINARY_LAYER) $ do
            assignedValue <- (WaypointCellPositionHistory.getLayerInterface ((jio (WaypointCellPositionHistory.getInstance))) (javaCast geographicMapCellPosition))
            jset layerInterface (assignedValue)
        jpure ((jget layerInterface))



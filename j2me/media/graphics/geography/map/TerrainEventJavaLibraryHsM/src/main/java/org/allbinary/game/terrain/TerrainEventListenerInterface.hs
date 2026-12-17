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
-- package org.allbinary.game.terrain
module TerrainEventListenerInterface (module TerrainEventListenerInterface, module EventListenerInterface) where

import EventListenerInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onTerrainEvent, onTerrainEvent_super, onTerrainEvent_impl, toString)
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
import qualified TerrainEvent -- same package or java.lang
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data TerrainEventListenerInterface = TerrainEventListenerInterface
    { header_ :: JavaHeader
    }

instance JavaNull TerrainEventListenerInterface where
    javaNull = javaNullRecord "TerrainEventListenerInterface"

instance JavaEquals TerrainEventListenerInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TerrainEventListenerInterface where
    (==) = jrecordEquals

instance JavaObjectClass TerrainEventListenerInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.terrain.TerrainEventListenerInterface"

fromHeader_ :: JavaHeader -> TerrainEventListenerInterface
fromHeader_ header = TerrainEventListenerInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (TerrainEventListenerInterface header)
    EventListenerInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
onTerrainEvent :: (JavaObjectClass this_) => this_ -> TerrainEvent.TerrainEvent -> IO (())
onTerrainEvent object_ a1 = jmethod object_ "onTerrainEvent" (\() -> (onTerrainEvent_impl (javaCast object_ :: TerrainEventListenerInterface))) () a1

onTerrainEvent_super :: (JavaObjectClass this_) => this_ -> TerrainEvent.TerrainEvent -> IO (())
onTerrainEvent_super object_ a1 = (onTerrainEvent_impl (javaCast object_ :: TerrainEventListenerInterface)) a1

onTerrainEvent_impl :: TerrainEventListenerInterface -> TerrainEvent.TerrainEvent -> IO (())
onTerrainEvent_impl this trackingEvent = javaAbstractMethod "onTerrainEvent"



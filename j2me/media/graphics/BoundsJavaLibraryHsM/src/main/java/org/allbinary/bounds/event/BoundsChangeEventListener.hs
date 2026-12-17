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
-- package org.allbinary.bounds.event
module BoundsChangeEventListener (module BoundsChangeEventListener, module EventListenerInterface) where

import EventListenerInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, onBoundsChangeEvent, onBoundsChangeEvent_super, onBoundsChangeEvent_impl, toString)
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
import qualified BoundsChangeEvent -- same package or java.lang
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data BoundsChangeEventListener = BoundsChangeEventListener
    { header_ :: JavaHeader
    }

instance JavaNull BoundsChangeEventListener where
    javaNull = javaNullRecord "BoundsChangeEventListener"

instance JavaEquals BoundsChangeEventListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BoundsChangeEventListener where
    (==) = jrecordEquals

instance JavaObjectClass BoundsChangeEventListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.bounds.event.BoundsChangeEventListener"

fromHeader_ :: JavaHeader -> BoundsChangeEventListener
fromHeader_ header = BoundsChangeEventListener header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (BoundsChangeEventListener header)
    EventListenerInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


onBoundsChangeEvent :: (JavaObjectClass this_) => this_ -> BoundsChangeEvent.BoundsChangeEvent -> IO (())
onBoundsChangeEvent object_ a1 = jmethod object_ "onBoundsChangeEvent" (\() -> (onBoundsChangeEvent_impl (javaCast object_ :: BoundsChangeEventListener))) () a1

onBoundsChangeEvent_super :: (JavaObjectClass this_) => this_ -> BoundsChangeEvent.BoundsChangeEvent -> IO (())
onBoundsChangeEvent_super object_ a1 = (onBoundsChangeEvent_impl (javaCast object_ :: BoundsChangeEventListener)) a1

onBoundsChangeEvent_impl :: BoundsChangeEventListener -> BoundsChangeEvent.BoundsChangeEvent -> IO (())
onBoundsChangeEvent_impl this boundsChangeEvent = javaAbstractMethod "onBoundsChangeEvent"



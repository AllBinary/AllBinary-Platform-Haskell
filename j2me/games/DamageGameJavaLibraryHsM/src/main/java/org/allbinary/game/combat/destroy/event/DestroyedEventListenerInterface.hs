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
-- package org.allbinary.game.combat.destroy.event
module DestroyedEventListenerInterface (module DestroyedEventListenerInterface, module EventListenerInterface) where

import EventListenerInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, onDestroyed, onDestroyed_super, onDestroyed_impl, toString)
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
import qualified DestroyedEvent -- same package or java.lang
import qualified EventListenerInterface -- org.allbinary.logic.util.event.EventListenerInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data DestroyedEventListenerInterface = DestroyedEventListenerInterface
    { header_ :: JavaHeader
    }

instance JavaNull DestroyedEventListenerInterface where
    javaNull = javaNullRecord "DestroyedEventListenerInterface"

instance JavaEquals DestroyedEventListenerInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DestroyedEventListenerInterface where
    (==) = jrecordEquals

instance JavaObjectClass DestroyedEventListenerInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface"

fromHeader_ :: JavaHeader -> DestroyedEventListenerInterface
fromHeader_ header = DestroyedEventListenerInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (DestroyedEventListenerInterface header)
    EventListenerInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
onDestroyed :: (JavaObjectClass this_) => this_ -> DestroyedEvent.DestroyedEvent -> IO (())
onDestroyed object_ a1 = jmethod object_ "onDestroyed" (\() -> (onDestroyed_impl (javaCast object_ :: DestroyedEventListenerInterface))) () a1

onDestroyed_super :: (JavaObjectClass this_) => this_ -> DestroyedEvent.DestroyedEvent -> IO (())
onDestroyed_super object_ a1 = (onDestroyed_impl (javaCast object_ :: DestroyedEventListenerInterface)) a1

onDestroyed_impl :: DestroyedEventListenerInterface -> DestroyedEvent.DestroyedEvent -> IO (())
onDestroyed_impl this destroyedEvent = javaAbstractMethod "onDestroyed"



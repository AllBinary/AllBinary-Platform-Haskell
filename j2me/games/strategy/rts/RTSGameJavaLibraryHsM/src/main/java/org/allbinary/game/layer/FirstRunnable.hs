{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.layer
module FirstRunnable (module FirstRunnable, module ARunnable) where

import ARunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, run, run_super, run_impl, jouter, multipassWaypointPathRunnable)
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
import qualified MultipassWaypointPathRunnable -- same package or java.lang
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified ARunnable -- org.allbinary.thread.ARunnable
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GeographicMapCellPosition -- org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import qualified MultipassState -- org.allbinary.media.graphics.geography.pathfinding.MultipassState
import qualified PathFindingInfo -- org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil

default (Int, Int64, Double)

data FirstRunnable = FirstRunnable
    { header_ :: JavaHeader
    , base :: ARunnable.ARunnable
    , jouter :: IORef (MultipassWaypointPathRunnable.MultipassWaypointPathRunnable)
    , multipassWaypointPathRunnable :: IORef (MultipassWaypointPathRunnable.MultipassWaypointPathRunnable)
    }

instance JavaNull FirstRunnable where
    javaNull = javaNullRecord "FirstRunnable"

instance JavaEquals FirstRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FirstRunnable where
    (==) = jrecordEquals

instance JavaObjectClass FirstRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.FirstRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ARunnable.ARunnable) a => JavaFieldOf.JFieldOf n FirstRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (MultipassWaypointPathRunnable.MultipassWaypointPathRunnable)) => JavaFieldOf.JFieldOf "jouter" FirstRunnable a where
    jfieldOf object = object.jouter

instance (a ~ (MultipassWaypointPathRunnable.MultipassWaypointPathRunnable)) => JavaFieldOf.JFieldOf "multipassWaypointPathRunnable" FirstRunnable a where
    jfieldOf object = object.multipassWaypointPathRunnable

newRecord_ :: IO FirstRunnable
newRecord_ = do
    base <- ARunnable.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    multipassWaypointPathRunnable <- newIORef javaNull
    let this = FirstRunnable header_ base jouter multipassWaypointPathRunnable
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: FirstRunnable -> IO ()
initFields_ this = do
    pure ()

new_2 :: MultipassWaypointPathRunnable.MultipassWaypointPathRunnable -> MultipassWaypointPathRunnable.MultipassWaypointPathRunnable -> IO FirstRunnable
new_2 jouter multipassWaypointPathRunnable = do
    this <- newRecord_
    init_2 this jouter multipassWaypointPathRunnable
    pure this

init_2 :: FirstRunnable -> MultipassWaypointPathRunnable.MultipassWaypointPathRunnable -> MultipassWaypointPathRunnable.MultipassWaypointPathRunnable -> IO ()
init_2 this jouter multipassWaypointPathRunnable = do
        ARunnable.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).multipassWaypointPathRunnable (multipassWaypointPathRunnable)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: FirstRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: FirstRunnable))

run_impl :: FirstRunnable -> IO (())
run_impl this = do
        Control.Monad.void (MultipassWaypointPathRunnable.processFirstRunnable ((jget (this).multipassWaypointPathRunnable)))
        pure ()



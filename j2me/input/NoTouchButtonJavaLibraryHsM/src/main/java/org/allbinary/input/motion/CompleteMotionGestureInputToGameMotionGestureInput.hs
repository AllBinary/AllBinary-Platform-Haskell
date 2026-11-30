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
-- package org.allbinary.input.motion
module CompleteMotionGestureInputToGameMotionGestureInput where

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
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data CompleteMotionGestureInputToGameMotionGestureInput = CompleteMotionGestureInputToGameMotionGestureInput
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull CompleteMotionGestureInputToGameMotionGestureInput where
    javaNull = javaNullRecord "CompleteMotionGestureInputToGameMotionGestureInput"

instance JavaEquals CompleteMotionGestureInputToGameMotionGestureInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CompleteMotionGestureInputToGameMotionGestureInput where
    (==) = jrecordEquals

instance JavaObjectClass CompleteMotionGestureInputToGameMotionGestureInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" CompleteMotionGestureInputToGameMotionGestureInput a where
    jfieldOf object = object.commonStrings

instance_ :: CompleteMotionGestureInputToGameMotionGestureInput
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CompleteMotionGestureInputToGameMotionGestureInput
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    let this = CompleteMotionGestureInputToGameMotionGestureInput header_ commonStrings
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    pure this

initFields_ :: CompleteMotionGestureInputToGameMotionGestureInput -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO CompleteMotionGestureInputToGameMotionGestureInput
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CompleteMotionGestureInputToGameMotionGestureInput -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (CompleteMotionGestureInputToGameMotionGestureInput)
getInstance = do
        jpure (CompleteMotionGestureInputToGameMotionGestureInput.instance_)


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: CompleteMotionGestureInputToGameMotionGestureInput))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: CompleteMotionGestureInputToGameMotionGestureInput))

init_impl :: CompleteMotionGestureInputToGameMotionGestureInput -> IO (())
init_impl this = do
        Control.Monad.void (PreLogUtil.put "No Touch Button = No Compound Motion Gestures" this (jget ((jget (this).commonStrings)).iNIT))
        pure ()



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
-- package org.allbinary.input.motion.gesture
module TrackballMotionGestureFactory where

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
import qualified Any -- same package or java.lang
import qualified MotionGestureInput -- same package or java.lang
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data TrackballMotionGestureFactory = TrackballMotionGestureFactory
    { header_ :: JavaHeader
    , lEFT :: IORef (MotionGestureInput.MotionGestureInput)
    , rIGHT :: IORef (MotionGestureInput.MotionGestureInput)
    , uP :: IORef (MotionGestureInput.MotionGestureInput)
    , dOWN :: IORef (MotionGestureInput.MotionGestureInput)
    }

instance JavaNull TrackballMotionGestureFactory where
    javaNull = javaNullRecord "TrackballMotionGestureFactory"

instance JavaEquals TrackballMotionGestureFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TrackballMotionGestureFactory where
    (==) = jrecordEquals

instance JavaObjectClass TrackballMotionGestureFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.gesture.TrackballMotionGestureFactory"

instance (a ~ (MotionGestureInput.MotionGestureInput)) => JavaFieldOf.JFieldOf "lEFT" TrackballMotionGestureFactory a where
    jfieldOf object = object.lEFT

instance (a ~ (MotionGestureInput.MotionGestureInput)) => JavaFieldOf.JFieldOf "rIGHT" TrackballMotionGestureFactory a where
    jfieldOf object = object.rIGHT

instance (a ~ (MotionGestureInput.MotionGestureInput)) => JavaFieldOf.JFieldOf "uP" TrackballMotionGestureFactory a where
    jfieldOf object = object.uP

instance (a ~ (MotionGestureInput.MotionGestureInput)) => JavaFieldOf.JFieldOf "dOWN" TrackballMotionGestureFactory a where
    jfieldOf object = object.dOWN

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TrackballMotionGestureFactory
newRecord_ = do
    header_ <- newJavaHeader
    lEFT <- newIORef javaNull
    rIGHT <- newIORef javaNull
    uP <- newIORef javaNull
    dOWN <- newIORef javaNull
    let this = TrackballMotionGestureFactory header_ lEFT rIGHT uP dOWN
    jregisterLevel header_ this
    pure this

initFields_ :: TrackballMotionGestureFactory -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (TrackballMotionGestureFactory)
getInstance = do
        readIORef TrackballMotionGestureFactory.instance_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset TrackballMotionGestureFactory.instance_ (assignedValue)
        jpure ((javaCast (jget TrackballMotionGestureFactory.instance_) :: TrackballMotionGestureFactory))

new_ :: IO TrackballMotionGestureFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TrackballMotionGestureFactory -> IO ()
init_ this = do
        initFields_ this
        mAX <- jpure ((jget ((jio (InputFactory.getInstance))).mAX))
        assignedValue <- (MotionGestureInput.new_2 (mAX - 26) "L Trackball")
        jset (this).lEFT (assignedValue)
        assignedValue <- (MotionGestureInput.new_2 (mAX - 27) "R Trackball")
        jset (this).rIGHT (assignedValue)
        assignedValue <- (MotionGestureInput.new_2 (mAX - 28) "Up Trackball")
        jset (this).uP (assignedValue)
        assignedValue <- (MotionGestureInput.new_2 (mAX - 29) "D Trackball")
        jset (this).dOWN (assignedValue)
        pure ()



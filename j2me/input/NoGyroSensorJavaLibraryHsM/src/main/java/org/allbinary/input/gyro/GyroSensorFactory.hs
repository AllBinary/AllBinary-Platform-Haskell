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
-- package org.allbinary.input.gyro
module GyroSensorFactory where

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
import qualified AllBinaryOrientationSensor -- same package or java.lang
import qualified NoGyroSensor -- same package or java.lang

default (Int, Int64, Double)

data GyroSensorFactory = GyroSensorFactory
    { header_ :: JavaHeader
    }

instance JavaNull GyroSensorFactory where
    javaNull = javaNullRecord "GyroSensorFactory"

instance JavaEquals GyroSensorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GyroSensorFactory where
    (==) = jrecordEquals

instance JavaObjectClass GyroSensorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.gyro.GyroSensorFactory"

allBinaryGyroSensor :: IORef (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
{-# NOINLINE allBinaryGyroSensor #-}
allBinaryGyroSensor = unsafePerformIO (newIORef (AllBinaryOrientationSensor.nULL_ALLBINARY_ORIENTATION_SENSOR))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GyroSensorFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = GyroSensorFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: GyroSensorFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GyroSensorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GyroSensorFactory -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
init :: IO (())
init = do
        assignedValue <- (fmap (\value_ -> javaCast value_ :: AllBinaryOrientationSensor.AllBinaryOrientationSensor) (NoGyroSensor.new_))
        jset GyroSensorFactory.allBinaryGyroSensor (assignedValue)
        pure ()


getInstance :: IO (AllBinaryOrientationSensor.AllBinaryOrientationSensor)
getInstance = do
        jpure ((jget GyroSensorFactory.allBinaryGyroSensor))



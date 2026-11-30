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
-- package org.allbinary.logic.system.hardware
module HardwareFactory where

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
import qualified NoHardware -- same package or java.lang
import qualified HardwareInterface -- same package or java.lang
import qualified OperatingSystemInterface -- org.allbinary.logic.system.os.OperatingSystemInterface

default (Int, Int64, Double)

data HardwareFactory = HardwareFactory
    { header_ :: JavaHeader
    , sINGLETON :: IORef (HardwareInterface.HardwareInterface)
    }

instance JavaNull HardwareFactory where
    javaNull = javaNullRecord "HardwareFactory"

instance JavaEquals HardwareFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HardwareFactory where
    (==) = jrecordEquals

instance JavaObjectClass HardwareFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.hardware.HardwareFactory"

instance (a ~ (HardwareInterface.HardwareInterface)) => JavaFieldOf.JFieldOf "sINGLETON" HardwareFactory a where
    jfieldOf object = object.sINGLETON

instance_ :: HardwareFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO HardwareFactory
newRecord_ = do
    header_ <- newJavaHeader
    sINGLETON <- newIORef javaNull
    let this = HardwareFactory header_ sINGLETON
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: HardwareFactory -> IO ()
initFields_ this = do
    jset this.sINGLETON =<< (NoHardware.getInstance)
    pure ()


getInstance_j0 :: IO (HardwareFactory)
getInstance_j0 = do
        jpure (HardwareFactory.instance_)

new_ :: IO HardwareFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: HardwareFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j1 :: (JavaObjectClass this_) => this_ -> OperatingSystemInterface.OperatingSystemInterface -> IO (HardwareInterface.HardwareInterface)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: HardwareFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> OperatingSystemInterface.OperatingSystemInterface -> IO (HardwareInterface.HardwareInterface)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: HardwareFactory)) a1

getInstance_j1_impl :: HardwareFactory -> OperatingSystemInterface.OperatingSystemInterface -> IO (HardwareInterface.HardwareInterface)
getInstance_j1_impl this os = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            javaReturn ((jget (this).sINGLETON))

-- The Java overloads of getInstance by their parameter count
class JArity_HardwareFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (HardwareFactory)) => JArity_HardwareFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (OperatingSystemInterface.OperatingSystemInterface), r_ ~ (HardwareInterface.HardwareInterface)) => JArity_HardwareFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1



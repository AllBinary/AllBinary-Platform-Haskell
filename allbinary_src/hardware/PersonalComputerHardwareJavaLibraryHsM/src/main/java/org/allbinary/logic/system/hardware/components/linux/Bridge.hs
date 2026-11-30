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
-- package org.allbinary.logic.system.hardware.components.linux
module Bridge where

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
import qualified BridgeInterface -- org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface
import qualified HardwareComponentInterface -- org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface

default (Int, Int64, Double)

-- implements HardwareComponentInterface
-- implements BridgeInterface
data Bridge = Bridge
    { header_ :: JavaHeader
    , data_ :: IORef (String)
    }

instance JavaNull Bridge where
    javaNull = javaNullRecord "Bridge"

instance JavaEquals Bridge where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Bridge where
    (==) = jrecordEquals

instance JavaObjectClass Bridge where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.hardware.components.linux.Bridge"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "data_" Bridge a where
    jfieldOf object = object.data_

newRecord_ :: IO Bridge
newRecord_ = do
    header_ <- newJavaHeader
    data_ <- newIORef ""
    let this = Bridge header_ data_
    jregisterLevel header_ this
    HardwareComponentInterface.registerInterface_ header_
    BridgeInterface.registerInterface_ header_
    jregisterMethod header_ "compareTo" (\() -> compareTo_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: Bridge -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO Bridge
new_1 data_ = do
    this <- newRecord_
    init_1 this data_
    pure this

init_1 :: Bridge -> String -> IO ()
init_1 this data_ = do
        initFields_ this
        jset (this).data_ (data_)
        pure ()


compareTo :: (JavaObjectClass this_) => this_ -> HardwareComponentInterface.HardwareComponentInterface -> IO (Bool)
compareTo object_ a1 = jmethod object_ "compareTo" (\() -> (compareTo_impl (javaCast object_ :: Bridge))) () a1

compareTo_super :: (JavaObjectClass this_) => this_ -> HardwareComponentInterface.HardwareComponentInterface -> IO (Bool)
compareTo_super object_ a1 = (compareTo_impl (javaCast object_ :: Bridge)) a1

compareTo_impl :: Bridge -> HardwareComponentInterface.HardwareComponentInterface -> IO (Bool)
compareTo_impl this componentInterface = do
        jpure (True)


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: Bridge))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: Bridge))

toString_impl :: Bridge -> IO (String)
toString_impl this = do
        jpure ((jget (this).data_))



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
-- package org.allbinary.system
module Memory where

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
import qualified Runtime -- same package or java.lang
import qualified StringMaker -- org.allbinary.logic.string.StringMaker

default (Int, Int64, Double)

data Memory = Memory
    { header_ :: JavaHeader
    }

instance JavaNull Memory where
    javaNull = javaNullRecord "Memory"

instance JavaEquals Memory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Memory where
    (==) = jrecordEquals

instance JavaObjectClass Memory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.system.Memory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Memory
newRecord_ = do
    header_ <- newJavaHeader
    let this = Memory header_
    jregisterLevel header_ this
    pure this

initFields_ :: Memory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Memory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Memory -> IO ()
init_ this = do
    initFields_ this


getInfo :: IO (String)
getInfo = do
        stringBuffer <- (StringMaker.new_)
        maxUtilizedMemoryAvailable <- (Runtime.maxMemory ((jio (Runtime.getRuntime))))
        memoryUsed <- (Runtime.totalMemory ((jio (Runtime.getRuntime))))
        Control.Monad.void (StringMaker.append stringBuffer "APK Memory: Available: ")
        Control.Monad.void (StringMaker.appendlong stringBuffer (maxUtilizedMemoryAvailable))
        Control.Monad.void (StringMaker.append stringBuffer "/")
        Control.Monad.void (StringMaker.appendlong stringBuffer (Prelude.fromInteger (jnumericInteger (jio (Runtime.maxMemory ((jio (Runtime.getRuntime))))))))
        Control.Monad.void (StringMaker.append stringBuffer " Used: ")
        Control.Monad.void (StringMaker.appendlong stringBuffer (memoryUsed))
        Control.Monad.void (StringMaker.append stringBuffer " Free: ")
        Control.Monad.void (StringMaker.appendlong stringBuffer (maxUtilizedMemoryAvailable - memoryUsed))
        Control.Monad.void (StringMaker.append stringBuffer "/")
        Control.Monad.void (StringMaker.appendlong stringBuffer ((jio (Runtime.maxMemory ((jio (Runtime.getRuntime))))) - memoryUsed))
        (StringMaker.toString stringBuffer)



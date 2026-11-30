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
-- package org.allbinary.logic.communication.log.config
module LogConfigsData where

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

default (Int, Int64, Double)

data LogConfigsData = LogConfigsData
    { header_ :: JavaHeader
    , nAME :: IORef (String)
    }

instance JavaNull LogConfigsData where
    javaNull = javaNullRecord "LogConfigsData"

instance JavaEquals LogConfigsData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LogConfigsData where
    (==) = jrecordEquals

instance JavaObjectClass LogConfigsData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.log.config.LogConfigsData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" LogConfigsData a where
    jfieldOf object = object.nAME

instance_ :: LogConfigsData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LogConfigsData
newRecord_ = do
    header_ <- newJavaHeader
    nAME <- newIORef ""
    let this = LogConfigsData header_ nAME
    jregisterLevel header_ this
    pure this

initFields_ :: LogConfigsData -> IO ()
initFields_ this = do
    jset this.nAME ("LOG_CONFIGS_NAME")
    pure ()

new_ :: IO LogConfigsData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LogConfigsData -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (LogConfigsData)
getInstance = do
        jpure (LogConfigsData.instance_)



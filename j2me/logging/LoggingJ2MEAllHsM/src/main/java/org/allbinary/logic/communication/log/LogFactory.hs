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
-- package org.allbinary.logic.communication.log
module LogFactory where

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
import qualified Log -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data LogFactory = LogFactory
    { header_ :: JavaHeader
    }

instance JavaNull LogFactory where
    javaNull = javaNullRecord "LogFactory"

instance JavaEquals LogFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LogFactory where
    (==) = jrecordEquals

instance JavaObjectClass LogFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.log.LogFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LogFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = LogFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: LogFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO LogFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LogFactory -> IO ()
init_ this = do
    initFields_ this


getInstanceD :: IO (Log.Log)
getInstanceD = do
        stringUtil <- (StringUtil.getInstance)
        nullUtil <- (NullUtil.getInstance)
        (Log.new_4 (jget (stringUtil).eMPTY_STRING) (jget (nullUtil).nULL_OBJECT) (jget (stringUtil).eMPTY_STRING) (jget (nullUtil).nULL_OBJECT))


getInstanceNoF :: (JavaObjectClass o2, JavaObjectClass o3) => String -> o2 -> o3 -> IO (Log.Log)
getInstanceNoF specialMessage anyTypeObject_ exceptionObject_ = do
        let anyType = jtoObject anyTypeObject_
        let exception = jtoObject exceptionObject_
        (Log.new_4 specialMessage anyType (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) exception)


getInstance :: (JavaObjectClass o2, JavaObjectClass o4) => String -> o2 -> String -> o4 -> IO (Log.Log)
getInstance specialMessage anyTypeObject_ functionName exceptionObject_ = do
        let anyType = jtoObject anyTypeObject_
        let exception = jtoObject exceptionObject_
        (Log.new_4 specialMessage anyType functionName exception)


getInstanceF :: (JavaObjectClass o2) => String -> o2 -> String -> IO (Log.Log)
getInstanceF specialMessage anyTypeObject_ functionName = do
        let anyType = jtoObject anyTypeObject_
        nullUtil <- (NullUtil.getInstance)
        (Log.new_4 specialMessage anyType functionName (jget (nullUtil).nULL_OBJECT))



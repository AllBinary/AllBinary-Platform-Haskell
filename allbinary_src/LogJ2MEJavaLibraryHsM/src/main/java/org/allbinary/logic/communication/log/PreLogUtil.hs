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
module PreLogUtil where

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
import qualified LogFormatUtil -- same package or java.lang
import qualified Class -- same package or java.lang
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data PreLogUtil = PreLogUtil
    { header_ :: JavaHeader
    }

instance JavaNull PreLogUtil where
    javaNull = javaNullRecord "PreLogUtil"

instance JavaEquals PreLogUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PreLogUtil where
    (==) = jrecordEquals

instance JavaObjectClass PreLogUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.log.PreLogUtil"

lOG_SUCCESS :: String
lOG_SUCCESS = "org.allbinary: "

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PreLogUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = PreLogUtil header_
    jregisterLevel header_ this
    pure this

initFields_ :: PreLogUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO PreLogUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PreLogUtil -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


put :: (JavaObjectClass o2) => String -> o2 -> String -> IO (())
put specialMessage anyTypeObject_ functionName = do
        let anyType = jtoObject anyTypeObject_
        Control.Monad.void (PreLogUtil.putOE specialMessage anyType functionName (jget ((jio (NullUtil.getInstance))).nULL_OBJECT))
        pure ()


putOE :: (JavaObjectClass o2, JavaObjectClass o4) => String -> o2 -> String -> o4 -> IO (())
putOE specialMessage anyTypeObject_ functionName exceptionObject_ = do
        let anyType = jtoObject anyTypeObject_
        let exception = jtoObject exceptionObject_
        className <- newIORef =<< jpure ((jget ((jio (CommonStrings.getInstance))).eMPTY))
        when ((jio (Class.getName ((jio (jobjectGetClass anyType))))) /= javaNull) $ do
            assignedValue <- (jnewString (jio (Class.getName ((jio (jobjectGetClass anyType))))))
            jset className (assignedValue)
        message <- (LogFormatUtil.get ((jio (LogFormatUtil.getInstance))) (jget className) functionName specialMessage exception)
        Control.Monad.void (putStr (javaToString (PreLogUtil.lOG_SUCCESS)))
        Control.Monad.void (putStrLn (javaToString message))
        pure ()


putS :: String -> String -> String -> IO (())
putS specialMessage className functionName = do
        Control.Monad.void (PreLogUtil.putSE specialMessage className functionName (jget ((jio (NullUtil.getInstance))).nULL_OBJECT))
        pure ()


putSE :: (JavaObjectClass o4) => String -> String -> String -> o4 -> IO (())
putSE specialMessage className functionName exceptionObject_ = do
        let exception = jtoObject exceptionObject_
        message <- (LogFormatUtil.get ((jio (LogFormatUtil.getInstance))) className functionName specialMessage exception)
        Control.Monad.void (putStr (javaToString (PreLogUtil.lOG_SUCCESS)))
        Control.Monad.void (putStrLn (javaToString message))
        pure ()


getClassName :: (JavaObjectClass o1) => o1 -> IO (String)
getClassName anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        (Class.getName ((jio (jobjectGetClass anyType))))



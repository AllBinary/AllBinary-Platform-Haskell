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
-- package org.allbinary.logic.control.workflow
module WorkFlowWrapper where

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
import qualified Class -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified Method -- java.lang.reflect.Method
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified WorkFlowInterface

default (Int, Int64, Double)

-- implements WorkFlowInterface
data WorkFlowWrapper = WorkFlowWrapper
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , anyType :: IORef (Any.Any)
    }

instance JavaNull WorkFlowWrapper where
    javaNull = javaNullRecord "WorkFlowWrapper"

instance JavaEquals WorkFlowWrapper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq WorkFlowWrapper where
    (==) = jrecordEquals

instance JavaObjectClass WorkFlowWrapper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.control.workflow.WorkFlowWrapper"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" WorkFlowWrapper a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" WorkFlowWrapper a where
    jfieldOf object = object.commonStrings

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "anyType" WorkFlowWrapper a where
    jfieldOf object = object.anyType

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO WorkFlowWrapper
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    anyType <- newIORef javaNull
    let this = WorkFlowWrapper header_ logUtil commonStrings anyType
    jregisterLevel header_ this
    WorkFlowInterface.registerInterface_ header_
    jregisterMethod header_ "getWorkFlowObject" (\() -> getWorkFlowObject_impl this)
    jregisterMethod header_ "getName" (\() -> getName_impl this)
    jregisterMethod header_ "getStoreName" (\() -> getStoreName_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: WorkFlowWrapper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: (JavaObjectClass o1) => o1 -> IO WorkFlowWrapper
new_1 anyTypeObject_ = do
    this <- newRecord_
    init_1 this anyTypeObject_
    pure this

init_1 :: (JavaObjectClass o1) => WorkFlowWrapper -> o1 -> IO ()
init_1 this anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        initFields_ this
        jset (this).anyType (anyType)
        pure ()


getWorkFlowObject :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getWorkFlowObject object_ = jmethod object_ "getWorkFlowObject" (\() -> (getWorkFlowObject_impl (javaCast object_ :: WorkFlowWrapper))) ()

getWorkFlowObject_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getWorkFlowObject_super object_ = (getWorkFlowObject_impl (javaCast object_ :: WorkFlowWrapper))

getWorkFlowObject_impl :: WorkFlowWrapper -> IO (Any.Any)
getWorkFlowObject_impl this = do
        jpure ((jtoObject (jget (this).anyType)))


-- throws Exception
getName :: (JavaObjectClass this_) => this_ -> IO (String)
getName object_ = jmethod object_ "getName" (\() -> (getName_impl (javaCast object_ :: WorkFlowWrapper))) ()

getName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getName_super object_ = (getName_impl (javaCast object_ :: WorkFlowWrapper))

getName_impl :: WorkFlowWrapper -> IO (String)
getName_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Reflection Exception")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getName()" e)
            javaThrow ((JavaException "Exception" error))
            ) $ do
            helperClass <- (jobjectGetClass (jget (this).anyType))
            method <- (Class.getMethod helperClass "getName" javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject ((jget (this).anyType))) (javaNull))) :: String))
            javaReturn (result)


-- throws Exception
getStoreName :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName object_ = jmethod object_ "getStoreName" (\() -> (getStoreName_impl (javaCast object_ :: WorkFlowWrapper))) ()

getStoreName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName_super object_ = (getStoreName_impl (javaCast object_ :: WorkFlowWrapper))

getStoreName_impl :: WorkFlowWrapper -> IO (String)
getStoreName_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Reflection Exception")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getStoreName()" e)
            javaThrow ((JavaException "Exception" error))
            ) $ do
            helperClass <- (jobjectGetClass (jget (this).anyType))
            method <- (Class.getMethod helperClass "getStoreName" javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject ((jget (this).anyType))) (javaNull))) :: String))
            javaReturn (result)


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (Int)
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: WorkFlowWrapper))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (Int)
process_super object_ = (process_impl (javaCast object_ :: WorkFlowWrapper))

process_impl :: WorkFlowWrapper -> IO (Int)
process_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Reflection Exception")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).pROCESS) e)
            javaThrow ((JavaException "Exception" error))
            ) $ do
            helperClass <- (jobjectGetClass (jget (this).anyType))
            method <- (Class.getMethod helperClass (jget ((jget (this).commonStrings)).pROCESS) javaNull)
            result <- jpure ((javaCast (jio (Method.invoke method (jtoObject ((jget (this).anyType))) (javaNull))) :: Int))
            javaReturn (result)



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
-- package org.allbinary.data.tables.log
module LogTableEntityFactory where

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
import qualified LogTableEntity -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified AbSqlBean -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data LogTableEntityFactory = LogTableEntityFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull LogTableEntityFactory where
    javaNull = javaNullRecord "LogTableEntityFactory"

instance JavaEquals LogTableEntityFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LogTableEntityFactory where
    (==) = jrecordEquals

instance JavaObjectClass LogTableEntityFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.log.LogTableEntityFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" LogTableEntityFactory a where
    jfieldOf object = object.logUtil

instance_ :: LogTableEntityFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LogTableEntityFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = LogTableEntityFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getLogTableEntityInstance" (\() -> getLogTableEntityInstance_impl this)
    pure this

initFields_ :: LogTableEntityFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance :: IO (LogTableEntityFactory)
getInstance = do
        jpure (LogTableEntityFactory.instance_)

new_ :: IO LogTableEntityFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LogTableEntityFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getLogTableEntityInstance :: (JavaObjectClass this_) => this_ -> IO (LogTableEntity.LogTableEntity)
getLogTableEntityInstance object_ = jmethod object_ "getLogTableEntityInstance" (\() -> (getLogTableEntityInstance_impl (javaCast object_ :: LogTableEntityFactory))) ()

getLogTableEntityInstance_super :: (JavaObjectClass this_) => this_ -> IO (LogTableEntity.LogTableEntity)
getLogTableEntityInstance_super object_ = (getLogTableEntityInstance_impl (javaCast object_ :: LogTableEntityFactory))

getLogTableEntityInstance_impl :: LogTableEntityFactory -> IO (LogTableEntity.LogTableEntity)
getLogTableEntityInstance_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).gET_INSTANCE) e)
            javaReturn ((javaNull :: LogTableEntity.LogTableEntity))
            ) $ do
            javaReturn =<< (LogTableEntity.new_)



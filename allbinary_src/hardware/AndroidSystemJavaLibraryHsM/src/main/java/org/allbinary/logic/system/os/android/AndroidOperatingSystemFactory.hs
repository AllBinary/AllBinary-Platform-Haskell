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
-- package org.allbinary.logic.system.os.android
module AndroidOperatingSystemFactory where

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
import qualified AndroidOS -- same package or java.lang
import qualified TsUtil -- org.allbinary.TsUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified GenericOperatingSystem -- org.allbinary.logic.system.os.GenericOperatingSystem
import qualified NoOperatingSystem -- org.allbinary.logic.system.os.NoOperatingSystem
import qualified OperatingSystems -- org.allbinary.logic.system.os.OperatingSystems
import qualified SystemProperties -- org.allbinary.logic.system.os.SystemProperties
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data AndroidOperatingSystemFactory = AndroidOperatingSystemFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull AndroidOperatingSystemFactory where
    javaNull = javaNullRecord "AndroidOperatingSystemFactory"

instance JavaEquals AndroidOperatingSystemFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidOperatingSystemFactory where
    (==) = jrecordEquals

instance JavaObjectClass AndroidOperatingSystemFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AndroidOperatingSystemFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (TsUtil.TsUtil)) => JavaFieldOf.JFieldOf "tsUtil" AndroidOperatingSystemFactory a where
    jfieldOf object = object.tsUtil

instance_ :: AndroidOperatingSystemFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AndroidOperatingSystemFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    tsUtil <- newIORef javaNull
    let this = AndroidOperatingSystemFactory header_ logUtil tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getOperatingSystemInstance" (\() -> getOperatingSystemInstance_impl this)
    pure this

initFields_ :: AndroidOperatingSystemFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.tsUtil =<< (TsUtil.getInstance)
    pure ()


getInstance :: IO (AndroidOperatingSystemFactory)
getInstance = do
        jpure (AndroidOperatingSystemFactory.instance_)

new_ :: IO AndroidOperatingSystemFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AndroidOperatingSystemFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getOperatingSystemInstance :: (JavaObjectClass this_) => this_ -> IO (GenericOperatingSystem.GenericOperatingSystem)
getOperatingSystemInstance object_ = jmethod object_ "getOperatingSystemInstance" (\() -> (getOperatingSystemInstance_impl (javaCast object_ :: AndroidOperatingSystemFactory))) ()

getOperatingSystemInstance_super :: (JavaObjectClass this_) => this_ -> IO (GenericOperatingSystem.GenericOperatingSystem)
getOperatingSystemInstance_super object_ = (getOperatingSystemInstance_impl (javaCast object_ :: AndroidOperatingSystemFactory))

getOperatingSystemInstance_impl :: AndroidOperatingSystemFactory -> IO (GenericOperatingSystem.GenericOperatingSystem)
getOperatingSystemInstance_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to get OperatingSystem returning NoOperatingSystem" this (jget (commonStrings).gET_INSTANCE) e)
            javaReturn (NoOperatingSystem.nO_OPERATING_SYSTEM)
            ) $ do
            genericOperatingSystem <- newIORef =<< jpure (javaNull)
            systemProperties <- (SystemProperties.getInstance)
            osName <- (SystemProperties.getName systemProperties)
            if ((jio (TsUtil.compareTo ((jget (this).tsUtil)) osName (jget ((jio (OperatingSystems.getInstance))).aNDROID))) == 0) then do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: GenericOperatingSystem.GenericOperatingSystem) (AndroidOS.new_))
                jset genericOperatingSystem (assignedValue)
            else do
                if (jio (OperatingSystems.isUnknownSpecificOSAllowed ((jio (OperatingSystems.getInstance))))) then do
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: GenericOperatingSystem.GenericOperatingSystem) (AndroidOS.new_))
                    jset genericOperatingSystem (assignedValue)
                else do
                    javaThrow ((JavaException "Exception" ("Specific Android OS Not Supported: " ++ osName)))
            javaReturn ((jget genericOperatingSystem))



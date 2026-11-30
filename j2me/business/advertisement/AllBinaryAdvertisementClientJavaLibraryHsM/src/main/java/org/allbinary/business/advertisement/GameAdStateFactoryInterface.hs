{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.business.advertisement
module GameAdStateFactoryInterface where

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
import qualified GameAdStateBase -- same package or java.lang
import qualified SoftwareInformation -- org.allbinary.logic.system.SoftwareInformation

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GameAdStateFactoryInterface = GameAdStateFactoryInterface
    { header_ :: JavaHeader
    }

instance JavaNull GameAdStateFactoryInterface where
    javaNull = javaNullRecord "GameAdStateFactoryInterface"

instance JavaEquals GameAdStateFactoryInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GameAdStateFactoryInterface where
    (==) = jrecordEquals

instance JavaObjectClass GameAdStateFactoryInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.advertisement.GameAdStateFactoryInterface"

fromHeader_ :: JavaHeader -> GameAdStateFactoryInterface
fromHeader_ header = GameAdStateFactoryInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GameAdStateFactoryInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
getInstanceForApp :: (JavaObjectClass this_) => this_ -> SoftwareInformation.SoftwareInformation -> IO (GameAdStateBase.GameAdStateBase)
getInstanceForApp object_ a1 = jmethod object_ "getInstanceForApp" (\() -> (getInstanceForApp_impl (javaCast object_ :: GameAdStateFactoryInterface))) () a1

getInstanceForApp_super :: (JavaObjectClass this_) => this_ -> SoftwareInformation.SoftwareInformation -> IO (GameAdStateBase.GameAdStateBase)
getInstanceForApp_super object_ a1 = (getInstanceForApp_impl (javaCast object_ :: GameAdStateFactoryInterface)) a1

getInstanceForApp_impl :: GameAdStateFactoryInterface -> SoftwareInformation.SoftwareInformation -> IO (GameAdStateBase.GameAdStateBase)
getInstanceForApp_impl this softwareInformation = javaAbstractMethod "getInstanceForApp"



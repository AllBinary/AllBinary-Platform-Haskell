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
-- package org.allbinary.input.automation.module.generic
module InputAutomationGenericModuleServiceFactory (module InputAutomationGenericModuleServiceFactory, module InputAutomationModuleServiceFactory) where

import InputAutomationModuleServiceFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, logUtil, inputAutomationGenericModuleServiceFactory)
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
import qualified GenericModuleFactory -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified InputAutomationModuleFactoryInterface -- org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
import qualified InputAutomationModuleServiceFactory -- org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil

default (Int, Int64, Double)

data InputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory
    { header_ :: JavaHeader
    , base :: InputAutomationModuleServiceFactory.InputAutomationModuleServiceFactory
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull InputAutomationGenericModuleServiceFactory where
    javaNull = javaNullRecord "InputAutomationGenericModuleServiceFactory"

instance JavaEquals InputAutomationGenericModuleServiceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InputAutomationGenericModuleServiceFactory where
    (==) = jrecordEquals

instance JavaObjectClass InputAutomationGenericModuleServiceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (InputAutomationModuleServiceFactory.InputAutomationModuleServiceFactory) a => JavaFieldOf.JFieldOf n InputAutomationGenericModuleServiceFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" InputAutomationGenericModuleServiceFactory a where
    jfieldOf object = object.logUtil

inputAutomationGenericModuleServiceFactory :: IORef (InputAutomationGenericModuleServiceFactory)
{-# NOINLINE inputAutomationGenericModuleServiceFactory #-}
inputAutomationGenericModuleServiceFactory = unsafePerformIO ((new_) >>= newIORef)

newRecord_ :: IO InputAutomationGenericModuleServiceFactory
newRecord_ = do
    base <- InputAutomationModuleServiceFactory.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = InputAutomationGenericModuleServiceFactory header_ base logUtil
    jregisterLevel header_ this
    pure this

initFields_ :: InputAutomationGenericModuleServiceFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO InputAutomationGenericModuleServiceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: InputAutomationGenericModuleServiceFactory -> IO ()
init_ this = do
        InputAutomationModuleServiceFactory.init_ this.base
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this (jget ((jget (this).base.commonStrings)).cONSTRUCTOR) e)
            ) $ do
            inputAutomationModuleInterfaceArray <- jpure ((jnewArray (1) javaNull))
            assignedValue <- (fmap (\value_ -> javaCast value_ :: InputAutomationModuleFactoryInterface.InputAutomationModuleFactoryInterface) (GenericModuleFactory.new_))
            jsetIndex inputAutomationModuleInterfaceArray (0) (assignedValue)
            Control.Monad.void (InputAutomationModuleServiceFactory.setInputAutomationModuleInterfaceArray this inputAutomationModuleInterfaceArray)
        pure ()


getInstance :: IO (InputAutomationGenericModuleServiceFactory)
getInstance = do
        jpure ((jget InputAutomationGenericModuleServiceFactory.inputAutomationGenericModuleServiceFactory))



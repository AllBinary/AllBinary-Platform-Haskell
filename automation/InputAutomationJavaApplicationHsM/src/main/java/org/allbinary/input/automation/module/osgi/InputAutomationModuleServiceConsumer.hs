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
-- package org.allbinary.input.automation.module.osgi
module InputAutomationModuleServiceConsumer (module InputAutomationModuleServiceConsumer, module InputAutomationServiceConsumer) where

import InputAutomationServiceConsumer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified Class
import qualified InputAutomationModuleOSGIServiceVisitor -- same package or java.lang
import qualified BundleContext -- org.osgi.framework.BundleContext
import qualified InputAutomationModuleServiceInterface -- bundle.input.automation.module.InputAutomationModuleServiceInterface
import qualified InputAutomationServiceConsumer -- org.allbinary.osgi.service.InputAutomationServiceConsumer

default (Int, Int64, Double)

data InputAutomationModuleServiceConsumer = InputAutomationModuleServiceConsumer
    { header_ :: JavaHeader
    , base :: InputAutomationServiceConsumer.InputAutomationServiceConsumer
    }

instance JavaNull InputAutomationModuleServiceConsumer where
    javaNull = javaNullRecord "InputAutomationModuleServiceConsumer"

instance JavaEquals InputAutomationModuleServiceConsumer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InputAutomationModuleServiceConsumer where
    (==) = jrecordEquals

instance JavaObjectClass InputAutomationModuleServiceConsumer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (InputAutomationServiceConsumer.InputAutomationServiceConsumer) a => JavaFieldOf.JFieldOf n InputAutomationModuleServiceConsumer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO InputAutomationModuleServiceConsumer
newRecord_ = do
    base <- InputAutomationServiceConsumer.newRecord_
    let header_ = base.header_
    let this = InputAutomationModuleServiceConsumer header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: InputAutomationModuleServiceConsumer -> IO ()
initFields_ this = do
    pure ()

new_1 :: BundleContext.BundleContext -> IO InputAutomationModuleServiceConsumer
new_1 bundleContext = do
    this <- newRecord_
    init_1 this bundleContext
    pure this

init_1 :: InputAutomationModuleServiceConsumer -> BundleContext.BundleContext -> IO ()
init_1 this bundleContext = do
        InputAutomationServiceConsumer.init_3 this.base (jio (Class.getName ((JavaClass "InputAutomationModuleServiceInterface")))) (bundleContext) (javaCast (jio (InputAutomationModuleOSGIServiceVisitor.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()



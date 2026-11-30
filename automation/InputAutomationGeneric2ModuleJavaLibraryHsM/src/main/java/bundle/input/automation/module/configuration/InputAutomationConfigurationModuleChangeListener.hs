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
-- package bundle.input.automation.module.configuration
module InputAutomationConfigurationModuleChangeListener where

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
import qualified InputAutomationConfigurationModuleChangeEvent -- org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data InputAutomationConfigurationModuleChangeListener = InputAutomationConfigurationModuleChangeListener
    { header_ :: JavaHeader
    }

instance JavaNull InputAutomationConfigurationModuleChangeListener where
    javaNull = javaNullRecord "InputAutomationConfigurationModuleChangeListener"

instance JavaEquals InputAutomationConfigurationModuleChangeListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InputAutomationConfigurationModuleChangeListener where
    (==) = jrecordEquals

instance JavaObjectClass InputAutomationConfigurationModuleChangeListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener"

fromHeader_ :: JavaHeader -> InputAutomationConfigurationModuleChangeListener
fromHeader_ header = InputAutomationConfigurationModuleChangeListener header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (InputAutomationConfigurationModuleChangeListener header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


onAdd :: (JavaObjectClass this_) => this_ -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onAdd object_ a1 = jmethod object_ "onAdd" (\() -> (onAdd_impl (javaCast object_ :: InputAutomationConfigurationModuleChangeListener))) () a1

onAdd_super :: (JavaObjectClass this_) => this_ -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onAdd_super object_ a1 = (onAdd_impl (javaCast object_ :: InputAutomationConfigurationModuleChangeListener)) a1

onAdd_impl :: InputAutomationConfigurationModuleChangeListener -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onAdd_impl this inputAutomationConfigurationChangeEvent = javaAbstractMethod "onAdd"


onRemove :: (JavaObjectClass this_) => this_ -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onRemove object_ a1 = jmethod object_ "onRemove" (\() -> (onRemove_impl (javaCast object_ :: InputAutomationConfigurationModuleChangeListener))) () a1

onRemove_super :: (JavaObjectClass this_) => this_ -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onRemove_super object_ a1 = (onRemove_impl (javaCast object_ :: InputAutomationConfigurationModuleChangeListener)) a1

onRemove_impl :: InputAutomationConfigurationModuleChangeListener -> InputAutomationConfigurationModuleChangeEvent.InputAutomationConfigurationModuleChangeEvent -> IO (())
onRemove_impl this inputAutomationConfigurationChangeEvent = javaAbstractMethod "onRemove"



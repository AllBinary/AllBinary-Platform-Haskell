{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2003 AllBinary 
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
-- package org.allbinary.game.layer
module DemoLockedWithCostLayerInterfaceFactoryInterface (module DemoLockedWithCostLayerInterfaceFactoryInterface, module CostLayerInterfaceFactoryInterface) where

import CostLayerInterfaceFactoryInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, isDemoLocked, isDemoLocked_super, isDemoLocked_impl, toString)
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
import qualified CostLayerInterfaceFactoryInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data DemoLockedWithCostLayerInterfaceFactoryInterface = DemoLockedWithCostLayerInterfaceFactoryInterface
    { header_ :: JavaHeader
    }

instance JavaNull DemoLockedWithCostLayerInterfaceFactoryInterface where
    javaNull = javaNullRecord "DemoLockedWithCostLayerInterfaceFactoryInterface"

instance JavaEquals DemoLockedWithCostLayerInterfaceFactoryInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DemoLockedWithCostLayerInterfaceFactoryInterface where
    (==) = jrecordEquals

instance JavaObjectClass DemoLockedWithCostLayerInterfaceFactoryInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface"

fromHeader_ :: JavaHeader -> DemoLockedWithCostLayerInterfaceFactoryInterface
fromHeader_ header = DemoLockedWithCostLayerInterfaceFactoryInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (DemoLockedWithCostLayerInterfaceFactoryInterface header)
    CostLayerInterfaceFactoryInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


isDemoLocked :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDemoLocked object_ = jmethod object_ "isDemoLocked" (\() -> (isDemoLocked_impl (javaCast object_ :: DemoLockedWithCostLayerInterfaceFactoryInterface))) ()

isDemoLocked_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDemoLocked_super object_ = (isDemoLocked_impl (javaCast object_ :: DemoLockedWithCostLayerInterfaceFactoryInterface))

isDemoLocked_impl :: DemoLockedWithCostLayerInterfaceFactoryInterface -> IO (Bool)
isDemoLocked_impl this = javaAbstractMethod "isDemoLocked"



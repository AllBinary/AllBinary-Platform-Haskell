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
-- package org.allbinary.game.layer.pickup
module CountedPickedUpLayerInterfaceFactoryInterface (module CountedPickedUpLayerInterfaceFactoryInterface, module PickedUpLayerInterfaceFactoryInterface, module LayerInterfaceFactoryInterface) where

import PickedUpLayerInterfaceFactoryInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getId, getId_super, getId_impl, getTotal, getTotal_super, getTotal_impl, toString)
import LayerInterfaceFactoryInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getId, getId_super, getId_impl, getTotal, getTotal_super, getTotal_impl, toString)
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
import qualified LayerInterfaceFactoryInterface -- org.allbinary.layer.LayerInterfaceFactoryInterface
import qualified PickedUpLayerInterfaceFactoryInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data CountedPickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactoryInterface
    { header_ :: JavaHeader
    }

instance JavaNull CountedPickedUpLayerInterfaceFactoryInterface where
    javaNull = javaNullRecord "CountedPickedUpLayerInterfaceFactoryInterface"

instance JavaEquals CountedPickedUpLayerInterfaceFactoryInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CountedPickedUpLayerInterfaceFactoryInterface where
    (==) = jrecordEquals

instance JavaObjectClass CountedPickedUpLayerInterfaceFactoryInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface"

fromHeader_ :: JavaHeader -> CountedPickedUpLayerInterfaceFactoryInterface
fromHeader_ header = CountedPickedUpLayerInterfaceFactoryInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (CountedPickedUpLayerInterfaceFactoryInterface header)
    PickedUpLayerInterfaceFactoryInterface.registerInterface_ header
    LayerInterfaceFactoryInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


getId :: (JavaObjectClass this_) => this_ -> IO (Int)
getId object_ = jmethod object_ "getId" (\() -> (getId_impl (javaCast object_ :: CountedPickedUpLayerInterfaceFactoryInterface))) ()

getId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getId_super object_ = (getId_impl (javaCast object_ :: CountedPickedUpLayerInterfaceFactoryInterface))

getId_impl :: CountedPickedUpLayerInterfaceFactoryInterface -> IO (Int)
getId_impl this = javaAbstractMethod "getId"


getTotal :: (JavaObjectClass this_) => this_ -> IO (Int)
getTotal object_ = jmethod object_ "getTotal" (\() -> (getTotal_impl (javaCast object_ :: CountedPickedUpLayerInterfaceFactoryInterface))) ()

getTotal_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getTotal_super object_ = (getTotal_impl (javaCast object_ :: CountedPickedUpLayerInterfaceFactoryInterface))

getTotal_impl :: CountedPickedUpLayerInterfaceFactoryInterface -> IO (Int)
getTotal_impl this = javaAbstractMethod "getTotal"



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
-- package org.allbinary.layer
module AllBinaryLayerFactoryInterface where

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
import qualified AllBinaryLayer -- same package or java.lang

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data AllBinaryLayerFactoryInterface = AllBinaryLayerFactoryInterface
    { header_ :: JavaHeader
    }

instance JavaNull AllBinaryLayerFactoryInterface where
    javaNull = javaNullRecord "AllBinaryLayerFactoryInterface"

instance JavaEquals AllBinaryLayerFactoryInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AllBinaryLayerFactoryInterface where
    (==) = jrecordEquals

instance JavaObjectClass AllBinaryLayerFactoryInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.layer.AllBinaryLayerFactoryInterface"

fromHeader_ :: JavaHeader -> AllBinaryLayerFactoryInterface
fromHeader_ header = AllBinaryLayerFactoryInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (AllBinaryLayerFactoryInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
getInstance :: (JavaObjectClass this_) => this_ -> IO (AllBinaryLayer.AllBinaryLayer)
getInstance object_ = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: AllBinaryLayerFactoryInterface))) ()

getInstance_super :: (JavaObjectClass this_) => this_ -> IO (AllBinaryLayer.AllBinaryLayer)
getInstance_super object_ = (getInstance_impl (javaCast object_ :: AllBinaryLayerFactoryInterface))

getInstance_impl :: AllBinaryLayerFactoryInterface -> IO (AllBinaryLayer.AllBinaryLayer)
getInstance_impl this = javaAbstractMethod "getInstance"



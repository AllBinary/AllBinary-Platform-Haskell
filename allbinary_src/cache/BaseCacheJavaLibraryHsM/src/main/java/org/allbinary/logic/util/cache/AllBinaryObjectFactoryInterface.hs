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
-- package org.allbinary.logic.util.cache
module AllBinaryObjectFactoryInterface where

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
import qualified JsType -- jsinterop.annotations.JsType
import qualified JsMethod -- jsinterop.annotations.JsMethod

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data AllBinaryObjectFactoryInterface = AllBinaryObjectFactoryInterface
    { header_ :: JavaHeader
    }

instance JavaNull AllBinaryObjectFactoryInterface where
    javaNull = javaNullRecord "AllBinaryObjectFactoryInterface"

instance JavaEquals AllBinaryObjectFactoryInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AllBinaryObjectFactoryInterface where
    (==) = jrecordEquals

instance JavaObjectClass AllBinaryObjectFactoryInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.util.cache.AllBinaryObjectFactoryInterface"

fromHeader_ :: JavaHeader -> AllBinaryObjectFactoryInterface
fromHeader_ header = AllBinaryObjectFactoryInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (AllBinaryObjectFactoryInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


getInstance :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getInstance object_ = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: AllBinaryObjectFactoryInterface))) ()

getInstance_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getInstance_super object_ = (getInstance_impl (javaCast object_ :: AllBinaryObjectFactoryInterface))

getInstance_impl :: AllBinaryObjectFactoryInterface -> IO (Any.Any)
getInstance_impl this = javaAbstractMethod "getInstance"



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
-- package org.allbinary.graphics
module ResizableListenerInterface where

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

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data ResizableListenerInterface = ResizableListenerInterface
    { header_ :: JavaHeader
    }

instance JavaNull ResizableListenerInterface where
    javaNull = javaNullRecord "ResizableListenerInterface"

instance JavaEquals ResizableListenerInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ResizableListenerInterface where
    (==) = jrecordEquals

instance JavaObjectClass ResizableListenerInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.ResizableListenerInterface"

fromHeader_ :: JavaHeader -> ResizableListenerInterface
fromHeader_ header = ResizableListenerInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (ResizableListenerInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


onResizable :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
onResizable object_ a1 = jmethod object_ "onResizable" (\() -> (onResizable_impl (javaCast object_ :: ResizableListenerInterface))) () a1

onResizable_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
onResizable_super object_ a1 = (onResizable_impl (javaCast object_ :: ResizableListenerInterface)) a1

onResizable_impl :: ResizableListenerInterface -> Bool -> IO (())
onResizable_impl this isResizable = javaAbstractMethod "onResizable"



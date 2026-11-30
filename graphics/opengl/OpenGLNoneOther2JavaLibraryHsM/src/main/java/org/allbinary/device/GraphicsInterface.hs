{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.device
module GraphicsInterface where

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
import qualified Font -- javax.microedition.lcdui.Font
import qualified FontDebugBase -- org.allbinary.graphics.font.FontDebugBase

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GraphicsInterface = GraphicsInterface
    { header_ :: JavaHeader
    }

instance JavaNull GraphicsInterface where
    javaNull = javaNullRecord "GraphicsInterface"

instance JavaEquals GraphicsInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GraphicsInterface where
    (==) = jrecordEquals

instance JavaObjectClass GraphicsInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.device.GraphicsInterface"

fromHeader_ :: JavaHeader -> GraphicsInterface
fromHeader_ header = GraphicsInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GraphicsInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


setFontDebug :: (JavaObjectClass this_) => this_ -> Font.Font -> FontDebugBase.FontDebugBase -> IO (())
setFontDebug object_ a1 a2 = jmethod object_ "setFontDebug" (\() -> (setFontDebug_impl (javaCast object_ :: GraphicsInterface))) () a1 a2

setFontDebug_super :: (JavaObjectClass this_) => this_ -> Font.Font -> FontDebugBase.FontDebugBase -> IO (())
setFontDebug_super object_ a1 a2 = (setFontDebug_impl (javaCast object_ :: GraphicsInterface)) a1 a2

setFontDebug_impl :: GraphicsInterface -> Font.Font -> FontDebugBase.FontDebugBase -> IO (())
setFontDebug_impl this font fontDebug = javaAbstractMethod "setFontDebug"



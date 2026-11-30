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
-- package org.allbinary.graphics.displayable.screen
module ScreenRepaintUtil where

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
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Displayable -- javax.microedition.lcdui.Displayable

default (Int, Int64, Double)

data ScreenRepaintUtil = ScreenRepaintUtil
    { header_ :: JavaHeader
    }

instance JavaNull ScreenRepaintUtil where
    javaNull = javaNullRecord "ScreenRepaintUtil"

instance JavaEquals ScreenRepaintUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScreenRepaintUtil where
    (==) = jrecordEquals

instance JavaObjectClass ScreenRepaintUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.displayable.screen.ScreenRepaintUtil"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ScreenRepaintUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = ScreenRepaintUtil header_
    jregisterLevel header_ this
    pure this

initFields_ :: ScreenRepaintUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ScreenRepaintUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ScreenRepaintUtil -> IO ()
init_ this = do
    initFields_ this


repaint :: Displayable.Displayable -> IO (())
repaint displayable = do
        canvas <- jpure ((javaCast displayable :: Canvas.Canvas))
        Control.Monad.void (Canvas.repaint_j0 canvas)
        pure ()



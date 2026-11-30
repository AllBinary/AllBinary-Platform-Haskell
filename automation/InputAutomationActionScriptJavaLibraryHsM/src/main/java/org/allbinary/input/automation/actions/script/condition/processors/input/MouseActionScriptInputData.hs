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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
module MouseActionScriptInputData where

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

data MouseActionScriptInputData = MouseActionScriptInputData
    { header_ :: JavaHeader
    }

instance JavaNull MouseActionScriptInputData where
    javaNull = javaNullRecord "MouseActionScriptInputData"

instance JavaEquals MouseActionScriptInputData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MouseActionScriptInputData where
    (==) = jrecordEquals

instance JavaObjectClass MouseActionScriptInputData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData"

nAME :: IORef (String)
{-# NOINLINE nAME #-}
nAME = unsafePerformIO (newIORef ("MOUSE_ACTION_INPUT_NAME"))

bUTTONS :: IORef (String)
{-# NOINLINE bUTTONS #-}
bUTTONS = unsafePerformIO (newIORef ("MOUSE_ACTION_INPUT_BUTTONS"))

mOVE :: IORef (String)
{-# NOINLINE mOVE #-}
mOVE = unsafePerformIO (newIORef ("MOUSE_ACTION_INPUT_MOVE"))

mOVE_X :: IORef (String)
{-# NOINLINE mOVE_X #-}
mOVE_X = unsafePerformIO (newIORef ("MOUSE_ACTION_INPUT_MOVE_X"))

mOVE_Y :: IORef (String)
{-# NOINLINE mOVE_Y #-}
mOVE_Y = unsafePerformIO (newIORef ("MOUSE_ACTION_INPUT_MOVE_Y"))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MouseActionScriptInputData
newRecord_ = do
    header_ <- newJavaHeader
    let this = MouseActionScriptInputData header_
    jregisterLevel header_ this
    pure this

initFields_ :: MouseActionScriptInputData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO MouseActionScriptInputData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MouseActionScriptInputData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



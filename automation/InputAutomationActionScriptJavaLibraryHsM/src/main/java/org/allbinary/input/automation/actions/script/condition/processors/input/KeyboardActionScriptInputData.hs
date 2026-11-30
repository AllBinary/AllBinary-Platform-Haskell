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
module KeyboardActionScriptInputData where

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

data KeyboardActionScriptInputData = KeyboardActionScriptInputData
    { header_ :: JavaHeader
    }

instance JavaNull KeyboardActionScriptInputData where
    javaNull = javaNullRecord "KeyboardActionScriptInputData"

instance JavaEquals KeyboardActionScriptInputData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq KeyboardActionScriptInputData where
    (==) = jrecordEquals

instance JavaObjectClass KeyboardActionScriptInputData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData"

nAME :: IORef (String)
{-# NOINLINE nAME #-}
nAME = unsafePerformIO (newIORef ("KEY_ACTION_INPUT_NAME"))

kEY :: IORef (String)
{-# NOINLINE kEY #-}
kEY = unsafePerformIO (newIORef ("KEY_ACTION_INPUT_KEY"))

dELAY_BETWEEN_KEYS :: IORef (String)
{-# NOINLINE dELAY_BETWEEN_KEYS #-}
dELAY_BETWEEN_KEYS = unsafePerformIO (newIORef ("KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"))

pRESS :: IORef (String)
{-# NOINLINE pRESS #-}
pRESS = unsafePerformIO (newIORef ("KEY_ACTION_INPUT_PRESS"))

rELEASE :: IORef (String)
{-# NOINLINE rELEASE #-}
rELEASE = unsafePerformIO (newIORef ("KEY_ACTION_INPUT_RELEASE"))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO KeyboardActionScriptInputData
newRecord_ = do
    header_ <- newJavaHeader
    let this = KeyboardActionScriptInputData header_
    jregisterLevel header_ this
    pure this

initFields_ :: KeyboardActionScriptInputData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO KeyboardActionScriptInputData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: KeyboardActionScriptInputData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



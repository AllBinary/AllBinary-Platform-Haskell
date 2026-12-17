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
-- package org.allbinary.game.input
module SelectedRTSLayersPlayerGameInputProcessor (module SelectedRTSLayersPlayerGameInputProcessor, module GameInputProcessor) where

import GameInputProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, selectedRTSLayersPlayerGameInput)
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
import qualified SelectedRTSLayersPlayerGameInput -- same package or java.lang
import qualified GameInputProcessor

default (Int, Int64, Double)

data SelectedRTSLayersPlayerGameInputProcessor = SelectedRTSLayersPlayerGameInputProcessor
    { header_ :: JavaHeader
    , base :: GameInputProcessor.GameInputProcessor
    , selectedRTSLayersPlayerGameInput :: IORef (SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput)
    }

instance JavaNull SelectedRTSLayersPlayerGameInputProcessor where
    javaNull = javaNullRecord "SelectedRTSLayersPlayerGameInputProcessor"

instance JavaEquals SelectedRTSLayersPlayerGameInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SelectedRTSLayersPlayerGameInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass SelectedRTSLayersPlayerGameInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GameInputProcessor.GameInputProcessor) a => JavaFieldOf.JFieldOf n SelectedRTSLayersPlayerGameInputProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput)) => JavaFieldOf.JFieldOf "selectedRTSLayersPlayerGameInput" SelectedRTSLayersPlayerGameInputProcessor a where
    jfieldOf object = object.selectedRTSLayersPlayerGameInput

newRecord_ :: IO SelectedRTSLayersPlayerGameInputProcessor
newRecord_ = do
    base <- GameInputProcessor.newRecord_
    let header_ = base.header_
    selectedRTSLayersPlayerGameInput <- newIORef javaNull
    let this = SelectedRTSLayersPlayerGameInputProcessor header_ base selectedRTSLayersPlayerGameInput
    jregisterLevel header_ this
    pure this

initFields_ :: SelectedRTSLayersPlayerGameInputProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput -> IO SelectedRTSLayersPlayerGameInputProcessor
new_1 selectedRTSLayersPlayerGameInput = do
    this <- newRecord_
    init_1 this selectedRTSLayersPlayerGameInput
    pure this

init_1 :: SelectedRTSLayersPlayerGameInputProcessor -> SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput -> IO ()
init_1 this selectedRTSLayersPlayerGameInput = do
        GameInputProcessor.init_ this.base
        initFields_ this
        jset (this).selectedRTSLayersPlayerGameInput (selectedRTSLayersPlayerGameInput)
        pure ()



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
module SelectedRTSLayersPlayerUpgradeGameInputProcessor (module SelectedRTSLayersPlayerUpgradeGameInputProcessor, module SelectedRTSLayersPlayerGameInputProcessor) where

import SelectedRTSLayersPlayerGameInputProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, processEvent, processEvent_super, processEvent_impl)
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
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified SelectedRTSLayersPlayerGameInputProcessor

default (Int, Int64, Double)

data SelectedRTSLayersPlayerUpgradeGameInputProcessor = SelectedRTSLayersPlayerUpgradeGameInputProcessor
    { header_ :: JavaHeader
    , base :: SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor
    }

instance JavaNull SelectedRTSLayersPlayerUpgradeGameInputProcessor where
    javaNull = javaNullRecord "SelectedRTSLayersPlayerUpgradeGameInputProcessor"

instance JavaEquals SelectedRTSLayersPlayerUpgradeGameInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SelectedRTSLayersPlayerUpgradeGameInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass SelectedRTSLayersPlayerUpgradeGameInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SelectedRTSLayersPlayerGameInputProcessor.SelectedRTSLayersPlayerGameInputProcessor) a => JavaFieldOf.JFieldOf n SelectedRTSLayersPlayerUpgradeGameInputProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO SelectedRTSLayersPlayerUpgradeGameInputProcessor
newRecord_ = do
    base <- SelectedRTSLayersPlayerGameInputProcessor.newRecord_
    let header_ = base.header_
    let this = SelectedRTSLayersPlayerUpgradeGameInputProcessor header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "processEvent" (\() -> processEvent_impl this)
    pure this

initFields_ :: SelectedRTSLayersPlayerUpgradeGameInputProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput -> IO SelectedRTSLayersPlayerUpgradeGameInputProcessor
new_1 selectedRTSLayersPlayerGameInput = do
    this <- newRecord_
    init_1 this selectedRTSLayersPlayerGameInput
    pure this

init_1 :: SelectedRTSLayersPlayerUpgradeGameInputProcessor -> SelectedRTSLayersPlayerGameInput.SelectedRTSLayersPlayerGameInput -> IO ()
init_1 this selectedRTSLayersPlayerGameInput = do
        SelectedRTSLayersPlayerGameInputProcessor.init_1 this.base (selectedRTSLayersPlayerGameInput)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
processEvent :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent object_ a1 a2 = jmethod object_ "processEvent" (\() -> (processEvent_impl (javaCast object_ :: SelectedRTSLayersPlayerUpgradeGameInputProcessor))) () a1 a2

processEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent_super object_ a1 a2 = (processEvent_impl (javaCast object_ :: SelectedRTSLayersPlayerUpgradeGameInputProcessor)) a1 a2

processEvent_impl :: SelectedRTSLayersPlayerUpgradeGameInputProcessor -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent_impl this allbinaryLayerManager gameKeyEvent = do
        Control.Monad.void (SelectedRTSLayersPlayerGameInput.upgrade ((jget (this).base.selectedRTSLayersPlayerGameInput)))
        pure ()



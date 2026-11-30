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
-- package org.allbinary.game.layer.special
module SpecialStrafeRightGameInputInterfaceProcessor (module SpecialStrafeRightGameInputInterfaceProcessor, module SpecialGameInputInterfaceProcessor) where

import SpecialGameInputInterfaceProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, processEvent, processEvent_super, processEvent_impl)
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
import qualified SpecialGameInputInterface -- same package or java.lang
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified SpecialGameInputInterfaceProcessor

default (Int, Int64, Double)

data SpecialStrafeRightGameInputInterfaceProcessor = SpecialStrafeRightGameInputInterfaceProcessor
    { header_ :: JavaHeader
    , base :: SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor
    }

instance JavaNull SpecialStrafeRightGameInputInterfaceProcessor where
    javaNull = javaNullRecord "SpecialStrafeRightGameInputInterfaceProcessor"

instance JavaEquals SpecialStrafeRightGameInputInterfaceProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SpecialStrafeRightGameInputInterfaceProcessor where
    (==) = jrecordEquals

instance JavaObjectClass SpecialStrafeRightGameInputInterfaceProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.special.SpecialStrafeRightGameInputInterfaceProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialGameInputInterfaceProcessor.SpecialGameInputInterfaceProcessor) a => JavaFieldOf.JFieldOf n SpecialStrafeRightGameInputInterfaceProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO SpecialStrafeRightGameInputInterfaceProcessor
newRecord_ = do
    base <- SpecialGameInputInterfaceProcessor.newRecord_
    let header_ = base.header_
    let this = SpecialStrafeRightGameInputInterfaceProcessor header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "processEvent" (\() -> processEvent_impl this)
    pure this

initFields_ :: SpecialStrafeRightGameInputInterfaceProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: SpecialGameInputInterface.SpecialGameInputInterface -> IO SpecialStrafeRightGameInputInterfaceProcessor
new_1 collidableDestroyableDamageableLayer = do
    this <- newRecord_
    init_1 this collidableDestroyableDamageableLayer
    pure this

init_1 :: SpecialStrafeRightGameInputInterfaceProcessor -> SpecialGameInputInterface.SpecialGameInputInterface -> IO ()
init_1 this collidableDestroyableDamageableLayer = do
        SpecialGameInputInterfaceProcessor.init_1 this.base (collidableDestroyableDamageableLayer)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
processEvent :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent object_ a1 a2 = jmethod object_ "processEvent" (\() -> (processEvent_impl (javaCast object_ :: SpecialStrafeRightGameInputInterfaceProcessor))) () a1 a2

processEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent_super object_ a1 a2 = (processEvent_impl (javaCast object_ :: SpecialStrafeRightGameInputInterfaceProcessor)) a1 a2

processEvent_impl :: SpecialStrafeRightGameInputInterfaceProcessor -> AllBinaryLayerManager.AllBinaryLayerManager -> GameKeyEvent.GameKeyEvent -> IO (())
processEvent_impl this allbinaryLayerManager gameKeyEvent = do
        Control.Monad.void (SpecialGameInputInterface.strafeRight ((jget (this).base.specialGameInputInterface)))
        pure ()



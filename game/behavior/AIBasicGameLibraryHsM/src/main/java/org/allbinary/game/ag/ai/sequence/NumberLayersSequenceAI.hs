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
-- package org.allbinary.game.ag.ai.sequence
module NumberLayersSequenceAI (module NumberLayersSequenceAI, module SequenceAI) where

import SequenceAI hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, processAI, processAI_super, processAI_impl, numberOfLayersLeft)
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
import qualified ArtificialIntelligenceInterface -- org.allbinary.ai.ArtificialIntelligenceInterface
import qualified GameInput -- org.allbinary.game.input.GameInput
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified SequenceAI

default (Int, Int64, Double)

data NumberLayersSequenceAI = NumberLayersSequenceAI
    { header_ :: JavaHeader
    , base :: SequenceAI.SequenceAI
    , numberOfLayersLeft :: IORef (Int)
    }

instance JavaNull NumberLayersSequenceAI where
    javaNull = javaNullRecord "NumberLayersSequenceAI"

instance JavaEquals NumberLayersSequenceAI where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NumberLayersSequenceAI where
    (==) = jrecordEquals

instance JavaObjectClass NumberLayersSequenceAI where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.ai.sequence.NumberLayersSequenceAI"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SequenceAI.SequenceAI) a => JavaFieldOf.JFieldOf n NumberLayersSequenceAI a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "numberOfLayersLeft" NumberLayersSequenceAI a where
    jfieldOf object = object.numberOfLayersLeft

newRecord_ :: IO NumberLayersSequenceAI
newRecord_ = do
    base <- SequenceAI.newRecord_
    let header_ = base.header_
    numberOfLayersLeft <- newIORef 0
    let this = NumberLayersSequenceAI header_ base numberOfLayersLeft
    jregisterLevel header_ this
    jregisterMethod header_ "processAI" (\() -> processAI_impl this)
    pure this

initFields_ :: NumberLayersSequenceAI -> IO ()
initFields_ this = do
    pure ()

new_4 :: Int -> JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface) -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO NumberLayersSequenceAI
new_4 numberOfEnemiesLeft artificialIntelligenceInterface ownerLayerInterface gameInput = do
    this <- newRecord_
    init_4 this numberOfEnemiesLeft artificialIntelligenceInterface ownerLayerInterface gameInput
    pure this

init_4 :: NumberLayersSequenceAI -> Int -> JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface) -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO ()
init_4 this numberOfEnemiesLeft artificialIntelligenceInterface ownerLayerInterface gameInput = do
        SequenceAI.init_3 this.base (artificialIntelligenceInterface) (ownerLayerInterface) (gameInput)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).numberOfLayersLeft (numberOfEnemiesLeft)
        pure ()


-- throws Exception
processAI :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI object_ a1 = jmethod object_ "processAI" (\() -> (processAI_impl (javaCast object_ :: NumberLayersSequenceAI))) () a1

processAI_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_super object_ a1 = (processAI_impl (javaCast object_ :: NumberLayersSequenceAI)) a1

processAI_impl :: NumberLayersSequenceAI -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_impl this allBinaryLayerManager = do
        when ((jio (SequenceAI.getIndex this)) == 0) $ do
            when ((jio (AllBinaryLayerManager.getSize allBinaryLayerManager)) < (jget (this).numberOfLayersLeft)) $ do
                Control.Monad.void (SequenceAI.setIndex this 1)
        Control.Monad.void (SequenceAI.processAI_super this.base allBinaryLayerManager)
        pure ()



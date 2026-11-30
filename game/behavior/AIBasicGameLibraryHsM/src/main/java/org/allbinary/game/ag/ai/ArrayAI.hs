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
-- package org.allbinary.game.ag.ai
module ArrayAI (module ArrayAI, module BasicAI) where

import BasicAI hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, processAI, processAI_super, processAI_impl, getArtificialIntelligenceInterface, getArtificialIntelligenceInterface_super, getArtificialIntelligenceInterface_impl, artificialIntelligenceInterfaceArray)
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
import qualified BasicAI -- org.allbinary.game.ai.BasicAI

default (Int, Int64, Double)

data ArrayAI = ArrayAI
    { header_ :: JavaHeader
    , base :: BasicAI.BasicAI
    , artificialIntelligenceInterfaceArray :: IORef (JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))
    }

instance JavaNull ArrayAI where
    javaNull = javaNullRecord "ArrayAI"

instance JavaEquals ArrayAI where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ArrayAI where
    (==) = jrecordEquals

instance JavaObjectClass ArrayAI where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.ai.ArrayAI"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicAI.BasicAI) a => JavaFieldOf.JFieldOf n ArrayAI a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))) => JavaFieldOf.JFieldOf "artificialIntelligenceInterfaceArray" ArrayAI a where
    jfieldOf object = object.artificialIntelligenceInterfaceArray

newRecord_ :: IO ArrayAI
newRecord_ = do
    base <- BasicAI.newRecord_
    let header_ = base.header_
    artificialIntelligenceInterfaceArray <- newIORef javaNull
    let this = ArrayAI header_ base artificialIntelligenceInterfaceArray
    jregisterLevel header_ this
    jregisterMethod header_ "processAI" (\() -> processAI_impl this)
    jregisterMethod header_ "getArtificialIntelligenceInterface" (\() -> getArtificialIntelligenceInterface_impl this)
    pure this

initFields_ :: ArrayAI -> IO ()
initFields_ this = do
    pure ()

new_3 :: JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface) -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO ArrayAI
new_3 artificialIntelligenceInterface ownerLayerInterface gameInput = do
    this <- newRecord_
    init_3 this artificialIntelligenceInterface ownerLayerInterface gameInput
    pure this

init_3 :: ArrayAI -> JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface) -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO ()
init_3 this artificialIntelligenceInterface ownerLayerInterface gameInput = do
        BasicAI.init_2 this.base (ownerLayerInterface) (gameInput)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).artificialIntelligenceInterfaceArray (artificialIntelligenceInterface)
        pure ()


-- throws Exception
processAI :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI object_ a1 = jmethod object_ "processAI" (\() -> (processAI_impl (javaCast object_ :: ArrayAI))) () a1

processAI_super :: (JavaObjectClass this_) => this_ -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_super object_ a1 = (processAI_impl (javaCast object_ :: ArrayAI)) a1

processAI_impl :: ArrayAI -> AllBinaryLayerManager.AllBinaryLayerManager -> IO (())
processAI_impl this allBinaryLayerManager = do
        size <- jpure ((jlength (jget (this).artificialIntelligenceInterfaceArray)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (ArtificialIntelligenceInterface.processAI ((jindex ((jget (this).artificialIntelligenceInterfaceArray)) (index))) allBinaryLayerManager)
        pure ()


getArtificialIntelligenceInterface :: (JavaObjectClass this_) => this_ -> IO (JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))
getArtificialIntelligenceInterface object_ = jmethod object_ "getArtificialIntelligenceInterface" (\() -> (getArtificialIntelligenceInterface_impl (javaCast object_ :: ArrayAI))) ()

getArtificialIntelligenceInterface_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))
getArtificialIntelligenceInterface_super object_ = (getArtificialIntelligenceInterface_impl (javaCast object_ :: ArrayAI))

getArtificialIntelligenceInterface_impl :: ArrayAI -> IO (JavaArray (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))
getArtificialIntelligenceInterface_impl this = do
        jpure ((jget (this).artificialIntelligenceInterfaceArray))



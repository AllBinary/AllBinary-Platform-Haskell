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
-- package org.allbinary.game.input
module ScrollMapGameInputProcessor (module ScrollMapGameInputProcessor, module GameInputProcessor) where

import GameInputProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, scrollMapPlayerGameInput)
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
import qualified ScrollMapPlayerGameInput -- same package or java.lang
import qualified GameInputProcessor

default (Int, Int64, Double)

data ScrollMapGameInputProcessor = ScrollMapGameInputProcessor
    { header_ :: JavaHeader
    , base :: GameInputProcessor.GameInputProcessor
    , scrollMapPlayerGameInput :: IORef (ScrollMapPlayerGameInput.ScrollMapPlayerGameInput)
    }

instance JavaNull ScrollMapGameInputProcessor where
    javaNull = javaNullRecord "ScrollMapGameInputProcessor"

instance JavaEquals ScrollMapGameInputProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScrollMapGameInputProcessor where
    (==) = jrecordEquals

instance JavaObjectClass ScrollMapGameInputProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.ScrollMapGameInputProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GameInputProcessor.GameInputProcessor) a => JavaFieldOf.JFieldOf n ScrollMapGameInputProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ScrollMapPlayerGameInput.ScrollMapPlayerGameInput)) => JavaFieldOf.JFieldOf "scrollMapPlayerGameInput" ScrollMapGameInputProcessor a where
    jfieldOf object = object.scrollMapPlayerGameInput

newRecord_ :: IO ScrollMapGameInputProcessor
newRecord_ = do
    base <- GameInputProcessor.newRecord_
    let header_ = base.header_
    scrollMapPlayerGameInput <- newIORef javaNull
    let this = ScrollMapGameInputProcessor header_ base scrollMapPlayerGameInput
    jregisterLevel header_ this
    pure this

initFields_ :: ScrollMapGameInputProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: ScrollMapPlayerGameInput.ScrollMapPlayerGameInput -> IO ScrollMapGameInputProcessor
new_1 scrollMapPlayerGameInput = do
    this <- newRecord_
    init_1 this scrollMapPlayerGameInput
    pure this

init_1 :: ScrollMapGameInputProcessor -> ScrollMapPlayerGameInput.ScrollMapPlayerGameInput -> IO ()
init_1 this scrollMapPlayerGameInput = do
        GameInputProcessor.init_ this.base
        initFields_ this
        jset (this).scrollMapPlayerGameInput (scrollMapPlayerGameInput)
        pure ()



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
-- package org.allbinary.graphics.form
module TempHorizontalFormProcessor (module TempHorizontalFormProcessor, module Processor) where

import Processor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, process, process_super, process_impl, scrollCurrentSelectionForm)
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
import qualified ScrollCurrentSelectionForm -- same package or java.lang
import qualified Processor -- org.allbinary.canvas.Processor

default (Int, Int64, Double)

data TempHorizontalFormProcessor = TempHorizontalFormProcessor
    { header_ :: JavaHeader
    , base :: Processor.Processor
    , scrollCurrentSelectionForm :: IORef (ScrollCurrentSelectionForm.ScrollCurrentSelectionForm)
    }

instance JavaNull TempHorizontalFormProcessor where
    javaNull = javaNullRecord "TempHorizontalFormProcessor"

instance JavaEquals TempHorizontalFormProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TempHorizontalFormProcessor where
    (==) = jrecordEquals

instance JavaObjectClass TempHorizontalFormProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.form.TempHorizontalFormProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Processor.Processor) a => JavaFieldOf.JFieldOf n TempHorizontalFormProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ScrollCurrentSelectionForm.ScrollCurrentSelectionForm)) => JavaFieldOf.JFieldOf "scrollCurrentSelectionForm" TempHorizontalFormProcessor a where
    jfieldOf object = object.scrollCurrentSelectionForm

newRecord_ :: IO TempHorizontalFormProcessor
newRecord_ = do
    base <- Processor.newRecord_
    let header_ = base.header_
    scrollCurrentSelectionForm <- newIORef javaNull
    let this = TempHorizontalFormProcessor header_ base scrollCurrentSelectionForm
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: TempHorizontalFormProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: ScrollCurrentSelectionForm.ScrollCurrentSelectionForm -> IO TempHorizontalFormProcessor
new_1 scrollCurrentSelectionForm = do
    this <- newRecord_
    init_1 this scrollCurrentSelectionForm
    pure this

init_1 :: TempHorizontalFormProcessor -> ScrollCurrentSelectionForm.ScrollCurrentSelectionForm -> IO ()
init_1 this scrollCurrentSelectionForm = do
        Processor.init_ this.base
        initFields_ this
        jset (this).scrollCurrentSelectionForm (scrollCurrentSelectionForm)
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: TempHorizontalFormProcessor))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: TempHorizontalFormProcessor))

process_impl :: TempHorizontalFormProcessor -> IO (())
process_impl this = do
        Control.Monad.void (ScrollCurrentSelectionForm.processTempHorizontalForm ((jget (this).scrollCurrentSelectionForm)))
        assignedValue <- (Processor.getInstance)
        jset ((jget (this).scrollCurrentSelectionForm)).processor (assignedValue)
        pure ()



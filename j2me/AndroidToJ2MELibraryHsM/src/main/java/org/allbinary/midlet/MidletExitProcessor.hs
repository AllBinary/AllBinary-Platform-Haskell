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
-- package org.allbinary.midlet
module MidletExitProcessor (module MidletExitProcessor, module Processor) where

import Processor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, process, process_super, process_impl, midlet)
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
import qualified MIDlet -- javax.microedition.midlet.MIDlet
import qualified Processor -- org.allbinary.canvas.Processor

default (Int, Int64, Double)

data MidletExitProcessor = MidletExitProcessor
    { header_ :: JavaHeader
    , base :: Processor.Processor
    , midlet :: IORef (MIDlet.MIDlet)
    }

instance JavaNull MidletExitProcessor where
    javaNull = javaNullRecord "MidletExitProcessor"

instance JavaEquals MidletExitProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MidletExitProcessor where
    (==) = jrecordEquals

instance JavaObjectClass MidletExitProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.midlet.MidletExitProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Processor.Processor) a => JavaFieldOf.JFieldOf n MidletExitProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (MIDlet.MIDlet)) => JavaFieldOf.JFieldOf "midlet" MidletExitProcessor a where
    jfieldOf object = object.midlet

newRecord_ :: IO MidletExitProcessor
newRecord_ = do
    base <- Processor.newRecord_
    let header_ = base.header_
    midlet <- newIORef javaNull
    let this = MidletExitProcessor header_ base midlet
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: MidletExitProcessor -> IO ()
initFields_ this = do
    pure ()

new_1 :: MIDlet.MIDlet -> IO MidletExitProcessor
new_1 midlet = do
    this <- newRecord_
    init_1 this midlet
    pure this

init_1 :: MidletExitProcessor -> MIDlet.MIDlet -> IO ()
init_1 this midlet = do
        Processor.init_ this.base
        initFields_ this
        jset (this).midlet (midlet)
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: MidletExitProcessor))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: MidletExitProcessor))

process_impl :: MidletExitProcessor -> IO (())
process_impl this = do
        Control.Monad.void (MIDlet.exit ((jget (this).midlet)))
        pure ()



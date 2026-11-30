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
-- package org.allbinary.canvas
module Processor where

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

data Processor = Processor
    { header_ :: JavaHeader
    }

instance JavaNull Processor where
    javaNull = javaNullRecord "Processor"

instance JavaEquals Processor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Processor where
    (==) = jrecordEquals

instance JavaObjectClass Processor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.canvas.Processor"

sINGLETON :: Processor
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Processor
newRecord_ = do
    header_ <- newJavaHeader
    let this = Processor header_
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "processt" (\() -> processt_impl this)
    pure this

initFields_ :: Processor -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Processor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Processor -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (Processor)
getInstance = do
        jpure (Processor.sINGLETON)


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: Processor))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: Processor))

process_impl :: Processor -> IO (())
process_impl this = do
        pure ()


-- throws Exception
processt :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
processt object_ a1 = jmethod object_ "processt" (\() -> (processt_impl (javaCast object_ :: Processor))) () a1

processt_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (())
processt_super object_ a1 = (processt_impl (javaCast object_ :: Processor)) a1

processt_impl :: Processor -> Int64 -> IO (())
processt_impl this timeDelta = do
        pure ()



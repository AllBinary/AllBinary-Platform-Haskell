{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.thread
module NullABRunnable (module NullABRunnable, module ABRunnable) where

import ABRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, isRunning, isRunning_super, isRunning_impl, instance_)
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
import qualified ABRunnable

default (Int, Int64, Double)

data NullABRunnable = NullABRunnable
    { header_ :: JavaHeader
    , base :: ABRunnable.ABRunnable
    }

instance JavaNull NullABRunnable where
    javaNull = javaNullRecord "NullABRunnable"

instance JavaEquals NullABRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullABRunnable where
    (==) = jrecordEquals

instance JavaObjectClass NullABRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.thread.NullABRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ABRunnable.ABRunnable) a => JavaFieldOf.JFieldOf n NullABRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: NullABRunnable
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO NullABRunnable
newRecord_ = do
    base <- ABRunnable.newRecord_
    let header_ = base.header_
    let this = NullABRunnable header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "isRunning" (\() -> isRunning_impl this)
    pure this

initFields_ :: NullABRunnable -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NullABRunnable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullABRunnable -> IO ()
init_ this = do
    ABRunnable.init_ this.base
    initFields_ this


getInstance :: IO (NullABRunnable)
getInstance = do
        jpure (NullABRunnable.instance_)


isRunning :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning object_ = jmethod object_ "isRunning" (\() -> (isRunning_impl (javaCast object_ :: NullABRunnable))) ()

isRunning_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning_super object_ = (isRunning_impl (javaCast object_ :: NullABRunnable))

isRunning_impl :: NullABRunnable -> IO (Bool)
isRunning_impl this = do
        jpure (False)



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
-- package org.allbinary.thread
module SoundThreadPool where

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
import qualified ThreadPool -- same package or java.lang

default (Int, Int64, Double)

data SoundThreadPool = SoundThreadPool
    { header_ :: JavaHeader
    }

instance JavaNull SoundThreadPool where
    javaNull = javaNullRecord "SoundThreadPool"

instance JavaEquals SoundThreadPool where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SoundThreadPool where
    (==) = jrecordEquals

instance JavaObjectClass SoundThreadPool where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.thread.SoundThreadPool"

instance_ :: ThreadPool.ThreadPool
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((ThreadPool.new_3 "Sound" 1 (ThreadPool.nORMAL_PRIORITY)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO SoundThreadPool
newRecord_ = do
    header_ <- newJavaHeader
    let this = SoundThreadPool header_
    jregisterLevel header_ this
    pure this

initFields_ :: SoundThreadPool -> IO ()
initFields_ this = do
    pure ()

new_ :: IO SoundThreadPool
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: SoundThreadPool -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ThreadPool.ThreadPool)
getInstance = do
        jpure (SoundThreadPool.instance_)



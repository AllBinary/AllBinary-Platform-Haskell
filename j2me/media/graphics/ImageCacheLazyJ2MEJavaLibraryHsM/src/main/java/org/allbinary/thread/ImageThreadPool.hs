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
module ImageThreadPool (module ImageThreadPool, module ThreadPool) where

import ThreadPool hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, runTask, runTask_super, runTask_impl, startTask, startTask_super, startTask_impl, completedTask, completedTask_super, completedTask_impl, logUtil, instance_)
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
import qualified Runnable -- same package or java.lang
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ThreadPool

default (Int, Int64, Double)

data ImageThreadPool = ImageThreadPool
    { header_ :: JavaHeader
    , base :: ThreadPool.ThreadPool
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull ImageThreadPool where
    javaNull = javaNullRecord "ImageThreadPool"

instance JavaEquals ImageThreadPool where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageThreadPool where
    (==) = jrecordEquals

instance JavaObjectClass ImageThreadPool where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.thread.ImageThreadPool"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ThreadPool.ThreadPool) a => JavaFieldOf.JFieldOf n ImageThreadPool a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageThreadPool a where
    jfieldOf object = object.logUtil

instance_ :: ThreadPool.ThreadPool
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: ThreadPool.ThreadPool) (new_3 "ImageLoader" 1 (ThreadPool.nORMAL_PRIORITY))))

newRecord_ :: IO ImageThreadPool
newRecord_ = do
    base <- ThreadPool.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = ImageThreadPool header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "runTask" (\() -> runTask_impl this)
    jregisterMethod header_ "startTask" (\() -> startTask_impl this)
    jregisterMethod header_ "completedTask" (\() -> completedTask_impl this)
    pure this

initFields_ :: ImageThreadPool -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance :: IO (ThreadPool.ThreadPool)
getInstance = do
        jpure (ImageThreadPool.instance_)

new_3 :: String -> Int -> Int -> IO ImageThreadPool
new_3 poolName numThreads priority = do
    this <- newRecord_
    init_3 this poolName numThreads priority
    pure this

init_3 :: ImageThreadPool -> String -> Int -> Int -> IO ()
init_3 this poolName numThreads priority = do
        ThreadPool.init_3 this.base (poolName) (numThreads) (priority)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


runTask :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
runTask object_ a1 = jmethod object_ "runTask" (\() -> (runTask_impl (javaCast object_ :: ImageThreadPool))) () a1

runTask_super :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
runTask_super object_ a1 = (runTask_impl (javaCast object_ :: ImageThreadPool)) a1

runTask_impl :: ImageThreadPool -> Runnable.Runnable -> IO (())
runTask_impl this task = do
        Control.Monad.void (ThreadPool.runTask_super this.base task)
        pure ()


startTask :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
startTask object_ a1 = jmethod object_ "startTask" (\() -> (startTask_impl (javaCast object_ :: ImageThreadPool))) () a1

startTask_super :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
startTask_super object_ a1 = (startTask_impl (javaCast object_ :: ImageThreadPool)) a1

startTask_impl :: ImageThreadPool -> Runnable.Runnable -> IO (())
startTask_impl this task = do
        pure ()


completedTask :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
completedTask object_ a1 = jmethod object_ "completedTask" (\() -> (completedTask_impl (javaCast object_ :: ImageThreadPool))) () a1

completedTask_super :: (JavaObjectClass this_) => this_ -> Runnable.Runnable -> IO (())
completedTask_super object_ a1 = (completedTask_impl (javaCast object_ :: ImageThreadPool)) a1

completedTask_impl :: ImageThreadPool -> Runnable.Runnable -> IO (())
completedTask_impl this task = do
        pure ()



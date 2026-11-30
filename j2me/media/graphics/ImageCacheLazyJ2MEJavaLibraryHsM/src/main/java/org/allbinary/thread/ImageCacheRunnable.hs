{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
module ImageCacheRunnable (module ImageCacheRunnable, module ABRunnable) where

import ABRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, run, run_super, run_impl, jouter, imageCache)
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
import qualified ConcurrentImageLoadingProcessor -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ABRunnable

default (Int, Int64, Double)

data ImageCacheRunnable = ImageCacheRunnable
    { header_ :: JavaHeader
    , base :: ABRunnable.ABRunnable
    , jouter :: IORef (ConcurrentImageLoadingProcessor.ConcurrentImageLoadingProcessor)
    , imageCache :: IORef (ImageCache.ImageCache)
    }

instance JavaNull ImageCacheRunnable where
    javaNull = javaNullRecord "ImageCacheRunnable"

instance JavaEquals ImageCacheRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageCacheRunnable where
    (==) = jrecordEquals

instance JavaObjectClass ImageCacheRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.thread.ImageCacheRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ABRunnable.ABRunnable) a => JavaFieldOf.JFieldOf n ImageCacheRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ConcurrentImageLoadingProcessor.ConcurrentImageLoadingProcessor)) => JavaFieldOf.JFieldOf "jouter" ImageCacheRunnable a where
    jfieldOf object = object.jouter

instance (a ~ (ImageCache.ImageCache)) => JavaFieldOf.JFieldOf "imageCache" ImageCacheRunnable a where
    jfieldOf object = object.imageCache

newRecord_ :: IO ImageCacheRunnable
newRecord_ = do
    base <- ABRunnable.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    imageCache <- newIORef javaNull
    let this = ImageCacheRunnable header_ base jouter imageCache
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: ImageCacheRunnable -> IO ()
initFields_ this = do
    pure ()

new_2 :: ConcurrentImageLoadingProcessor.ConcurrentImageLoadingProcessor -> ImageCache.ImageCache -> IO ImageCacheRunnable
new_2 jouter imageCache = do
    this <- newRecord_
    init_2 this jouter imageCache
    pure this

init_2 :: ImageCacheRunnable -> ConcurrentImageLoadingProcessor.ConcurrentImageLoadingProcessor -> ImageCache.ImageCache -> IO ()
init_2 this jouter imageCache = do
        ABRunnable.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).imageCache (imageCache)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: ImageCacheRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: ImageCacheRunnable))

run_impl :: ImageCacheRunnable -> IO (())
run_impl this = do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (ABRunnable.setRunning this False)
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            Control.Monad.void (ABRunnable.setRunning this True)
            Control.Monad.void (ImageCache.waitForLoadNow ((jget (this).imageCache)))
            Control.Monad.void (ImageCache.loadImages ((jget (this).imageCache)))
            Control.Monad.void (ImageCache.loadRemainingAnimations ((jget (this).imageCache)))
            Control.Monad.void (ABRunnable.setRunning this False)
            progressCanvas <- (ProgressCanvasFactory.getInstance)
            when (Prelude.not (jget (progressCanvas).inProgress)) $ do
                Control.Monad.void (ProgressCanvas.endFromInitialLazyLoadingComplete progressCanvas)
        pure ()



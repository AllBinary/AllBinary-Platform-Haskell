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
-- package org.allbinary.graphics.canvas.transition.progress
module DismissTitleProgressBarRunnable (module DismissTitleProgressBarRunnable, module ProgressRunnable) where

import ProgressRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, run, run_super, run_impl, logUtil, zOOM_OUT_AND_IN)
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
import qualified ProgressCanvas -- same package or java.lang
import qualified SimpleProgressActivityInterface -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified TransistionTypes -- org.allbinary.animation.transition.TransistionTypes
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Activity -- android.app.Activity
import qualified ProgressRunnable

default (Int, Int64, Double)

data DismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable
    { header_ :: JavaHeader
    , base :: ProgressRunnable.ProgressRunnable
    , logUtil :: IORef (LogUtil.LogUtil)
    , zOOM_OUT_AND_IN :: IORef (JavaArray (Int))
    }

instance JavaNull DismissTitleProgressBarRunnable where
    javaNull = javaNullRecord "DismissTitleProgressBarRunnable"

instance JavaEquals DismissTitleProgressBarRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DismissTitleProgressBarRunnable where
    (==) = jrecordEquals

instance JavaObjectClass DismissTitleProgressBarRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ProgressRunnable.ProgressRunnable) a => JavaFieldOf.JFieldOf n DismissTitleProgressBarRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" DismissTitleProgressBarRunnable a where
    jfieldOf object = object.logUtil

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "zOOM_OUT_AND_IN" DismissTitleProgressBarRunnable a where
    jfieldOf object = object.zOOM_OUT_AND_IN

newRecord_ :: IO DismissTitleProgressBarRunnable
newRecord_ = do
    base <- ProgressRunnable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    zOOM_OUT_AND_IN <- newIORef javaNull
    let this = DismissTitleProgressBarRunnable header_ base logUtil zOOM_OUT_AND_IN
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: DismissTitleProgressBarRunnable -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.zOOM_OUT_AND_IN ((jarrayFromList [(jget ((jio (TransistionTypes.getInstance))).zOOM_OUT), (jget ((jio (TransistionTypes.getInstance))).zOOM_IN)] :: JavaArray Int))
    pure ()

new_2 :: Activity.Activity -> ProgressCanvas.ProgressCanvas -> IO DismissTitleProgressBarRunnable
new_2 midletActivity progressCanvas = do
    this <- newRecord_
    init_2 this midletActivity progressCanvas
    pure this

init_2 :: DismissTitleProgressBarRunnable -> Activity.Activity -> ProgressCanvas.ProgressCanvas -> IO ()
init_2 this midletActivity progressCanvas = do
        ProgressRunnable.init_2 this.base (midletActivity) (progressCanvas)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: DismissTitleProgressBarRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: DismissTitleProgressBarRunnable))

run_impl :: DismissTitleProgressBarRunnable -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            Control.Monad.void (SimpleProgressActivityInterface.onDismissProgress ((jget (this).base.midletActivity)) (jget (this).zOOM_OUT_AND_IN))
        pure ()



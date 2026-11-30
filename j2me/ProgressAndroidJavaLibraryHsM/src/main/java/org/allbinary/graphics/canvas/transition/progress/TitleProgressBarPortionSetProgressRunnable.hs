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
module TitleProgressBarPortionSetProgressRunnable (module TitleProgressBarPortionSetProgressRunnable, module ProgressRunnable) where

import ProgressRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, run, run_super, run_impl, logUtil)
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
import qualified AndroidBasicTitleProgressBar -- same package or java.lang
import qualified SimpleProgressActivityInterface -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified Activity -- android.app.Activity
import qualified ProgressRunnable

default (Int, Int64, Double)

data TitleProgressBarPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable
    { header_ :: JavaHeader
    , base :: ProgressRunnable.ProgressRunnable
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull TitleProgressBarPortionSetProgressRunnable where
    javaNull = javaNullRecord "TitleProgressBarPortionSetProgressRunnable"

instance JavaEquals TitleProgressBarPortionSetProgressRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TitleProgressBarPortionSetProgressRunnable where
    (==) = jrecordEquals

instance JavaObjectClass TitleProgressBarPortionSetProgressRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ProgressRunnable.ProgressRunnable) a => JavaFieldOf.JFieldOf n TitleProgressBarPortionSetProgressRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TitleProgressBarPortionSetProgressRunnable a where
    jfieldOf object = object.logUtil

newRecord_ :: IO TitleProgressBarPortionSetProgressRunnable
newRecord_ = do
    base <- ProgressRunnable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = TitleProgressBarPortionSetProgressRunnable header_ base logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: TitleProgressBarPortionSetProgressRunnable -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: Activity.Activity -> ProgressCanvas.ProgressCanvas -> IO TitleProgressBarPortionSetProgressRunnable
new_2 midletActivity progressCanvas = do
    this <- newRecord_
    init_2 this midletActivity progressCanvas
    pure this

init_2 :: TitleProgressBarPortionSetProgressRunnable -> Activity.Activity -> ProgressCanvas.ProgressCanvas -> IO ()
init_2 this midletActivity progressCanvas = do
        ProgressRunnable.init_2 this.base (midletActivity) (progressCanvas)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: TitleProgressBarPortionSetProgressRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: TitleProgressBarPortionSetProgressRunnable))

run_impl :: TitleProgressBarPortionSetProgressRunnable -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            progressCanvas <- jpure ((javaCast (jget (this).base.progressCanvas) :: AndroidBasicTitleProgressBar.AndroidBasicTitleProgressBar))
            Control.Monad.void (SimpleProgressActivityInterface.onSetProgress ((jget (this).base.midletActivity)) (Prelude.truncate (((jio (ProgressCanvas.getValue ((jget (this).base.progressCanvas)))) + ((jio (ProgressCanvas.getMaxValue ((jget (this).base.progressCanvas)))) / (Prelude.fromIntegral (jio (AndroidBasicTitleProgressBar.getPortion progressCanvas))))))) (jio (ProgressCanvas.getText ((jget (this).base.progressCanvas)))))
        pure ()



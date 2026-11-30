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
-- package org.allbinary.game.displayable.canvas
module GameCanvasRunnable (module GameCanvasRunnable, module GameRunnable) where

import GameRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, run, run_super, run_impl, processLoopSleep, processLoopSleep_super, processLoopSleep_impl, logUtil, gameTickDisplayInfoSingleton, allBinaryGameCanvas, gameTickTimeDelayHelper)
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
import qualified AllBinaryGameCanvas -- same package or java.lang
import qualified TimeDelayHelper -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified GameRunnable

default (Int, Int64, Double)

data GameCanvasRunnable = GameCanvasRunnable
    { header_ :: JavaHeader
    , base :: GameRunnable.GameRunnable
    , logUtil :: IORef (LogUtil.LogUtil)
    , gameTickDisplayInfoSingleton :: IORef (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)
    , allBinaryGameCanvas :: IORef (AllBinaryGameCanvas.AllBinaryGameCanvas)
    , gameTickTimeDelayHelper :: IORef (GameTickTimeDelayHelper.GameTickTimeDelayHelper)
    }

instance JavaNull GameCanvasRunnable where
    javaNull = javaNullRecord "GameCanvasRunnable"

instance JavaEquals GameCanvasRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GameCanvasRunnable where
    (==) = jrecordEquals

instance JavaObjectClass GameCanvasRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.displayable.canvas.GameCanvasRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GameRunnable.GameRunnable) a => JavaFieldOf.JFieldOf n GameCanvasRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GameCanvasRunnable a where
    jfieldOf object = object.logUtil

instance (a ~ (GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton)) => JavaFieldOf.JFieldOf "gameTickDisplayInfoSingleton" GameCanvasRunnable a where
    jfieldOf object = object.gameTickDisplayInfoSingleton

instance (a ~ (AllBinaryGameCanvas.AllBinaryGameCanvas)) => JavaFieldOf.JFieldOf "allBinaryGameCanvas" GameCanvasRunnable a where
    jfieldOf object = object.allBinaryGameCanvas

instance (a ~ (GameTickTimeDelayHelper.GameTickTimeDelayHelper)) => JavaFieldOf.JFieldOf "gameTickTimeDelayHelper" GameCanvasRunnable a where
    jfieldOf object = object.gameTickTimeDelayHelper

newRecord_ :: IO GameCanvasRunnable
newRecord_ = do
    base <- GameRunnable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    gameTickDisplayInfoSingleton <- newIORef javaNull
    allBinaryGameCanvas <- newIORef javaNull
    gameTickTimeDelayHelper <- newIORef javaNull
    let this = GameCanvasRunnable header_ base logUtil gameTickDisplayInfoSingleton allBinaryGameCanvas gameTickTimeDelayHelper
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    jregisterMethod header_ "processLoopSleep" (\() -> processLoopSleep_impl this)
    pure this

initFields_ :: GameCanvasRunnable -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.gameTickDisplayInfoSingleton =<< (GameTickDisplayInfoSingleton.getInstance)
    jset this.gameTickTimeDelayHelper =<< (GameTickTimeDelayHelperFactory.getInstance)
    pure ()

new_1 :: AllBinaryGameCanvas.AllBinaryGameCanvas -> IO GameCanvasRunnable
new_1 allBinaryGameCanvas = do
    this <- newRecord_
    init_1 this allBinaryGameCanvas
    pure this

init_1 :: GameCanvasRunnable -> AllBinaryGameCanvas.AllBinaryGameCanvas -> IO ()
init_1 this allBinaryGameCanvas = do
        GameRunnable.init_ this.base
        initFields_ this
        jset (this).allBinaryGameCanvas (allBinaryGameCanvas)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: GameCanvasRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: GameCanvasRunnable))

run_impl :: GameCanvasRunnable -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            Control.Monad.void (TimeDelayHelper.setStartTime ((jio (AllBinaryGameCanvas.getLoopTimeHelperP ((jget (this).allBinaryGameCanvas))))) (jio (GameTickTimeDelayHelper.setStartTime ((jget (this).gameTickTimeDelayHelper)))))
            Control.Monad.void (GameTickDisplayInfoSingleton.update ((jget (this).gameTickDisplayInfoSingleton)))
            Control.Monad.void (AllBinaryGameCanvas.processGame ((jget (this).allBinaryGameCanvas)))
        pure ()


-- throws Exception
processLoopSleep :: (JavaObjectClass this_) => this_ -> IO (())
processLoopSleep object_ = jmethod object_ "processLoopSleep" (\() -> (processLoopSleep_impl (javaCast object_ :: GameCanvasRunnable))) ()

processLoopSleep_super :: (JavaObjectClass this_) => this_ -> IO (())
processLoopSleep_super object_ = (processLoopSleep_impl (javaCast object_ :: GameCanvasRunnable))

processLoopSleep_impl :: GameCanvasRunnable -> IO (())
processLoopSleep_impl this = do
        Control.Monad.void (AllBinaryGameCanvas.processLoopSleep ((jget (this).allBinaryGameCanvas)))
        pure ()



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
-- package org.allbinary.game.input
module MapSelectionRunnable (module MapSelectionRunnable, module ABRunnable) where

import ABRunnable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, run, run_super, run_impl, jouter, inputProcessor)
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
import qualified MapSelectionGameInputProcessor -- same package or java.lang
import qualified PlayerQueue -- same package or java.lang
import qualified PreGameScrollSelectionForm -- same package or java.lang
import qualified GameInfo -- same package or java.lang
import qualified AllBinaryGameLayerManager -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified BaseRaceTrackGeographicMap -- same package or java.lang
import qualified SimpleGeographicMap -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified LockedFeatureNotificationUtil -- org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
import qualified LockedUtil -- org.allbinary.logic.system.security.licensing.LockedUtil
import qualified Processor -- org.allbinary.canvas.Processor
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified PreGameSelectorPaintable -- org.allbinary.game.displayable.canvas.PreGameSelectorPaintable
import qualified GameKeyEventHandler -- org.allbinary.game.input.event.GameKeyEventHandler
import qualified GameKeyEventUtil -- org.allbinary.game.input.event.GameKeyEventUtil
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified SecondaryPlayerQueueFactory -- org.allbinary.media.audio.SecondaryPlayerQueueFactory
import qualified SelectSound -- org.allbinary.media.audio.SelectSound
import qualified MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface -- org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
import qualified ABRunnable -- org.allbinary.thread.ABRunnable
import qualified ThreadObjectUtil -- org.allbinary.thread.ThreadObjectUtil
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper

default (Int, Int64, Double)

data MapSelectionRunnable = MapSelectionRunnable
    { header_ :: JavaHeader
    , base :: ABRunnable.ABRunnable
    , jouter :: IORef (MapSelectionGameInputProcessor.MapSelectionGameInputProcessor)
    , inputProcessor :: IORef (MapSelectionGameInputProcessor.MapSelectionGameInputProcessor)
    }

instance JavaNull MapSelectionRunnable where
    javaNull = javaNullRecord "MapSelectionRunnable"

instance JavaEquals MapSelectionRunnable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MapSelectionRunnable where
    (==) = jrecordEquals

instance JavaObjectClass MapSelectionRunnable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.MapSelectionRunnable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ABRunnable.ABRunnable) a => JavaFieldOf.JFieldOf n MapSelectionRunnable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (MapSelectionGameInputProcessor.MapSelectionGameInputProcessor)) => JavaFieldOf.JFieldOf "jouter" MapSelectionRunnable a where
    jfieldOf object = object.jouter

instance (a ~ (MapSelectionGameInputProcessor.MapSelectionGameInputProcessor)) => JavaFieldOf.JFieldOf "inputProcessor" MapSelectionRunnable a where
    jfieldOf object = object.inputProcessor

newRecord_ :: IO MapSelectionRunnable
newRecord_ = do
    base <- ABRunnable.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    inputProcessor <- newIORef javaNull
    let this = MapSelectionRunnable header_ base jouter inputProcessor
    jregisterLevel header_ this
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: MapSelectionRunnable -> IO ()
initFields_ this = do
    pure ()

new_2 :: MapSelectionGameInputProcessor.MapSelectionGameInputProcessor -> MapSelectionGameInputProcessor.MapSelectionGameInputProcessor -> IO MapSelectionRunnable
new_2 jouter inputProcessor = do
    this <- newRecord_
    init_2 this jouter inputProcessor
    pure this

init_2 :: MapSelectionRunnable -> MapSelectionGameInputProcessor.MapSelectionGameInputProcessor -> MapSelectionGameInputProcessor.MapSelectionGameInputProcessor -> IO ()
init_2 this jouter inputProcessor = do
        ABRunnable.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).inputProcessor (inputProcessor)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: MapSelectionRunnable))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: MapSelectionRunnable))

run_impl :: MapSelectionRunnable -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (ABRunnable.setRunning this False)
            logUtil <- (LogUtil.getInstance)
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) this (jget (commonStrings).rUN) e)
            ) $ do
            Control.Monad.void (ABRunnable.setRunning this True)
            Control.Monad.void (PlayerQueue.add ((jio (SecondaryPlayerQueueFactory.getInstance))) (jio (SelectSound.getInstance)))
            track <- jpure (((jio (PreGameScrollSelectionForm.getSelectedIndex ((jio (PreGameSelectorPaintable.getPreGameSelectionForm ((jget ((jget (this).inputProcessor)).preGameSelectorPaintable))))))) + 1))
            wave <- (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack ((jget ((jget (this).inputProcessor)).raceTrackGeographicMapInterfaceFactoryInterface)) track)
            Control.Monad.void (GameInfo.setCurrentLevel ((jio (AllBinaryGameLayerManager.getGameInfo ((jio (AllBinaryGameCanvas.getLayerManager ((jget ((jget (this).inputProcessor)).gameCanvas)))))))) wave)
            Control.Monad.void (AllBinaryGameCanvas.buildGameInit ((jget ((jget (this).inputProcessor)).gameCanvas)) False)
            Control.Monad.void (GameKeyEventHandler.removeListener ((jio (GameKeyEventHandler.getInstance))) (javaCast (jio (MapSelectionGameInputProcessor.getPlayerGameInput ((jget (this).inputProcessor))))))
            Control.Monad.void (ABRunnable.setRunning this False)
        pure ()



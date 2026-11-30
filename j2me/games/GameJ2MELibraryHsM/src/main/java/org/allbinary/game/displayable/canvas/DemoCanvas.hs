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
module DemoCanvas (module DemoCanvas, module RunnableCanvas) where

import RunnableCanvas hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, onEvent, onEvent_super, onEvent_impl, onDisplayChangeEvent, onDisplayChangeEvent_super, onDisplayChangeEvent_impl, getCustomCommands, getCustomCommands_super, getCustomCommands_impl, initCommands, initCommands_super, initCommands_impl, initPostPaint, initPostPaint_super, initPostPaint_impl, mediaInit, mediaInit_super, mediaInit_impl, itemStateChanged, itemStateChanged_super, itemStateChanged_impl, initMenu, initMenu_super, initMenu_impl, open, open_super, open_impl, close, close_super, close_impl, getSourceId, getSourceId_super, getSourceId_impl, keyPressed, keyPressed_super, keyPressed_impl, keyReleased, keyReleased_super, keyReleased_impl, keyRepeated, keyRepeated_super, keyRepeated_impl, keyPressedByDevice, keyPressedByDevice_super, keyPressedByDevice_impl, keyReleasedByDevice, keyReleasedByDevice_super, keyReleasedByDevice_impl, keyRepeatedByDevice, keyRepeatedByDevice_super, keyRepeatedByDevice_impl, addGameKeyEvent, addGameKeyEvent_super, addGameKeyEvent_impl, removeGameKeyEvent, removeGameKeyEvent_super, removeGameKeyEvent_impl, pause, pause_super, pause_impl, unPause, unPause_super, unPause_impl, isPausable, isPausable_super, isPausable_impl, isGameOver, isGameOver_super, isGameOver_impl, setLoadStateHashtable, setLoadStateHashtable_super, setLoadStateHashtable_impl, getLoadStateHashtable, getLoadStateHashtable_super, getLoadStateHashtable_impl, getCurrentStateHashtable, getCurrentStateHashtable_super, getCurrentStateHashtable_impl, setHighScoreSubmitted, setHighScoreSubmitted_super, setHighScoreSubmitted_impl, paint, paint_super, paint_impl, paintThreed, paintThreed_super, paintThreed_impl, processGameOver, processGameOver_super, processGameOver_impl, demoStateChange, demoStateChange_super, demoStateChange_impl, updateDemoState, updateDemoState_super, updateDemoState_impl, getNextRandom, getNextRandom_super, getNextRandom_impl, createGameLayerManager, createGameLayerManager_super, createGameLayerManager_impl, createRunnable, createRunnable_super, createRunnable_impl, create, create_super, create_impl, start, start_super, start_impl, preDemoProcess, preDemoProcess_super, preDemoProcess_impl, process, process_super, process_impl, startDemoGame, startDemoGame_super, startDemoGame_impl, stopGameDemo, stopGameDemo_super, stopGameDemo_impl, showGamePaintable, showGamePaintable_super, showGamePaintable_impl, isReadyForStateChange, isReadyForStateChange_super, isReadyForStateChange_impl, processGame, processGame_super, processGame_impl, run, run_super, run_impl, run3, run3_super, run3_impl, setRunning, setRunning_super, setRunning_impl, end, end_super, end_impl, setGameState, setGameState_super, setGameState_impl, getGameState, getGameState_super, getGameState_impl, getGameCanvasRunnableInterface, getGameCanvasRunnableInterface_super, getGameCanvasRunnableInterface_impl, isDemoLoading, isDemoLoading_super, isDemoLoading_impl, getState, getState_super, getState_impl, setState, setState_super, setState_impl, isHighScoreSubmitted, isHighScoreSubmitted_super, isHighScoreSubmitted_impl, getRealHighScoresPaintable, getRealHighScoresPaintable_super, getRealHighScoresPaintable_impl, setSpecialAnimationInterface, setSpecialAnimationInterface_super, setSpecialAnimationInterface_impl, getSpecialAnimationInterface, getSpecialAnimationInterface_super, getSpecialAnimationInterface_impl, setPaintableInterface, setPaintableInterface_super, setPaintableInterface_impl, getPaintableInterface, getPaintableInterface_super, getPaintableInterface_impl, setDefaultPaintableInterface, setDefaultPaintableInterface_super, setDefaultPaintableInterface_impl, getDefaultPaintableInterface, getDefaultPaintableInterface_super, getDefaultPaintableInterface_impl, getHighScoresFactoryInterface, getHighScoresFactoryInterface_super, getHighScoresFactoryInterface_impl, setMenuInputProcessor, setMenuInputProcessor_super, setMenuInputProcessor_impl, getMenuInputProcessor, getMenuInputProcessor_super, getMenuInputProcessor_impl, getMenuForm, getMenuForm_super, getMenuForm_impl, setMenuForm, setMenuForm_super, setMenuForm_impl, isInitialized, isInitialized_super, isInitialized_impl, getOverlayPaintable, getOverlayPaintable_super, getOverlayPaintable_impl, setBasicGameDemoPaintable, setBasicGameDemoPaintable_super, setBasicGameDemoPaintable_impl, getBasicGameDemoPaintable, getBasicGameDemoPaintable_super, getBasicGameDemoPaintable_impl, setTempWait, setTempWait_super, setTempWait_impl, getTempWait, getTempWait_super, getTempWait_impl, isSingleThread, isSingleThread_super, isSingleThread_impl, isRunningInAnotherThread, isRunningInAnotherThread_super, isRunningInAnotherThread_impl, getGameInitializationInterfaceFactoryInterface, getGameInitializationInterfaceFactoryInterface_super, getGameInitializationInterfaceFactoryInterface_impl, getType, getType_super, getType_impl, getTitle, getTitle_super, getTitle_impl, isPaused, isPaused_super, isPaused_impl, basicColorFactory, myCommandsFactory, gameAdStateFactory, gameInputStrings, gameStateFactory, threadFactoryUtil, formUtil, fullscreenPaintable, basicGameDemoPaintable, specialAnimationInterface, paintedSpecialAnimationInterface, fullScreenUtil, gameCanvas, highScoresHelper, realHighScoresPaintable, highScoresPaintable, state, canvasThread, timeDelayHelper, basicColor, abeClientInformation, highScoresFactoryInterface, menuInputProcessor, menuForm, gameInitializationInterfaceFactoryInterface, initialized, demoGameRunnable, defaultPaintableInterface, paintableInterface, overlayPaintable, progressPaintable, tempWait, inputToGameKeyMapping, gameRunnable, id, isSingleKeyRepeatableProcessing, nONE, gameKeyEventFactory, lastKeyNotMapped, sET_STATE, bOT_GAME_STATS, baseGameStatistics, tYPE)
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
import qualified FormUtil -- same package or java.lang
import qualified NullGameCanvas -- same package or java.lang
import qualified AllBinaryGameCanvas -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified NoMenuInputProcessor -- same package or java.lang
import qualified BasicMenuInputProcessor -- same package or java.lang
import qualified DemoGameStartupRunnable -- same package or java.lang
import qualified NullWaitGameRunnable -- same package or java.lang
import qualified GameRunnable -- same package or java.lang
import qualified GameInputMappingCanvas -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified DemoLimitedCommandTextItemArrayFactory -- same package or java.lang
import qualified CommandFormInputProcessor -- same package or java.lang
import qualified DemoCanvasProgressUtil -- same package or java.lang
import qualified DemoGameRunnable -- same package or java.lang
import qualified GameCanvasRunnable -- same package or java.lang
import qualified HighScoresHelperBaseInterface -- same package or java.lang
import qualified StdUtil -- same package or java.lang
import qualified CommonLabels -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified CanvasStrings -- same package or java.lang
import qualified DisplayInfoSingleton -- same package or java.lang
import qualified PersistentInputMapping -- same package or java.lang
import qualified GenericOperatingSystem -- same package or java.lang
import qualified PlayerQueue -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified PlayerGameInput -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified BaseChangedGameFeatureListener -- same package or java.lang
import qualified GameMidlet -- same package or java.lang
import qualified ProgressMidlet -- same package or java.lang
import qualified AllBinaryMidlet -- same package or java.lang
import qualified GameCommandCanvas -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified PaintableForm -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Form -- same package or java.lang
import qualified Command -- javax.microedition.lcdui.Command
import qualified CommandListener -- javax.microedition.lcdui.CommandListener
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified LcduiItem -- javax.microedition.lcdui.LcduiItem
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified Animation -- org.allbinary.animation.Animation
import qualified IndexedAnimationBehavior -- org.allbinary.animation.IndexedAnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameAdStateFactory -- org.allbinary.business.advertisement.GameAdStateFactory
import qualified BaseGameStatistics -- org.allbinary.canvas.BaseGameStatistics
import qualified CustomGameMenuUtil -- org.allbinary.canvas.CustomGameMenuUtil
import qualified FullScreenUtil -- org.allbinary.canvas.FullScreenUtil
import qualified GameStatisticsFactory -- org.allbinary.canvas.GameStatisticsFactory
import qualified RunnableCanvas -- org.allbinary.canvas.RunnableCanvas
import qualified GameAdState -- org.allbinary.game.GameAdState
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified ChangedGameFeatureListener -- org.allbinary.game.configuration.event.ChangedGameFeatureListener
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified InputFeatureFactory -- org.allbinary.game.configuration.feature.InputFeatureFactory
import qualified MainFeatureFactory -- org.allbinary.game.configuration.feature.MainFeatureFactory
import qualified BasicBuildGameInitializerFactory -- org.allbinary.game.init.BasicBuildGameInitializerFactory
import qualified GameInitializationUtil -- org.allbinary.game.init.GameInitializationUtil
import qualified GameInputStrings -- org.allbinary.game.input.GameInputStrings
import qualified GameKey -- org.allbinary.game.input.GameKey
import qualified GameKeyFactory -- org.allbinary.game.input.GameKeyFactory
import qualified PlatformInputMappingFactory -- org.allbinary.game.input.PlatformInputMappingFactory
import qualified DownGameKeyEventHandler -- org.allbinary.game.input.event.DownGameKeyEventHandler
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GameKeyEventFactory -- org.allbinary.game.input.event.GameKeyEventFactory
import qualified GameKeyEventHandler -- org.allbinary.game.input.event.GameKeyEventHandler
import qualified UpGameKeyEventHandler -- org.allbinary.game.input.event.UpGameKeyEventHandler
import qualified InputToGameKeyMapping -- org.allbinary.game.input.mapping.InputToGameKeyMapping
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified SWTUtil -- org.allbinary.game.layer.SWTUtil
import qualified DemoGameMidlet -- org.allbinary.game.midlet.DemoGameMidlet
import qualified HighScoreCommands -- org.allbinary.game.score.HighScoreCommands
import qualified HighScores -- org.allbinary.game.score.HighScores
import qualified HighScoresFactoryInterface -- org.allbinary.game.score.HighScoresFactoryInterface
import qualified HighScoresHelper -- org.allbinary.game.score.HighScoresHelper
import qualified HighScoresHelperBase -- org.allbinary.game.score.HighScoresHelperBase
import qualified HighScoresPaintable -- org.allbinary.game.score.HighScoresPaintable
import qualified NullHighScoresSingletonFactory -- org.allbinary.game.score.NullHighScoresSingletonFactory
import qualified GameState -- org.allbinary.game.state.GameState
import qualified GameStateFactory -- org.allbinary.game.state.GameStateFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ResizableListenerHandler -- org.allbinary.graphics.ResizableListenerHandler
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified DisplayChangeEvent -- org.allbinary.graphics.displayable.event.DisplayChangeEvent
import qualified DisplayChangeEventHandler -- org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
import qualified DisplayChangeEventListener -- org.allbinary.graphics.displayable.event.DisplayChangeEventListener
import qualified FullScreenPaintableFactory -- org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory
import qualified CommandCurrentSelectionFormFactory -- org.allbinary.graphics.form.CommandCurrentSelectionFormFactory
import qualified FormType -- org.allbinary.graphics.form.FormType
import qualified FormTypeFactory -- org.allbinary.graphics.form.FormTypeFactory
import qualified ScrollSelectionForm -- org.allbinary.graphics.form.ScrollSelectionForm
import qualified ScrollSelectionFormNoneFactory -- org.allbinary.graphics.form.ScrollSelectionFormNoneFactory
import qualified CommandTextItemArrayFactory -- org.allbinary.graphics.form.item.CommandTextItemArrayFactory
import qualified ABCustomItem -- org.allbinary.graphics.form.item.ABCustomItem
import qualified CurrentDisplayableFactory -- org.allbinary.graphics.opengles.CurrentDisplayableFactory
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified OpenGLFeatureUtil -- org.allbinary.graphics.opengles.OpenGLFeatureUtil
import qualified OpenGLThreadUtil -- org.allbinary.graphics.opengles.OpenGLThreadUtil
import qualified InitUpdatePaintable -- org.allbinary.graphics.paint.InitUpdatePaintable
import qualified NullPaintable -- org.allbinary.graphics.paint.NullPaintable
import qualified Paintable -- org.allbinary.graphics.paint.Paintable
import qualified PaintableInterface -- org.allbinary.graphics.paint.PaintableInterface
import qualified StatePaintable -- org.allbinary.graphics.paint.StatePaintable
import qualified StatePaintableFactory -- org.allbinary.graphics.paint.StatePaintableFactory
import qualified BasicMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified OperatingSystemFactory -- org.allbinary.logic.system.os.OperatingSystemFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified InApplicationPurchaseFactory -- org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory
import qualified LockableFeature -- org.allbinary.logic.system.security.licensing.LockableFeature
import qualified LockableFeatureFactory -- org.allbinary.logic.system.security.licensing.LockableFeatureFactory
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified EventStrings -- org.allbinary.logic.util.event.EventStrings
import qualified AllBinaryMediaManager -- org.allbinary.media.audio.AllBinaryMediaManager
import qualified EarlySoundsFactory -- org.allbinary.media.audio.EarlySoundsFactory
import qualified PrimaryPlayerQueueFactory -- org.allbinary.media.audio.PrimaryPlayerQueueFactory
import qualified SecondaryPlayerQueueFactory -- org.allbinary.media.audio.SecondaryPlayerQueueFactory
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified NullThread -- org.allbinary.thread.NullThread
import qualified ThreadFactoryUtil -- org.allbinary.thread.ThreadFactoryUtil
import qualified ThreadUtil -- org.allbinary.thread.ThreadUtil
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified GameCanvasRunnableInterface
import qualified MenuListener
import qualified DemoPaintableInterface

default (Int, Int64, Double)

-- implements GameCanvasRunnableInterface
-- implements MenuListener
-- implements DisplayChangeEventListener
-- implements DemoPaintableInterface
data DemoCanvas = DemoCanvas
    { header_ :: JavaHeader
    , base :: RunnableCanvas.RunnableCanvas
    , basicColorFactory :: IORef (BasicColorFactory.BasicColorFactory)
    , myCommandsFactory :: IORef (MyCommandsFactory.MyCommandsFactory)
    , gameAdStateFactory :: IORef (GameAdStateFactory.GameAdStateFactory)
    , gameInputStrings :: IORef (GameInputStrings.GameInputStrings)
    , gameStateFactory :: IORef (GameStateFactory.GameStateFactory)
    , threadFactoryUtil :: IORef (ThreadFactoryUtil.ThreadFactoryUtil)
    , formUtil :: IORef (FormUtil.FormUtil)
    , fullscreenPaintable :: IORef (Paintable.Paintable)
    , basicGameDemoPaintable :: IORef (StatePaintable.StatePaintable)
    , specialAnimationInterface :: IORef (SpecialAnimation.SpecialAnimation)
    , paintedSpecialAnimationInterface :: IORef (Animation.Animation)
    , fullScreenUtil :: IORef (FullScreenUtil.FullScreenUtil)
    , gameCanvas :: IORef (AllBinaryGameCanvas.AllBinaryGameCanvas)
    , highScoresHelper :: IORef (HighScoresHelperBase.HighScoresHelperBase)
    , realHighScoresPaintable :: IORef (HighScoresPaintable.HighScoresPaintable)
    , highScoresPaintable :: IORef (Paintable.Paintable)
    , state :: IORef (Int)
    , canvasThread :: IORef (Thread.Thread)
    , timeDelayHelper :: IORef (TimeDelayHelper.TimeDelayHelper)
    , basicColor :: IORef (BasicColor.BasicColor)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , highScoresFactoryInterface :: IORef (HighScoresFactoryInterface.HighScoresFactoryInterface)
    , menuInputProcessor :: IORef (BasicMenuInputProcessor.BasicMenuInputProcessor)
    , menuForm :: IORef (ScrollSelectionForm.ScrollSelectionForm)
    , gameInitializationInterfaceFactoryInterface :: IORef (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory)
    , initialized :: IORef (Bool)
    , demoGameRunnable :: IORef (DemoGameStartupRunnable.DemoGameStartupRunnable)
    , defaultPaintableInterface :: IORef (Paintable.Paintable)
    , paintableInterface :: IORef (PaintableInterface.PaintableInterface)
    , overlayPaintable :: IORef (InitUpdatePaintable.InitUpdatePaintable)
    , progressPaintable :: IORef (PaintableInterface.PaintableInterface)
    , tempWait :: IORef (Int)
    , inputToGameKeyMapping :: IORef (InputToGameKeyMapping.InputToGameKeyMapping)
    , gameRunnable :: IORef (GameRunnable.GameRunnable)
    , isSingleKeyRepeatableProcessing :: IORef (Bool)
    , nONE :: IORef (GameKey.GameKey)
    , gameKeyEventFactory :: IORef (GameKeyEventFactory.GameKeyEventFactory)
    , lastKeyNotMapped :: IORef (Int)
    , sET_STATE :: IORef (String)
    , baseGameStatistics :: IORef (BaseGameStatistics.BaseGameStatistics)
    }

instance JavaNull DemoCanvas where
    javaNull = javaNullRecord "DemoCanvas"

instance JavaEquals DemoCanvas where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DemoCanvas where
    (==) = jrecordEquals

instance JavaObjectClass DemoCanvas where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.displayable.canvas.DemoCanvas"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (RunnableCanvas.RunnableCanvas) a => JavaFieldOf.JFieldOf n DemoCanvas a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (BasicColorFactory.BasicColorFactory)) => JavaFieldOf.JFieldOf "basicColorFactory" DemoCanvas a where
    jfieldOf object = object.basicColorFactory

instance (a ~ (MyCommandsFactory.MyCommandsFactory)) => JavaFieldOf.JFieldOf "myCommandsFactory" DemoCanvas a where
    jfieldOf object = object.myCommandsFactory

instance (a ~ (GameAdStateFactory.GameAdStateFactory)) => JavaFieldOf.JFieldOf "gameAdStateFactory" DemoCanvas a where
    jfieldOf object = object.gameAdStateFactory

instance (a ~ (GameInputStrings.GameInputStrings)) => JavaFieldOf.JFieldOf "gameInputStrings" DemoCanvas a where
    jfieldOf object = object.gameInputStrings

instance (a ~ (GameStateFactory.GameStateFactory)) => JavaFieldOf.JFieldOf "gameStateFactory" DemoCanvas a where
    jfieldOf object = object.gameStateFactory

instance (a ~ (ThreadFactoryUtil.ThreadFactoryUtil)) => JavaFieldOf.JFieldOf "threadFactoryUtil" DemoCanvas a where
    jfieldOf object = object.threadFactoryUtil

instance (a ~ (FormUtil.FormUtil)) => JavaFieldOf.JFieldOf "formUtil" DemoCanvas a where
    jfieldOf object = object.formUtil

instance (a ~ (Paintable.Paintable)) => JavaFieldOf.JFieldOf "fullscreenPaintable" DemoCanvas a where
    jfieldOf object = object.fullscreenPaintable

instance (a ~ (StatePaintable.StatePaintable)) => JavaFieldOf.JFieldOf "basicGameDemoPaintable" DemoCanvas a where
    jfieldOf object = object.basicGameDemoPaintable

instance (a ~ (SpecialAnimation.SpecialAnimation)) => JavaFieldOf.JFieldOf "specialAnimationInterface" DemoCanvas a where
    jfieldOf object = object.specialAnimationInterface

instance (a ~ (Animation.Animation)) => JavaFieldOf.JFieldOf "paintedSpecialAnimationInterface" DemoCanvas a where
    jfieldOf object = object.paintedSpecialAnimationInterface

instance (a ~ (FullScreenUtil.FullScreenUtil)) => JavaFieldOf.JFieldOf "fullScreenUtil" DemoCanvas a where
    jfieldOf object = object.fullScreenUtil

instance (a ~ (AllBinaryGameCanvas.AllBinaryGameCanvas)) => JavaFieldOf.JFieldOf "gameCanvas" DemoCanvas a where
    jfieldOf object = object.gameCanvas

instance (a ~ (HighScoresHelperBase.HighScoresHelperBase)) => JavaFieldOf.JFieldOf "highScoresHelper" DemoCanvas a where
    jfieldOf object = object.highScoresHelper

instance (a ~ (HighScoresPaintable.HighScoresPaintable)) => JavaFieldOf.JFieldOf "realHighScoresPaintable" DemoCanvas a where
    jfieldOf object = object.realHighScoresPaintable

instance (a ~ (Paintable.Paintable)) => JavaFieldOf.JFieldOf "highScoresPaintable" DemoCanvas a where
    jfieldOf object = object.highScoresPaintable

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "state" DemoCanvas a where
    jfieldOf object = object.state

instance (a ~ (Thread.Thread)) => JavaFieldOf.JFieldOf "canvasThread" DemoCanvas a where
    jfieldOf object = object.canvasThread

instance (a ~ (TimeDelayHelper.TimeDelayHelper)) => JavaFieldOf.JFieldOf "timeDelayHelper" DemoCanvas a where
    jfieldOf object = object.timeDelayHelper

instance (a ~ (BasicColor.BasicColor)) => JavaFieldOf.JFieldOf "basicColor" DemoCanvas a where
    jfieldOf object = object.basicColor

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) => JavaFieldOf.JFieldOf "abeClientInformation" DemoCanvas a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (HighScoresFactoryInterface.HighScoresFactoryInterface)) => JavaFieldOf.JFieldOf "highScoresFactoryInterface" DemoCanvas a where
    jfieldOf object = object.highScoresFactoryInterface

instance (a ~ (BasicMenuInputProcessor.BasicMenuInputProcessor)) => JavaFieldOf.JFieldOf "menuInputProcessor" DemoCanvas a where
    jfieldOf object = object.menuInputProcessor

instance (a ~ (ScrollSelectionForm.ScrollSelectionForm)) => JavaFieldOf.JFieldOf "menuForm" DemoCanvas a where
    jfieldOf object = object.menuForm

instance (a ~ (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory)) => JavaFieldOf.JFieldOf "gameInitializationInterfaceFactoryInterface" DemoCanvas a where
    jfieldOf object = object.gameInitializationInterfaceFactoryInterface

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "initialized" DemoCanvas a where
    jfieldOf object = object.initialized

instance (a ~ (DemoGameStartupRunnable.DemoGameStartupRunnable)) => JavaFieldOf.JFieldOf "demoGameRunnable" DemoCanvas a where
    jfieldOf object = object.demoGameRunnable

instance (a ~ (Paintable.Paintable)) => JavaFieldOf.JFieldOf "defaultPaintableInterface" DemoCanvas a where
    jfieldOf object = object.defaultPaintableInterface

instance (a ~ (PaintableInterface.PaintableInterface)) => JavaFieldOf.JFieldOf "paintableInterface" DemoCanvas a where
    jfieldOf object = object.paintableInterface

instance (a ~ (InitUpdatePaintable.InitUpdatePaintable)) => JavaFieldOf.JFieldOf "overlayPaintable" DemoCanvas a where
    jfieldOf object = object.overlayPaintable

instance (a ~ (PaintableInterface.PaintableInterface)) => JavaFieldOf.JFieldOf "progressPaintable" DemoCanvas a where
    jfieldOf object = object.progressPaintable

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tempWait" DemoCanvas a where
    jfieldOf object = object.tempWait

instance (a ~ (InputToGameKeyMapping.InputToGameKeyMapping)) => JavaFieldOf.JFieldOf "inputToGameKeyMapping" DemoCanvas a where
    jfieldOf object = object.inputToGameKeyMapping

instance (a ~ (GameRunnable.GameRunnable)) => JavaFieldOf.JFieldOf "gameRunnable" DemoCanvas a where
    jfieldOf object = object.gameRunnable

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isSingleKeyRepeatableProcessing" DemoCanvas a where
    jfieldOf object = object.isSingleKeyRepeatableProcessing

instance (a ~ (GameKey.GameKey)) => JavaFieldOf.JFieldOf "nONE" DemoCanvas a where
    jfieldOf object = object.nONE

instance (a ~ (GameKeyEventFactory.GameKeyEventFactory)) => JavaFieldOf.JFieldOf "gameKeyEventFactory" DemoCanvas a where
    jfieldOf object = object.gameKeyEventFactory

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "lastKeyNotMapped" DemoCanvas a where
    jfieldOf object = object.lastKeyNotMapped

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sET_STATE" DemoCanvas a where
    jfieldOf object = object.sET_STATE

instance (a ~ (BaseGameStatistics.BaseGameStatistics)) => JavaFieldOf.JFieldOf "baseGameStatistics" DemoCanvas a where
    jfieldOf object = object.baseGameStatistics

id :: Int
id = 0

bOT_GAME_STATS :: String
bOT_GAME_STATS = "Bot Game Statistics: "

tYPE :: Int
tYPE = 3

newRecord_ :: IO DemoCanvas
newRecord_ = do
    base <- RunnableCanvas.newRecord_
    let header_ = base.header_
    basicColorFactory <- newIORef javaNull
    myCommandsFactory <- newIORef javaNull
    gameAdStateFactory <- newIORef javaNull
    gameInputStrings <- newIORef javaNull
    gameStateFactory <- newIORef javaNull
    threadFactoryUtil <- newIORef javaNull
    formUtil <- newIORef javaNull
    fullscreenPaintable <- newIORef javaNull
    basicGameDemoPaintable <- newIORef javaNull
    specialAnimationInterface <- newIORef javaNull
    paintedSpecialAnimationInterface <- newIORef javaNull
    fullScreenUtil <- newIORef javaNull
    gameCanvas <- newIORef javaNull
    highScoresHelper <- newIORef javaNull
    realHighScoresPaintable <- newIORef javaNull
    highScoresPaintable <- newIORef javaNull
    state <- newIORef 0
    canvasThread <- newIORef javaNull
    timeDelayHelper <- newIORef javaNull
    basicColor <- newIORef javaNull
    abeClientInformation <- newIORef javaNull
    highScoresFactoryInterface <- newIORef javaNull
    menuInputProcessor <- newIORef javaNull
    menuForm <- newIORef javaNull
    gameInitializationInterfaceFactoryInterface <- newIORef javaNull
    initialized <- newIORef False
    demoGameRunnable <- newIORef javaNull
    defaultPaintableInterface <- newIORef javaNull
    paintableInterface <- newIORef javaNull
    overlayPaintable <- newIORef javaNull
    progressPaintable <- newIORef javaNull
    tempWait <- newIORef 0
    inputToGameKeyMapping <- newIORef javaNull
    gameRunnable <- newIORef javaNull
    isSingleKeyRepeatableProcessing <- newIORef False
    nONE <- newIORef javaNull
    gameKeyEventFactory <- newIORef javaNull
    lastKeyNotMapped <- newIORef 0
    sET_STATE <- newIORef ""
    baseGameStatistics <- newIORef javaNull
    let this = DemoCanvas header_ base basicColorFactory myCommandsFactory gameAdStateFactory gameInputStrings gameStateFactory threadFactoryUtil formUtil fullscreenPaintable basicGameDemoPaintable specialAnimationInterface paintedSpecialAnimationInterface fullScreenUtil gameCanvas highScoresHelper realHighScoresPaintable highScoresPaintable state canvasThread timeDelayHelper basicColor abeClientInformation highScoresFactoryInterface menuInputProcessor menuForm gameInitializationInterfaceFactoryInterface initialized demoGameRunnable defaultPaintableInterface paintableInterface overlayPaintable progressPaintable tempWait inputToGameKeyMapping gameRunnable isSingleKeyRepeatableProcessing nONE gameKeyEventFactory lastKeyNotMapped sET_STATE baseGameStatistics
    jregisterLevel header_ this
    GameCanvasRunnableInterface.registerInterface_ header_
    MenuListener.registerInterface_ header_
    DisplayChangeEventListener.registerInterface_ header_
    DemoPaintableInterface.registerInterface_ header_
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onDisplayChangeEvent" (\() -> onDisplayChangeEvent_impl this)
    jregisterMethod header_ "getCustomCommands" (\() -> getCustomCommands_impl this)
    jregisterMethod header_ "initCommands" (\() -> initCommands_impl this)
    jregisterMethod header_ "initPostPaint" (\() -> initPostPaint_impl this)
    jregisterMethod header_ "mediaInit" (\() -> mediaInit_impl this)
    jregisterMethod header_ "itemStateChanged" (\() -> itemStateChanged_impl this)
    jregisterMethod header_ "initMenu" (\() -> initMenu_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "getSourceId" (\() -> getSourceId_impl this)
    jregisterMethod header_ "keyPressed" (\() -> keyPressed_impl this)
    jregisterMethod header_ "keyReleased" (\() -> keyReleased_impl this)
    jregisterMethod header_ "keyRepeated" (\() -> keyRepeated_impl this)
    jregisterMethod header_ "keyPressedByDevice" (\() -> keyPressedByDevice_impl this)
    jregisterMethod header_ "keyReleasedByDevice" (\() -> keyReleasedByDevice_impl this)
    jregisterMethod header_ "keyRepeatedByDevice" (\() -> keyRepeatedByDevice_impl this)
    jregisterMethod header_ "addGameKeyEvent" (\() -> addGameKeyEvent_impl this)
    jregisterMethod header_ "removeGameKeyEvent" (\() -> removeGameKeyEvent_impl this)
    jregisterMethod header_ "pause" (\() -> pause_impl this)
    jregisterMethod header_ "unPause" (\() -> unPause_impl this)
    jregisterMethod header_ "isPausable" (\() -> isPausable_impl this)
    jregisterMethod header_ "isGameOver" (\() -> isGameOver_impl this)
    jregisterMethod header_ "setLoadStateHashtable" (\() -> setLoadStateHashtable_impl this)
    jregisterMethod header_ "getLoadStateHashtable" (\() -> getLoadStateHashtable_impl this)
    jregisterMethod header_ "getCurrentStateHashtable" (\() -> getCurrentStateHashtable_impl this)
    jregisterMethod header_ "setHighScoreSubmitted" (\() -> setHighScoreSubmitted_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "paintThreed" (\() -> paintThreed_impl this)
    jregisterMethod header_ "processGameOver" (\() -> processGameOver_impl this)
    jregisterMethod header_ "demoStateChange" (\() -> demoStateChange_impl this)
    jregisterMethod header_ "updateDemoState" (\() -> updateDemoState_impl this)
    jregisterMethod header_ "getNextRandom" (\() -> getNextRandom_impl this)
    jregisterMethod header_ "createGameLayerManager" (\() -> createGameLayerManager_impl this)
    jregisterMethod header_ "createRunnable" (\() -> createRunnable_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "start" (\() -> start_impl this)
    jregisterMethod header_ "preDemoProcess" (\() -> preDemoProcess_impl this)
    jregisterMethod header_ "process" (\() -> process_impl this)
    jregisterMethod header_ "startDemoGame" (\() -> startDemoGame_impl this)
    jregisterMethod header_ "stopGameDemo" (\() -> stopGameDemo_impl this)
    jregisterMethod header_ "showGamePaintable" (\() -> showGamePaintable_impl this)
    jregisterMethod header_ "isReadyForStateChange" (\() -> isReadyForStateChange_impl this)
    jregisterMethod header_ "processGame" (\() -> processGame_impl this)
    jregisterMethod header_ "run" (\() -> run_impl this)
    jregisterMethod header_ "run3" (\() -> run3_impl this)
    jregisterMethod header_ "setRunning" (\() -> setRunning_impl this)
    jregisterMethod header_ "end" (\() -> end_impl this)
    jregisterMethod header_ "setGameState" (\() -> setGameState_impl this)
    jregisterMethod header_ "getGameState" (\() -> getGameState_impl this)
    jregisterMethod header_ "getGameCanvasRunnableInterface" (\() -> getGameCanvasRunnableInterface_impl this)
    jregisterMethod header_ "isDemoLoading" (\() -> isDemoLoading_impl this)
    jregisterMethod header_ "getState" (\() -> getState_impl this)
    jregisterMethod header_ "setState" (\() -> setState_impl this)
    jregisterMethod header_ "isHighScoreSubmitted" (\() -> isHighScoreSubmitted_impl this)
    jregisterMethod header_ "getRealHighScoresPaintable" (\() -> getRealHighScoresPaintable_impl this)
    jregisterMethod header_ "setSpecialAnimationInterface" (\() -> setSpecialAnimationInterface_impl this)
    jregisterMethod header_ "getSpecialAnimationInterface" (\() -> getSpecialAnimationInterface_impl this)
    jregisterMethod header_ "setPaintableInterface" (\() -> setPaintableInterface_impl this)
    jregisterMethod header_ "getPaintableInterface" (\() -> getPaintableInterface_impl this)
    jregisterMethod header_ "setDefaultPaintableInterface" (\() -> setDefaultPaintableInterface_impl this)
    jregisterMethod header_ "getDefaultPaintableInterface" (\() -> getDefaultPaintableInterface_impl this)
    jregisterMethod header_ "getHighScoresFactoryInterface" (\() -> getHighScoresFactoryInterface_impl this)
    jregisterMethod header_ "setMenuInputProcessor" (\() -> setMenuInputProcessor_impl this)
    jregisterMethod header_ "getMenuInputProcessor" (\() -> getMenuInputProcessor_impl this)
    jregisterMethod header_ "getMenuForm" (\() -> getMenuForm_impl this)
    jregisterMethod header_ "setMenuForm" (\() -> setMenuForm_impl this)
    jregisterMethod header_ "isInitialized" (\() -> isInitialized_impl this)
    jregisterMethod header_ "getOverlayPaintable" (\() -> getOverlayPaintable_impl this)
    jregisterMethod header_ "setBasicGameDemoPaintable" (\() -> setBasicGameDemoPaintable_impl this)
    jregisterMethod header_ "getBasicGameDemoPaintable" (\() -> getBasicGameDemoPaintable_impl this)
    jregisterMethod header_ "setTempWait" (\() -> setTempWait_impl this)
    jregisterMethod header_ "getTempWait" (\() -> getTempWait_impl this)
    jregisterMethod header_ "isSingleThread" (\() -> isSingleThread_impl this)
    jregisterMethod header_ "isRunningInAnotherThread" (\() -> isRunningInAnotherThread_impl this)
    jregisterMethod header_ "getGameInitializationInterfaceFactoryInterface" (\() -> getGameInitializationInterfaceFactoryInterface_impl this)
    jregisterMethod header_ "getType" (\() -> getType_impl this)
    jregisterMethod header_ "getTitle" (\() -> getTitle_impl this)
    jregisterMethod header_ "isPaused" (\() -> isPaused_impl this)
    pure this

initFields_ :: DemoCanvas -> IO ()
initFields_ this = do
    jset this.basicColorFactory =<< (BasicColorFactory.getInstance)
    jset this.myCommandsFactory =<< (MyCommandsFactory.getInstance)
    jset this.gameAdStateFactory =<< (GameAdStateFactory.getInstance)
    jset this.gameInputStrings =<< (GameInputStrings.getInstance)
    jset this.gameStateFactory =<< (GameStateFactory.getInstance)
    jset this.threadFactoryUtil =<< (ThreadFactoryUtil.getInstance)
    jset this.formUtil =<< (FormUtil.getInstance)
    jset this.fullscreenPaintable ((jget ((jio (FullScreenPaintableFactory.getInstance))).paintable))
    jset this.basicGameDemoPaintable =<< (StatePaintableFactory.getInstance)
    jset this.specialAnimationInterface =<< (SpecialAnimation.getInstance)
    jset this.paintedSpecialAnimationInterface =<< (fmap (\value_ -> javaCast value_ :: Animation.Animation) (SpecialAnimation.getInstance))
    jset this.fullScreenUtil =<< (FullScreenUtil.getInstance)
    jset this.gameCanvas =<< (fmap (\value_ -> javaCast value_ :: AllBinaryGameCanvas.AllBinaryGameCanvas) (NullGameCanvas.getInstance))
    jset this.highScoresHelper =<< (fmap (\value_ -> javaCast value_ :: HighScoresHelperBase.HighScoresHelperBase) (HighScoresHelper.new_))
    jset this.realHighScoresPaintable =<< (HighScoresPaintable.new_)
    jset this.highScoresPaintable =<< (NullPaintable.getInstance)
    jset this.state (0)
    jset this.canvasThread (NullThread.nULL_THREAD)
    jset this.timeDelayHelper =<< (TimeDelayHelper.new_1 6000)
    jset this.basicColor ((jget ((jget (this).basicColorFactory)).rED))
    jset this.menuInputProcessor =<< (fmap (\value_ -> javaCast value_ :: BasicMenuInputProcessor.BasicMenuInputProcessor) (NoMenuInputProcessor.getInstance))
    jset this.menuForm =<< (ScrollSelectionForm.getNullScrollSelectionForm)
    jset this.defaultPaintableInterface =<< (NullPaintable.getInstance)
    jset this.paintableInterface =<< (fmap (\value_ -> javaCast value_ :: PaintableInterface.PaintableInterface) (NullPaintable.getInstance))
    jset this.progressPaintable =<< (ProgressCanvasFactory.getLazyInstance)
    jset this.tempWait ((jget ((jio (NullWaitGameRunnable.getInstance))).wAIT))
    jset this.inputToGameKeyMapping =<< (PersistentInputMapping.getInputMapping ((jio (PlatformInputMappingFactory.getPersistentInputMappingInstance ((jio (PlatformInputMappingFactory.getInstance)))))))
    jset this.gameRunnable =<< (NullWaitGameRunnable.getInstance)
    jset this.isSingleKeyRepeatableProcessing =<< (Features.isFeature ((jio (Features.getInstance))) (javaCast (jget ((jio (InputFeatureFactory.getInstance))).sINGLE_KEY_REPEAT_PRESS)))
    jset this.nONE ((jget ((jio (GameKeyFactory.getInstance))).nONE))
    jset this.gameKeyEventFactory =<< (GameKeyEventFactory.getInstance)
    jset this.lastKeyNotMapped ((Prelude.negate 1))
    jset this.sET_STATE ("setState")
    jset this.baseGameStatistics =<< (fmap (\value_ -> javaCast value_ :: BaseGameStatistics.BaseGameStatistics) (GameStatisticsFactory.getInstance))
    pure ()

new_7 :: AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> HighScoresFactoryInterface.HighScoresFactoryInterface -> Paintable.Paintable -> InitUpdatePaintable.InitUpdatePaintable -> BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory -> Bool -> IO DemoCanvas
new_7 abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue = do
    this <- newRecord_
    init_7 this abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue
    pure this

init_7 :: DemoCanvas -> AbeClientInformationInterface.AbeClientInformationInterface -> CommandListener.CommandListener -> HighScoresFactoryInterface.HighScoresFactoryInterface -> Paintable.Paintable -> InitUpdatePaintable.InitUpdatePaintable -> BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory -> Bool -> IO ()
init_7 this abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue = do
        RunnableCanvas.init_3 this.base (commandListener) (jget ((jio (CurrentDisplayableFactory.getInstance))).dEFAULT_CHILD_NAME_LIST) (True)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).abeClientInformation (abeClientInformation)
        Control.Monad.void (RunnableCanvas.setWait this (jget ((jio (NullWaitGameRunnable.getInstance))).wAIT))
        jset (this).gameInitializationInterfaceFactoryInterface (gameInitializationInterfaceFactoryInterface)
        Control.Monad.void (GameInitializationUtil.initDemo ((jio (GameInitializationUtil.getInstance))) abeClientInformation (javaCast this) gameInitializationInterfaceFactoryInterface)
        Control.Monad.void (ResizableListenerHandler.fireEvent ((jio (ResizableListenerHandler.getInstance))) False)
        jset (this).overlayPaintable (overlayPaintable)
        jset (this).highScoresFactoryInterface (highScoresFactoryInterface)
        Control.Monad.void (DemoCanvas.setDefaultPaintableInterface this paintable)
        Control.Monad.void (DemoCanvas.setPaintableInterface this (javaCast (jio (DemoCanvas.getDefaultPaintableInterface this))))
        when isContinue $ do
            Control.Monad.void (RunnableCanvas.addCommand this (jget ((jio (GameCommandsFactory.getInstance))).cONTINUE_COMMAND))
        when (jio (ChangedGameFeatureListener.isChangedFeature ((jio (ChangedGameFeatureListener.getInstance))) (javaCast (jget ((jio (GameFeatureFactory.getInstance))).sOUND)))) $ do
            Control.Monad.void (DemoCanvas.mediaInit this)
        assignedValue <- (DemoGameStartupRunnable.new_1 this)
        jset (this).demoGameRunnable (assignedValue)
        Control.Monad.void (DisplayChangeEventHandler.addListenerInterface ((jio (DisplayChangeEventHandler.getInstance))) (javaCast this))
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: DemoCanvas))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: DemoCanvas)) a1

onEvent_impl :: DemoCanvas -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jio (EventStrings.getInstance))).pERFORMANCE_MESSAGE) this)
        pure ()


onDisplayChangeEvent :: (JavaObjectClass this_) => this_ -> DisplayChangeEvent.DisplayChangeEvent -> IO (())
onDisplayChangeEvent object_ a1 = jmethod object_ "onDisplayChangeEvent" (\() -> (onDisplayChangeEvent_impl (javaCast object_ :: DemoCanvas))) () a1

onDisplayChangeEvent_super :: (JavaObjectClass this_) => this_ -> DisplayChangeEvent.DisplayChangeEvent -> IO (())
onDisplayChangeEvent_super object_ a1 = (onDisplayChangeEvent_impl (javaCast object_ :: DemoCanvas)) a1

onDisplayChangeEvent_impl :: DemoCanvas -> DisplayChangeEvent.DisplayChangeEvent -> IO (())
onDisplayChangeEvent_impl this displayChangeEvent = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"canvasStrings" (this)))).oN_DISPLAY_CHANGE_EVENT) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"commonLabels" (this)))).sTART_LABEL)))) (jio (DisplayInfoSingleton.toString ((jget (JavaFieldOf.jfieldOf @"displayInfo" (this))))))))))) this (jget ((jget (JavaFieldOf.jfieldOf @"canvasStrings" (this)))).oN_DISPLAY_CHANGE_EVENT))
            scrollSelectionForm <- (DemoCanvas.getMenuForm this)
            when (scrollSelectionForm /= javaNull) $ do
                formType <- (FormTypeFactory.getFormType ((jio (FormTypeFactory.getInstance))))
                rectangle <- (FormUtil.createFormRectangle ((jget (this).formUtil)))
                Control.Monad.void (ScrollSelectionForm.init scrollSelectionForm rectangle formType)
            Control.Monad.void (InitUpdatePaintable.init ((jget (this).overlayPaintable)))
        pure ()


getCustomCommands :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Any.Any))
getCustomCommands object_ = jmethod object_ "getCustomCommands" (\() -> (getCustomCommands_impl (javaCast object_ :: DemoCanvas))) ()

getCustomCommands_super :: (JavaObjectClass this_) => this_ -> IO (JavaArray (Any.Any))
getCustomCommands_super object_ = (getCustomCommands_impl (javaCast object_ :: DemoCanvas))

getCustomCommands_impl :: DemoCanvas -> IO (JavaArray (Any.Any))
getCustomCommands_impl this = do
    javaCatchReturn $ do
        gameCommandsFactory <- (GameCommandsFactory.getInstance)
        if (jio (J2MEUtil.isHTML)) then do
            commandArray <- jpure ((jarrayFromList [(jtoObject (jget (gameCommandsFactory).sTART_COMMAND)), (jtoObject (jget ((jio (HighScoreCommands.getInstance))).dISPLAY)), (jtoObject GameInputMappingCanvas.dISPLAY), (jtoObject (jget (gameCommandsFactory).dISPLAY_ABOUT))]))
            javaReturn (commandArray)
        else do
            commandList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (BasicArrayList.add commandList (jget (gameCommandsFactory).sTART_COMMAND))
            inApplicationPurchaseFactory <- (InApplicationPurchaseFactory.getInstance)
            when (jio (InApplicationPurchaseFactory.isEnabled inApplicationPurchaseFactory)) $ do
                list <- (LockableFeatureFactory.getList ((jio (LockableFeatureFactory.getInstance))))
                when (((jio (BasicArrayList.size list)) > 0) && (Prelude.not (jio (InApplicationPurchaseFactory.isPurchased inApplicationPurchaseFactory (javaCast (jio (BasicArrayList.get list 0)) :: LockableFeature.LockableFeature))))) $ do
                    Control.Monad.void (BasicArrayList.add commandList (jget (gameCommandsFactory).bUY_COMMAND))
            Control.Monad.void (BasicArrayList.add commandList (jget ((jio (HighScoreCommands.getInstance))).dISPLAY))
            Control.Exception.handle (\(e :: JavaException) -> do
                pure ()
                ) $ do
                isOverScan <- (GenericOperatingSystem.isOverScan ((jio (OperatingSystemFactory.getOperatingSystemInstance ((jio (OperatingSystemFactory.getInstance)))))))
                if (jget SWTUtil.isSWT) then do
                    Control.Monad.void (BasicArrayList.add commandList (GameInputMappingCanvas.dISPLAY))
                else when (Prelude.not isOverScan) $ do
                    Control.Monad.void (BasicArrayList.add commandList (jget (gameCommandsFactory).dISPLAY_OPTIONS))
                    Control.Monad.void (BasicArrayList.add commandList (jget (gameCommandsFactory).dISPLAY_LOAD_FORM))
                    Control.Monad.void (BasicArrayList.add commandList (GameInputMappingCanvas.dISPLAY))
            Control.Monad.void (BasicArrayList.add commandList (jget (gameCommandsFactory).dISPLAY_ABOUT))
            commandArray <- (BasicArrayList.toArray commandList)
            javaReturn (commandArray)


initCommands :: (JavaObjectClass this_) => this_ -> CommandListener.CommandListener -> IO (())
initCommands object_ a1 = jmethod object_ "initCommands" (\() -> (initCommands_impl (javaCast object_ :: DemoCanvas))) () a1

initCommands_super :: (JavaObjectClass this_) => this_ -> CommandListener.CommandListener -> IO (())
initCommands_super object_ a1 = (initCommands_impl (javaCast object_ :: DemoCanvas)) a1

initCommands_impl :: DemoCanvas -> CommandListener.CommandListener -> IO (())
initCommands_impl this cmdListener = do
        Control.Monad.void (RunnableCanvas.removeAllCommands this)
        commandArray <- (DemoCanvas.getCustomCommands this)
        size <- jpure ((jlength commandArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            Control.Monad.void (RunnableCanvas.addCommand this (javaCast (jindex commandArray (index)) :: Command.Command))
        Control.Monad.void (CustomGameMenuUtil.add (javaCast this))
        Control.Monad.void (RunnableCanvas.setCommandListener this cmdListener)
        pure ()


-- throws Exception
initPostPaint :: (JavaObjectClass this_) => this_ -> IO (())
initPostPaint object_ = jmethod object_ "initPostPaint" (\() -> (initPostPaint_impl (javaCast object_ :: DemoCanvas))) ()

initPostPaint_super :: (JavaObjectClass this_) => this_ -> IO (())
initPostPaint_super object_ = (initPostPaint_impl (javaCast object_ :: DemoCanvas))

initPostPaint_impl :: DemoCanvas -> IO (())
initPostPaint_impl this = do
        pure ()


-- throws Exception
mediaInit :: (JavaObjectClass this_) => this_ -> IO (())
mediaInit object_ = jmethod object_ "mediaInit" (\() -> (mediaInit_impl (javaCast object_ :: DemoCanvas))) ()

mediaInit_super :: (JavaObjectClass this_) => this_ -> IO (())
mediaInit_super object_ = (mediaInit_impl (javaCast object_ :: DemoCanvas))

mediaInit_impl :: DemoCanvas -> IO (())
mediaInit_impl this = do
        Control.Monad.void (AllBinaryMediaManager.init (javaCast (jio (EarlySoundsFactory.getInstance))))
        pure ()


itemStateChanged :: (JavaObjectClass this_) => this_ -> LcduiItem.LcduiItem -> IO (())
itemStateChanged object_ a1 = jmethod object_ "itemStateChanged" (\() -> (itemStateChanged_impl (javaCast object_ :: DemoCanvas))) () a1

itemStateChanged_super :: (JavaObjectClass this_) => this_ -> LcduiItem.LcduiItem -> IO (())
itemStateChanged_super object_ a1 = (itemStateChanged_impl (javaCast object_ :: DemoCanvas)) a1

itemStateChanged_impl :: DemoCanvas -> LcduiItem.LcduiItem -> IO (())
itemStateChanged_impl this item = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED) this)
        pure ()


-- throws Exception
initMenu :: (JavaObjectClass this_) => this_ -> IO (())
initMenu object_ = jmethod object_ "initMenu" (\() -> (initMenu_impl (javaCast object_ :: DemoCanvas))) ()

initMenu_super :: (JavaObjectClass this_) => this_ -> IO (())
initMenu_super object_ = (initMenu_impl (javaCast object_ :: DemoCanvas))

initMenu_impl :: DemoCanvas -> IO (())
initMenu_impl this = do
        Control.Monad.void (DemoCanvas.close this)
        commandTextItemArrayFactory <- (DemoLimitedCommandTextItemArrayFactory.getCommandTextItemArrayFactory ((jio (DemoLimitedCommandTextItemArrayFactory.getInstance))))
        items <- (CommandTextItemArrayFactory.getInstance commandTextItemArrayFactory (jio (RunnableCanvas.getCommandStack this)) (jget ((jget (this).basicColorFactory)).bLACK) (jget ((jget (this).basicColorFactory)).wHITE))
        formType <- (FormTypeFactory.getFormType ((jio (FormTypeFactory.getInstance))))
        rectangle <- (FormUtil.createFormRectangle ((jget (this).formUtil)))
        Control.Monad.void (PreLogUtil.put (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"commonLabels" (this)))).sTART_LABEL)))) (jio (DisplayInfoSingleton.toString ((jget (JavaFieldOf.jfieldOf @"displayInfo" (this))))))))))) this "initMenu")
        scrollSelectionForm <- (CommandCurrentSelectionFormFactory.getInstance (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) items rectangle formType 15 True (jget ((jget (this).basicColorFactory)).bLACK) (jget ((jget (this).basicColorFactory)).wHITE))
        Control.Monad.void (DemoCanvas.setMenuForm this scrollSelectionForm)
        formType2 <- (FormTypeFactory.getFormType ((jio (FormTypeFactory.getInstance))))
        rectangle2 <- (FormUtil.createFormRectangle ((jget (this).formUtil)))
        Control.Monad.void (ScrollSelectionForm.init scrollSelectionForm rectangle2 formType2)
        when ((jio (DemoCanvas.getMenuForm this)) /= (jio (ScrollSelectionFormNoneFactory.getInstance))) $ do
            Control.Monad.void (DemoCanvas.setMenuInputProcessor this (javaCast (jio (CommandFormInputProcessor.new_4 (javaCast (jio (BasicArrayListD.new_))) (Prelude.negate 1) (javaCast this) (jio (DemoCanvas.getMenuForm this))))))
        Control.Monad.void (DemoCanvas.open this)
        pure ()


open :: (JavaObjectClass this_) => this_ -> IO (())
open object_ = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: DemoCanvas))) ()

open_super :: (JavaObjectClass this_) => this_ -> IO (())
open_super object_ = (open_impl (javaCast object_ :: DemoCanvas))

open_impl :: DemoCanvas -> IO (())
open_impl this = do
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jio (DemoCanvas.getMenuInputProcessor this))))
        Control.Monad.void (GameKeyEventHandler.addListener ((jio (GameKeyEventHandler.getInstance))) (javaCast (jio (DemoCanvas.getMenuInputProcessor this))))
        pure ()


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: DemoCanvas))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: DemoCanvas))

close_impl :: DemoCanvas -> IO (())
close_impl this = do
        Control.Monad.void (BasicMotionGesturesHandler.removeListener ((jio (BasicMotionGesturesHandler.getInstance))) (javaCast (jio (DemoCanvas.getMenuInputProcessor this))))
        Control.Monad.void (GameKeyEventHandler.removeListener ((jio (GameKeyEventHandler.getInstance))) (javaCast (jio (DemoCanvas.getMenuInputProcessor this))))
        pure ()


getSourceId :: (JavaObjectClass this_) => this_ -> IO (Int)
getSourceId object_ = jmethod object_ "getSourceId" (\() -> (getSourceId_impl (javaCast object_ :: DemoCanvas))) ()

getSourceId_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getSourceId_super object_ = (getSourceId_impl (javaCast object_ :: DemoCanvas))

getSourceId_impl :: DemoCanvas -> IO (Int)
getSourceId_impl this = do
        jpure (DemoCanvas.id)


keyPressed :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed object_ a1 = jmethod object_ "keyPressed" (\() -> (keyPressed_impl (javaCast object_ :: DemoCanvas))) () a1

keyPressed_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyPressed_super object_ a1 = (keyPressed_impl (javaCast object_ :: DemoCanvas)) a1

keyPressed_impl :: DemoCanvas -> Int -> IO (())
keyPressed_impl this keyCode = do
        Control.Monad.void (DemoCanvas.keyPressedByDevice this keyCode 0)
        pure ()


keyReleased :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased object_ a1 = jmethod object_ "keyReleased" (\() -> (keyReleased_impl (javaCast object_ :: DemoCanvas))) () a1

keyReleased_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyReleased_super object_ a1 = (keyReleased_impl (javaCast object_ :: DemoCanvas)) a1

keyReleased_impl :: DemoCanvas -> Int -> IO (())
keyReleased_impl this keyCode = do
        Control.Monad.void (DemoCanvas.keyReleasedByDevice this keyCode 0)
        pure ()


keyRepeated :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyRepeated object_ a1 = jmethod object_ "keyRepeated" (\() -> (keyRepeated_impl (javaCast object_ :: DemoCanvas))) () a1

keyRepeated_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
keyRepeated_super object_ a1 = (keyRepeated_impl (javaCast object_ :: DemoCanvas)) a1

keyRepeated_impl :: DemoCanvas -> Int -> IO (())
keyRepeated_impl this keyCode = do
        Control.Monad.void (DemoCanvas.keyRepeatedByDevice this keyCode 0)
        pure ()


keyPressedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice object_ a1 a2 = jmethod object_ "keyPressedByDevice" (\() -> (keyPressedByDevice_impl (javaCast object_ :: DemoCanvas))) () a1 a2

keyPressedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyPressedByDevice_super object_ a1 a2 = (keyPressedByDevice_impl (javaCast object_ :: DemoCanvas)) a1 a2

keyPressedByDevice_impl :: DemoCanvas -> Int -> Int -> IO (())
keyPressedByDevice_impl this keyCode deviceId = do
        Control.Monad.void (DemoCanvas.addGameKeyEvent this keyCode False)
        pure ()


keyReleasedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice object_ a1 a2 = jmethod object_ "keyReleasedByDevice" (\() -> (keyReleasedByDevice_impl (javaCast object_ :: DemoCanvas))) () a1 a2

keyReleasedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyReleasedByDevice_super object_ a1 a2 = (keyReleasedByDevice_impl (javaCast object_ :: DemoCanvas)) a1 a2

keyReleasedByDevice_impl :: DemoCanvas -> Int -> Int -> IO (())
keyReleasedByDevice_impl this keyCode deviceId = do
        Control.Monad.void (DemoCanvas.removeGameKeyEvent this keyCode False)
        pure ()


keyRepeatedByDevice :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyRepeatedByDevice object_ a1 a2 = jmethod object_ "keyRepeatedByDevice" (\() -> (keyRepeatedByDevice_impl (javaCast object_ :: DemoCanvas))) () a1 a2

keyRepeatedByDevice_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
keyRepeatedByDevice_super object_ a1 a2 = (keyRepeatedByDevice_impl (javaCast object_ :: DemoCanvas)) a1 a2

keyRepeatedByDevice_impl :: DemoCanvas -> Int -> Int -> IO (())
keyRepeatedByDevice_impl this keyCode deviceId = do
        when (jget (this).isSingleKeyRepeatableProcessing) $ do
            Control.Monad.void (DemoCanvas.addGameKeyEvent this keyCode True)
        pure ()


addGameKeyEvent :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
addGameKeyEvent object_ a1 a2 = jmethod object_ "addGameKeyEvent" (\() -> (addGameKeyEvent_impl (javaCast object_ :: DemoCanvas))) () a1 a2

addGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
addGameKeyEvent_super object_ a1 a2 = (addGameKeyEvent_impl (javaCast object_ :: DemoCanvas)) a1 a2

addGameKeyEvent_impl :: DemoCanvas -> Int -> Bool -> IO (())
addGameKeyEvent_impl this keyCode repeated = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Key Event Error" this (jget ((jget (this).gameInputStrings)).aDD_KEY_EVENT) e)
            ) $ do
            gameKey <- (InputToGameKeyMapping.getInstanceForCanvas ((jget (this).inputToGameKeyMapping)) (javaCast this) keyCode)
            if (gameKey /= (jget (this).nONE)) then do
                gameKeyEvent <- (GameKeyEventFactory.getInstanceForInput ((jget (this).gameKeyEventFactory)) (javaCast this) (javaCast gameKey))
                Control.Monad.void (DownGameKeyEventHandler.fireEvent ((jio (DownGameKeyEventHandler.getInstance))) (javaCast gameKeyEvent))
            else do
                when ((jget (this).lastKeyNotMapped) /= keyCode) $ do
                    jset (this).lastKeyNotMapped (keyCode)
                    Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (this).gameInputStrings)).nO_KEY)))) keyCode))))) this (jget ((jget (this).gameInputStrings)).aDD_KEY_EVENT))
        pure ()


removeGameKeyEvent :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
removeGameKeyEvent object_ a1 a2 = jmethod object_ "removeGameKeyEvent" (\() -> (removeGameKeyEvent_impl (javaCast object_ :: DemoCanvas))) () a1 a2

removeGameKeyEvent_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
removeGameKeyEvent_super object_ a1 a2 = (removeGameKeyEvent_impl (javaCast object_ :: DemoCanvas)) a1 a2

removeGameKeyEvent_impl :: DemoCanvas -> Int -> Bool -> IO (())
removeGameKeyEvent_impl this keyCode repeated = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Key Event Error" this (jget ((jget (this).gameInputStrings)).rEMOVE_KEY_EVENT) e)
            ) $ do
            gameKey <- (InputToGameKeyMapping.getInstanceForCanvas ((jget (this).inputToGameKeyMapping)) (javaCast this) keyCode)
            if (gameKey /= (jget (this).nONE)) then do
                gameKeyEvent <- (GameKeyEventFactory.getInstanceForInput ((jget (this).gameKeyEventFactory)) (javaCast this) (javaCast gameKey))
                Control.Monad.void (UpGameKeyEventHandler.fireEvent ((jio (UpGameKeyEventHandler.getInstance))) (javaCast gameKeyEvent))
            else do
                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (this).gameInputStrings)).nO_KEY)))) keyCode))))) this (jget ((jget (this).gameInputStrings)).rEMOVE_KEY_EVENT))
        pure ()


pause :: (JavaObjectClass this_) => this_ -> IO (())
pause object_ = jmethod object_ "pause" (\() -> (pause_impl (javaCast object_ :: DemoCanvas))) ()

pause_super :: (JavaObjectClass this_) => this_ -> IO (())
pause_super object_ = (pause_impl (javaCast object_ :: DemoCanvas))

pause_impl :: DemoCanvas -> IO (())
pause_impl this = do
        Control.Monad.void (DemoCanvas.close this)
        Control.Monad.void (RunnableCanvas.setPaused this True)
        assignedValue <- (NullWaitGameRunnable.getInstance)
        jset (this).gameRunnable (assignedValue)
        Control.Monad.void (AllBinaryGameCanvas.pause ((jget (this).gameCanvas)))
        pure ()


unPause :: (JavaObjectClass this_) => this_ -> IO (())
unPause object_ = jmethod object_ "unPause" (\() -> (unPause_impl (javaCast object_ :: DemoCanvas))) ()

unPause_super :: (JavaObjectClass this_) => this_ -> IO (())
unPause_super object_ = (unPause_impl (javaCast object_ :: DemoCanvas))

unPause_impl :: DemoCanvas -> IO (())
unPause_impl this = do
        Control.Monad.void (DemoCanvas.open this)
        Control.Monad.void (AllBinaryGameCanvas.unPause ((jget (this).gameCanvas)))
        jset (this).gameRunnable ((javaCast (jget ((jget (this).gameCanvas)).gameRunnable) :: GameRunnable.GameRunnable))
        Control.Monad.void (RunnableCanvas.setPaused this False)
        pure ()


isPausable :: (JavaObjectClass this_) => this_ -> IO (Bool)
isPausable object_ = jmethod object_ "isPausable" (\() -> (isPausable_impl (javaCast object_ :: DemoCanvas))) ()

isPausable_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isPausable_super object_ = (isPausable_impl (javaCast object_ :: DemoCanvas))

isPausable_impl :: DemoCanvas -> IO (Bool)
isPausable_impl this = do
    javaCatchReturn $ do
        if ((jio (CurrentDisplayableFactory.getUsedRunnable ((jio (CurrentDisplayableFactory.getInstance))))) == (jio (NullWaitGameRunnable.getInstance))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


isGameOver :: (JavaObjectClass this_) => this_ -> IO (Bool)
isGameOver object_ = jmethod object_ "isGameOver" (\() -> (isGameOver_impl (javaCast object_ :: DemoCanvas))) ()

isGameOver_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isGameOver_super object_ = (isGameOver_impl (javaCast object_ :: DemoCanvas))

isGameOver_impl :: DemoCanvas -> IO (Bool)
isGameOver_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED)))) " since not a game"))))) this "isGameOver")
        jpure (False)


-- throws Exception
setLoadStateHashtable :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> IO (())
setLoadStateHashtable object_ a1 = jmethod object_ "setLoadStateHashtable" (\() -> (setLoadStateHashtable_impl (javaCast object_ :: DemoCanvas))) () a1

setLoadStateHashtable_super :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> IO (())
setLoadStateHashtable_super object_ a1 = (setLoadStateHashtable_impl (javaCast object_ :: DemoCanvas)) a1

setLoadStateHashtable_impl :: DemoCanvas -> ABHashtable.ABHashtable -> IO (())
setLoadStateHashtable_impl this hashtable = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Trying to continue a demo lol - only continue a game canvas not the demo" this "setLoadStateHashtable")
        pure ()


-- throws Exception
getLoadStateHashtable :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
getLoadStateHashtable object_ = jmethod object_ "getLoadStateHashtable" (\() -> (getLoadStateHashtable_impl (javaCast object_ :: DemoCanvas))) ()

getLoadStateHashtable_super :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
getLoadStateHashtable_super object_ = (getLoadStateHashtable_impl (javaCast object_ :: DemoCanvas))

getLoadStateHashtable_impl :: DemoCanvas -> IO (ABHashtable.ABHashtable)
getLoadStateHashtable_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Trying to continue a demo lol - only continue a game canvas not the demo" this "getLoadStateHashtable")
        jpure ((jget ((jget (JavaFieldOf.jfieldOf @"stdUtil" (this)))).nULL_TABLE))


-- throws Exception
getCurrentStateHashtable :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
getCurrentStateHashtable object_ = jmethod object_ "getCurrentStateHashtable" (\() -> (getCurrentStateHashtable_impl (javaCast object_ :: DemoCanvas))) ()

getCurrentStateHashtable_super :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
getCurrentStateHashtable_super object_ = (getCurrentStateHashtable_impl (javaCast object_ :: DemoCanvas))

getCurrentStateHashtable_impl :: DemoCanvas -> IO (ABHashtable.ABHashtable)
getCurrentStateHashtable_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Trying to save the AI lol" this "getCurrentStateHashtable")
        jpure ((jget ((jget (JavaFieldOf.jfieldOf @"stdUtil" (this)))).nULL_TABLE))


setHighScoreSubmitted :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setHighScoreSubmitted object_ a1 = jmethod object_ "setHighScoreSubmitted" (\() -> (setHighScoreSubmitted_impl (javaCast object_ :: DemoCanvas))) () a1

setHighScoreSubmitted_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setHighScoreSubmitted_super object_ a1 = (setHighScoreSubmitted_impl (javaCast object_ :: DemoCanvas)) a1

setHighScoreSubmitted_impl :: DemoCanvas -> Bool -> IO (())
setHighScoreSubmitted_impl this isNotUsed = do
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: DemoCanvas))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: DemoCanvas)) a1

paint_impl :: DemoCanvas -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Monad.void (PaintableInterface.paint ((jget (this).paintableInterface)) graphics)
        Control.Monad.void (Animation.paintXY ((jget (this).paintedSpecialAnimationInterface)) graphics 0 0)
        Control.Monad.void (Paintable.paint ((jget (this).highScoresPaintable)) graphics)
        Control.Monad.void (StatePaintable.paint ((jio (DemoCanvas.getBasicGameDemoPaintable this))) graphics)
        Control.Monad.void (InitUpdatePaintable.paint ((jget (this).overlayPaintable)) graphics)
        Control.Monad.void (Paintable.paint ((jget (this).fullscreenPaintable)) graphics)
        Control.Monad.void (PaintableInterface.paint ((jget (this).progressPaintable)) graphics)
        pure ()


paintThreed :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed object_ a1 = jmethod object_ "paintThreed" (\() -> (paintThreed_impl (javaCast object_ :: DemoCanvas))) () a1

paintThreed_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paintThreed_super object_ a1 = (paintThreed_impl (javaCast object_ :: DemoCanvas)) a1

paintThreed_impl :: DemoCanvas -> Graphics.Graphics -> IO (())
paintThreed_impl this graphics = do
        Control.Monad.void (PaintableInterface.paintThreed ((jget (this).paintableInterface)) graphics)
        Control.Monad.void (Animation.paintThreedXYZ ((jget (this).paintedSpecialAnimationInterface)) graphics 0 0 0)
        pure ()


processGameOver :: (JavaObjectClass this_) => this_ -> IO (())
processGameOver object_ = jmethod object_ "processGameOver" (\() -> (processGameOver_impl (javaCast object_ :: DemoCanvas))) ()

processGameOver_super :: (JavaObjectClass this_) => this_ -> IO (())
processGameOver_super object_ = (processGameOver_impl (javaCast object_ :: DemoCanvas))

processGameOver_impl :: DemoCanvas -> IO (())
processGameOver_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Not Implemented since not a game" this "setGameOver")
        pure ()


demoStateChange :: (JavaObjectClass this_) => this_ -> IO (())
demoStateChange object_ = jmethod object_ "demoStateChange" (\() -> (demoStateChange_impl (javaCast object_ :: DemoCanvas))) ()

demoStateChange_super :: (JavaObjectClass this_) => this_ -> IO (())
demoStateChange_super object_ = (demoStateChange_impl (javaCast object_ :: DemoCanvas))

demoStateChange_impl :: DemoCanvas -> IO (())
demoStateChange_impl this = do
        newState <- newIORef =<< jpure (((jget (this).state) + 1) :: Int)
        if ((jget newState) > 2) then do
            jset newState (0)
        else when ((jget newState) == 2) $ do
            if (Prelude.not (jio (HighScoresHelperBase.isAnyHighScores ((jget (this).highScoresHelper))))) then do
                jset newState (0)
            else do
                highScores <- (HighScoresHelperBase.getNextHighScores ((jget (this).highScoresHelper)))
                if (highScores == (jio (NullHighScoresSingletonFactory.getInstance))) then do
                    jset newState (0)
                else do
                    Control.Monad.void (HighScoresPaintable.setHighScores ((jio (DemoCanvas.getRealHighScoresPaintable this))) highScores)
        Control.Monad.void (DemoCanvas.setState this (jget newState))
        Control.Monad.void (DemoCanvas.updateDemoState this)
        pure ()


updateDemoState :: (JavaObjectClass this_) => this_ -> IO (())
updateDemoState object_ = jmethod object_ "updateDemoState" (\() -> (updateDemoState_impl (javaCast object_ :: DemoCanvas))) ()

updateDemoState_super :: (JavaObjectClass this_) => this_ -> IO (())
updateDemoState_super object_ = (updateDemoState_impl (javaCast object_ :: DemoCanvas))

updateDemoState_impl :: DemoCanvas -> IO (())
updateDemoState_impl this = do
        Control.Monad.void (PreLogUtil.put (javaToString (jio (SmallIntegerSingletonFactory.createInstance ((jio (SmallIntegerSingletonFactory.getInstance))) (jget (this).state)))) this (jget (this).sET_STATE))
        Control.Monad.void (StatePaintable.setState ((jio (DemoCanvas.getBasicGameDemoPaintable this))) (jget (this).state))
        if ((jget (this).state) == 0) then do
            assignedValue <- (NullPaintable.getInstance)
            jset (this).highScoresPaintable (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: Animation.Animation) (DemoCanvas.getSpecialAnimationInterface this))
            jset (this).paintedSpecialAnimationInterface (assignedValue)
            when ((Prelude.not (jio (DemoGameStartupRunnable.isRunning ((jget (this).demoGameRunnable))))) && (jio (AllBinaryGameCanvas.isInitialized ((jget (this).gameCanvas))))) $ do
                Control.Monad.void (SpecialAnimation.reset ((jio (DemoCanvas.getSpecialAnimationInterface this))))
        else if ((jget (this).state) == 1) then do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: Animation.Animation) (SpecialAnimation.getInstance))
            jset (this).paintedSpecialAnimationInterface (assignedValue)
        else when ((jget (this).state) == 2) $ do
            assignedValue <- (fmap (\value_ -> javaCast value_ :: Paintable.Paintable) (DemoCanvas.getRealHighScoresPaintable this))
            jset (this).highScoresPaintable (assignedValue)
        gameAdState <- (GameAdStateFactory.getCurrentInstance ((jget (this).gameAdStateFactory)))
        Control.Monad.void (GameAdState.processPageAdState gameAdState)
        pure ()


-- throws Exception
getNextRandom :: (JavaObjectClass this_) => this_ -> IO (Int)
getNextRandom object_ = jmethod object_ "getNextRandom" (\() -> (getNextRandom_impl (javaCast object_ :: DemoCanvas))) ()

getNextRandom_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getNextRandom_super object_ = (getNextRandom_impl (javaCast object_ :: DemoCanvas))

getNextRandom_impl :: DemoCanvas -> IO (Int)
getNextRandom_impl this = do
        javaThrow ((JavaException "Exception" (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED)))


-- throws Exception
createGameLayerManager :: (JavaObjectClass this_) => this_ -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager object_ a1 = jmethod object_ "createGameLayerManager" (\() -> (createGameLayerManager_impl (javaCast object_ :: DemoCanvas))) () a1

createGameLayerManager_super :: (JavaObjectClass this_) => this_ -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_super object_ a1 = (createGameLayerManager_impl (javaCast object_ :: DemoCanvas)) a1

createGameLayerManager_impl :: DemoCanvas -> Int -> IO (AllBinaryGameLayerManager.AllBinaryGameLayerManager)
createGameLayerManager_impl this randomValue = do
        javaThrow ((JavaException "Exception" (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED)))


-- throws Exception
createRunnable :: (JavaObjectClass this_) => this_ -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable object_ a1 = jmethod object_ "createRunnable" (\() -> (createRunnable_impl (javaCast object_ :: DemoCanvas))) () a1

createRunnable_super :: (JavaObjectClass this_) => this_ -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable_super object_ a1 = (createRunnable_impl (javaCast object_ :: DemoCanvas)) a1

createRunnable_impl :: DemoCanvas -> Int -> IO (GameCanvasRunnableInterface.GameCanvasRunnableInterface)
createRunnable_impl this randomLevel = do
        javaThrow ((JavaException "Exception" (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).nOT_IMPLEMENTED)))


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> IO (())
create object_ = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: DemoCanvas))) ()

create_super :: (JavaObjectClass this_) => this_ -> IO (())
create_super object_ = (create_impl (javaCast object_ :: DemoCanvas))

create_impl :: DemoCanvas -> IO (())
create_impl this = do
        Control.Monad.void (PreLogUtil.put (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this "create")
        assignedValue <- (NullPaintable.getInstance)
        jset (this).highScoresPaintable (assignedValue)
        randomLevel <- (DemoCanvas.getNextRandom this)
        jset (this).gameCanvas ((javaCast (jio (DemoCanvas.createRunnable this randomLevel)) :: AllBinaryGameCanvas.AllBinaryGameCanvas))
        assignedValue <- (AllBinaryGameLayerManager.getForegroundBasicColor ((jio (AllBinaryGameCanvas.getLayerManager ((jget (this).gameCanvas))))))
        jset (this).basicColor (assignedValue)
        Control.Monad.void (HighScoresPaintable.setBasicColorP ((jio (DemoCanvas.getRealHighScoresPaintable this))) (jget (this).basicColor))
        Control.Monad.void (AllBinaryGameCanvas.setGameCanvasStartListener ((jget (this).gameCanvas)) (javaCast this))
        gameInfo <- (AllBinaryGameLayerManager.getGameInfo ((jio (AllBinaryGameCanvas.getLayerManager ((jget (this).gameCanvas))))))
        Control.Monad.void (HighScoresFactoryInterface.fetchHighScores ((jio (DemoCanvas.getHighScoresFactoryInterface this))) gameInfo (javaCast (jget (this).highScoresHelper)))
        pure ()


-- throws Exception
start :: (JavaObjectClass this_) => this_ -> IO (())
start object_ = jmethod object_ "start" (\() -> (start_impl (javaCast object_ :: DemoCanvas))) ()

start_super :: (JavaObjectClass this_) => this_ -> IO (())
start_super object_ = (start_impl (javaCast object_ :: DemoCanvas))

start_impl :: DemoCanvas -> IO (())
start_impl this = do
        gameCanvas <- jpure ((jget (this).gameCanvas))
        Control.Monad.void (PreLogUtil.put (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "Game Thread in DemoCanvas: "))) (jio (StringUtil.toString ((jget (JavaFieldOf.jfieldOf @"stringUtil" (this)))) gameCanvas))))))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART))
        assignedValue <- (ThreadFactoryUtil.getInstanceGameCanvasRunnable ((jget (this).threadFactoryUtil)) (javaCast gameCanvas))
        jset (this).canvasThread (assignedValue)
        Control.Monad.void (AllBinaryGameCanvas.setThread ((jget (this).gameCanvas)) (jget (this).canvasThread))
        Control.Monad.void (ThreadFactoryUtil.start ((jget (this).threadFactoryUtil)) (jget (this).canvasThread))
        when ((jio (RunnableCanvas.getWait this)) == (jget ((jio (NullWaitGameRunnable.getInstance))).wAIT)) $ do
            Control.Monad.void (RunnableCanvas.setWait this (jio (DemoCanvas.getTempWait this)))
        pure ()


preDemoProcess :: (JavaObjectClass this_) => this_ -> IO (())
preDemoProcess object_ = jmethod object_ "preDemoProcess" (\() -> (preDemoProcess_impl (javaCast object_ :: DemoCanvas))) ()

preDemoProcess_super :: (JavaObjectClass this_) => this_ -> IO (())
preDemoProcess_super object_ = (preDemoProcess_impl (javaCast object_ :: DemoCanvas))

preDemoProcess_impl :: DemoCanvas -> IO (())
preDemoProcess_impl this = do
        when ((Prelude.not (jio (AllBinaryGameCanvas.isInitialized ((jget (this).gameCanvas))))) || ((jio (AllBinaryGameCanvas.getTitle ((jget (this).gameCanvas)))) == NullGameCanvas.nO_GAME)) $ do
            when (jio (AllBinaryMediaManager.update)) $ do
                when (Prelude.not (jio (PlayerQueue.process ((jio (PrimaryPlayerQueueFactory.getInstance)))))) $ do
                    Control.Monad.void (PlayerQueue.process ((jio (SecondaryPlayerQueueFactory.getInstance))))
        Control.Monad.void (InitUpdatePaintable.update ((jget (this).overlayPaintable)))
        pure ()


-- throws Exception
process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: DemoCanvas))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: DemoCanvas))

process_impl :: DemoCanvas -> IO (())
process_impl this = do
        Control.Monad.void (RunnableCanvas.process_super this.base)
        Control.Monad.void (BasicMenuInputProcessor.processInputList ((jio (DemoCanvas.getMenuInputProcessor this))))
        Control.Monad.void (DemoCanvas.preDemoProcess this)
        when ((jget (this).state) == 0) $ do
            indexedAnimationBehavior <- jpure (((javaCast (jio (SpecialAnimation.getAnimationBehavior ((jio (DemoCanvas.getSpecialAnimationInterface this))))) :: IndexedAnimationBehavior.IndexedAnimationBehavior)))
            when ((jget (indexedAnimationBehavior).loopIndex) < 1) $ do
                Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jget (this).timeDelayHelper)))
            demoGameMidlet <- jpure ((javaCast (jio (RunnableCanvas.getCustomCommandListener this)) :: DemoGameMidlet.DemoGameMidlet))
            if (((jtoObject (jget (this).gameCanvas)) /= (jtoObject (jio (NullGameCanvas.getInstance)))) && (jio (AllBinaryGameCanvas.isGameOver ((jget (this).gameCanvas))))) then do
                Control.Monad.void (DemoCanvas.stopGameDemo this)
                randomLevel <- (DemoCanvas.getNextRandom this)
                gameInfo <- (AllBinaryGameLayerManager.getGameInfo ((jio (AllBinaryGameCanvas.getLayerManager ((jget (this).gameCanvas))))))
                Control.Monad.void (GameInfo.setCurrentLevel gameInfo randomLevel)
                Control.Monad.void (AllBinaryGameCanvas.setGameOver ((jget (this).gameCanvas)) False)
                Control.Monad.void (DemoCanvas.start this)
            else when (((jtoObject (jget (this).gameCanvas)) == (jtoObject (jio (NullGameCanvas.getInstance)))) && (jio (DemoGameMidlet.isReady demoGameMidlet))) $ do
                when (Prelude.not (jio (DemoGameStartupRunnable.isRunning ((jget (this).demoGameRunnable))))) $ do
                    Control.Monad.void (DemoCanvas.startDemoGame this)
                    Control.Monad.void (DemoGameStartupRunnable.setRunning ((jget (this).demoGameRunnable)) True)
                    thread <- (ThreadFactoryUtil.getInstanceForRunnable ((jget (this).threadFactoryUtil)) (javaCast (jget (this).demoGameRunnable)))
                    Control.Monad.void (DemoGameStartupRunnable.setThread ((jget (this).demoGameRunnable)) thread)
                    Control.Monad.void (ThreadFactoryUtil.start ((jget (this).threadFactoryUtil)) thread)
        pure ()


-- throws Exception
startDemoGame :: (JavaObjectClass this_) => this_ -> IO (())
startDemoGame object_ = jmethod object_ "startDemoGame" (\() -> (startDemoGame_impl (javaCast object_ :: DemoCanvas))) ()

startDemoGame_super :: (JavaObjectClass this_) => this_ -> IO (())
startDemoGame_super object_ = (startDemoGame_impl (javaCast object_ :: DemoCanvas))

startDemoGame_impl :: DemoCanvas -> IO (())
startDemoGame_impl this = do
        Control.Monad.void (DemoCanvasProgressUtil.showProgress this)
        pure ()


-- throws Exception
stopGameDemo :: (JavaObjectClass this_) => this_ -> IO (())
stopGameDemo object_ = jmethod object_ "stopGameDemo" (\() -> (stopGameDemo_impl (javaCast object_ :: DemoCanvas))) ()

stopGameDemo_super :: (JavaObjectClass this_) => this_ -> IO (())
stopGameDemo_super object_ = (stopGameDemo_impl (javaCast object_ :: DemoCanvas))

stopGameDemo_impl :: DemoCanvas -> IO (())
stopGameDemo_impl this = do
        when ((jtoObject (jget (this).gameCanvas)) /= (jtoObject (jio (NullGameCanvas.getInstance)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Set Running False" this "stopGameDemo")
            Control.Monad.void (AllBinaryGameCanvas.setRunning ((jget (this).gameCanvas)) False)
        Control.Monad.void (ThreadUtil.join ((jio (ThreadUtil.getInstance))) (jget (this).canvasThread))
        pure ()


showGamePaintable :: (JavaObjectClass this_) => this_ -> IO (())
showGamePaintable object_ = jmethod object_ "showGamePaintable" (\() -> (showGamePaintable_impl (javaCast object_ :: DemoCanvas))) ()

showGamePaintable_super :: (JavaObjectClass this_) => this_ -> IO (())
showGamePaintable_super object_ = (showGamePaintable_impl (javaCast object_ :: DemoCanvas))

showGamePaintable_impl :: DemoCanvas -> IO (())
showGamePaintable_impl this = do
        mETHOD_NAME <- jpure ("showGamePaintable")
        Control.Monad.void (PreLogUtil.put (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this mETHOD_NAME)
        isDefault <- (J2MEUtil.isHTML)
        if ((((jtoObject (jget (this).gameCanvas)) /= (jtoObject (jio (NullGameCanvas.getInstance)))) && ((((jio (AllBinaryGameCanvas.isRunning ((jget (this).gameCanvas)))) || isDefault) || (jget SWTUtil.isSWT)))) && (Prelude.not (((jio (AllBinaryGameCanvas.getType ((jget (this).gameCanvas)))) == NullGameCanvas.tYPE)))) then do
            jset (this).gameRunnable ((javaCast (jget ((jget (this).gameCanvas)).gameRunnable) :: GameRunnable.GameRunnable))
            Control.Monad.void (PreLogUtil.put "Showing Game" this mETHOD_NAME)
            Control.Monad.void (DemoCanvas.setPaintableInterface this (javaCast (jget (this).gameCanvas)))
        else do
            assignedValue <- (NullWaitGameRunnable.getInstance)
            jset (this).gameRunnable (assignedValue)
            Control.Monad.void (PreLogUtil.put "Not Showing Game" this mETHOD_NAME)
            Control.Monad.void (DemoCanvas.setPaintableInterface this (javaCast (jio (DemoCanvas.getDefaultPaintableInterface this))))
        pure ()


isReadyForStateChange :: (JavaObjectClass this_) => this_ -> IO (Bool)
isReadyForStateChange object_ = jmethod object_ "isReadyForStateChange" (\() -> (isReadyForStateChange_impl (javaCast object_ :: DemoCanvas))) ()

isReadyForStateChange_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isReadyForStateChange_super object_ = (isReadyForStateChange_impl (javaCast object_ :: DemoCanvas))

isReadyForStateChange_impl :: DemoCanvas -> IO (Bool)
isReadyForStateChange_impl this = do
        jpure (((Prelude.not (jio (DemoGameStartupRunnable.isRunning ((jget (this).demoGameRunnable))))) && (jio (AllBinaryGameCanvas.isInitialized ((jget (this).gameCanvas))))))


-- throws Exception
processGame :: (JavaObjectClass this_) => this_ -> IO (())
processGame object_ = jmethod object_ "processGame" (\() -> (processGame_impl (javaCast object_ :: DemoCanvas))) ()

processGame_super :: (JavaObjectClass this_) => this_ -> IO (())
processGame_super object_ = (processGame_impl (javaCast object_ :: DemoCanvas))

processGame_impl :: DemoCanvas -> IO (())
processGame_impl this = do
        Control.Monad.void (GameRunnable.run ((jget (this).gameRunnable)))
        when ((Prelude.not (jio (SpecialAnimation.isComplete ((jget (this).specialAnimationInterface))))) && (jio (DemoCanvas.isReadyForStateChange this))) $ do
            Control.Monad.void (SpecialAnimation.nextFrame ((jget (this).specialAnimationInterface)))
        if ((jio (TimeDelayHelper.isTimeTNT ((jget (this).timeDelayHelper)))) && (jio (DemoCanvas.isReadyForStateChange this))) then do
            Control.Monad.void (DemoCanvas.demoStateChange this)
        else do
            Control.Monad.void (DemoCanvas.process this)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: DemoCanvas))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: DemoCanvas))

run_impl :: DemoCanvas -> IO (())
run_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART_RUNNABLE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).rUN))
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).rUN) e)
            ) $ do
            progressCanvas <- (ProgressCanvasFactory.getInstance)
            features <- (Features.getInstance)
            openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
            Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas 50 "Demo Thread")
            Control.Monad.void (RunnableCanvas.setCurrentThread this)
            Control.Monad.void (DemoCanvas.setRunning this True)
            if (jio (Features.isFeature features (jget ((jio (MainFeatureFactory.getInstance))).lOAD_ONDEMAND))) then do
                Control.Monad.void (ProgressCanvas.end progressCanvas)
            else do
                Control.Monad.void (ProgressCanvas.addNormalPortion progressCanvas 50 "Demo Thread Running")
            Control.Monad.void (FullScreenUtil.initOnRun ((jget (this).fullScreenUtil)) (javaCast this) (jio (RunnableCanvas.getCustomCommandListener this)))
            Control.Monad.void (DemoCanvas.initMenu this)
            Control.Monad.void (DemoCanvas.initPostPaint this)
            Control.Monad.void (DemoCanvas.updateDemoState this)
            when (jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL_AS_GAME_THREAD)))) $ do
                fix $ \loop -> pure () >>= \() -> when (((jtoObject (jget (this).gameCanvas)) == (jtoObject (jio (NullGameCanvas.getInstance)))) || (Prelude.not (jio (AllBinaryGameCanvas.isInitialized ((jget (this).gameCanvas)))))) $ javaIteration (loop) $ do
                    Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jget (JavaFieldOf.jfieldOf @"loopTimeHelper" (this)))))
                    Control.Monad.void (DemoCanvas.processGame this)
                    Control.Monad.void (RunnableCanvas.processLoopSleep this)
                demoGameRunnable <- (DemoGameRunnable.new_1 this)
                currentDisplayableFactory <- (CurrentDisplayableFactory.getInstance)
                Control.Monad.void (CurrentDisplayableFactory.setRunnable currentDisplayableFactory (javaCast demoGameRunnable))
                Control.Monad.void (CurrentDisplayableFactory.setMyCanvas currentDisplayableFactory (javaCast this))
                Control.Monad.void (OpenGLThreadUtil.onResume ((jio (OpenGLThreadUtil.getInstance))))
            if ((jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL_AS_GAME_THREAD)))) || (jio (J2MEUtil.isHTML))) then do
                demoGameRunnable <- (DemoGameRunnable.new_1 this)
                currentDisplayableFactory <- (CurrentDisplayableFactory.getInstance)
                Control.Monad.void (CurrentDisplayableFactory.setRunnable currentDisplayableFactory (javaCast demoGameRunnable))
                Control.Monad.void (CurrentDisplayableFactory.setMyCanvas currentDisplayableFactory (javaCast this))
            else do
                fix $ \loop -> pure () >>= \() -> when (jio (RunnableCanvas.isRunning this)) $ javaIteration (loop) $ do
                    Control.Monad.void (DemoCanvas.run3 this)
                Control.Monad.void (DemoCanvas.end this)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND_RUNNABLE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).rUN))
        pure ()


-- throws Exception
run3 :: (JavaObjectClass this_) => this_ -> IO (())
run3 object_ = jmethod object_ "run3" (\() -> (run3_impl (javaCast object_ :: DemoCanvas))) ()

run3_super :: (JavaObjectClass this_) => this_ -> IO (())
run3_super object_ = (run3_impl (javaCast object_ :: DemoCanvas))

run3_impl :: DemoCanvas -> IO (())
run3_impl this = do
        Control.Monad.void (TimeDelayHelper.setStartTimeTNT ((jget (JavaFieldOf.jfieldOf @"loopTimeHelper" (this)))))
        Control.Monad.void (DemoCanvas.processGame this)
        Control.Monad.void (RunnableCanvas.processLoopSleep this)
        pure ()


setRunning :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setRunning object_ a1 = jmethod object_ "setRunning" (\() -> (setRunning_impl (javaCast object_ :: DemoCanvas))) () a1

setRunning_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setRunning_super object_ a1 = (setRunning_impl (javaCast object_ :: DemoCanvas)) a1

setRunning_impl :: DemoCanvas -> Bool -> IO (())
setRunning_impl this running = do
        Control.Monad.void (RunnableCanvas.setRunning_super this.base running)
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget (JavaFieldOf.jfieldOf @"sET_RUNNING" (this))) e)
            ) $ do
            features <- (Features.getInstance)
            openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
            if running then do
                pure ()
            else do
                when ((((jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL)))) || (jio (J2MEUtil.isHTML)))) || (jget SWTUtil.isSWT)) $ do
                    currentDisplayableFactory <- (CurrentDisplayableFactory.getInstance)
                    Control.Monad.void (CurrentDisplayableFactory.clearRunnable currentDisplayableFactory)
                    Control.Monad.void (DemoCanvas.end this)
        pure ()


-- throws Exception
end :: (JavaObjectClass this_) => this_ -> IO (())
end object_ = jmethod object_ "end" (\() -> (end_impl (javaCast object_ :: DemoCanvas))) ()

end_super :: (JavaObjectClass this_) => this_ -> IO (())
end_super object_ = (end_impl (javaCast object_ :: DemoCanvas))

end_impl :: DemoCanvas -> IO (())
end_impl this = do
        progressCanvas <- (ProgressCanvasFactory.getInstance)
        features <- (Features.getInstance)
        Control.Monad.void (BaseGameStatistics.add ((jget (this).baseGameStatistics)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (DemoCanvas.bOT_GAME_STATS)))) (jio (BaseGameStatistics.toString ((jget (this).baseGameStatistics))))))) (jget ((jio (CommonSeps.getInstance))).nEW_LINE)))))))
        Control.Monad.void (BaseGameStatistics.init ((jget (this).baseGameStatistics)))
        when (jio (Features.isFeature features (jget ((jio (MainFeatureFactory.getInstance))).lOAD_ONDEMAND))) $ do
            Control.Monad.void (ProgressCanvas.start progressCanvas)
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Demo End" this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).rUN))
        Control.Monad.void (DemoCanvas.close this)
        Control.Monad.void (DisplayChangeEventHandler.removeListener ((jio (DisplayChangeEventHandler.getInstance))) (javaCast this))
        Control.Monad.void (DemoCanvas.stopGameDemo this)
        pure ()


setGameState :: (JavaObjectClass this_) => this_ -> GameState.GameState -> IO (())
setGameState object_ a1 = jmethod object_ "setGameState" (\() -> (setGameState_impl (javaCast object_ :: DemoCanvas))) () a1

setGameState_super :: (JavaObjectClass this_) => this_ -> GameState.GameState -> IO (())
setGameState_super object_ a1 = (setGameState_impl (javaCast object_ :: DemoCanvas)) a1

setGameState_impl :: DemoCanvas -> GameState.GameState -> IO (())
setGameState_impl this gameState = do
        pure ()


getGameState :: (JavaObjectClass this_) => this_ -> IO (GameState.GameState)
getGameState object_ = jmethod object_ "getGameState" (\() -> (getGameState_impl (javaCast object_ :: DemoCanvas))) ()

getGameState_super :: (JavaObjectClass this_) => this_ -> IO (GameState.GameState)
getGameState_super object_ = (getGameState_impl (javaCast object_ :: DemoCanvas))

getGameState_impl :: DemoCanvas -> IO (GameState.GameState)
getGameState_impl this = do
        jpure ((jget ((jget (this).gameStateFactory)).pLAYING_GAME_STATE))


getGameCanvasRunnableInterface :: (JavaObjectClass this_) => this_ -> IO (AllBinaryGameCanvas.AllBinaryGameCanvas)
getGameCanvasRunnableInterface object_ = jmethod object_ "getGameCanvasRunnableInterface" (\() -> (getGameCanvasRunnableInterface_impl (javaCast object_ :: DemoCanvas))) ()

getGameCanvasRunnableInterface_super :: (JavaObjectClass this_) => this_ -> IO (AllBinaryGameCanvas.AllBinaryGameCanvas)
getGameCanvasRunnableInterface_super object_ = (getGameCanvasRunnableInterface_impl (javaCast object_ :: DemoCanvas))

getGameCanvasRunnableInterface_impl :: DemoCanvas -> IO (AllBinaryGameCanvas.AllBinaryGameCanvas)
getGameCanvasRunnableInterface_impl this = do
        jpure ((jget (this).gameCanvas))


isDemoLoading :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDemoLoading object_ = jmethod object_ "isDemoLoading" (\() -> (isDemoLoading_impl (javaCast object_ :: DemoCanvas))) ()

isDemoLoading_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDemoLoading_super object_ = (isDemoLoading_impl (javaCast object_ :: DemoCanvas))

isDemoLoading_impl :: DemoCanvas -> IO (Bool)
isDemoLoading_impl this = do
    javaCatchReturn $ do
        gameCanvas <- jpure ((jget (this).gameCanvas))
        if ((jtoObject gameCanvas) == (jtoObject (jio (NullGameCanvas.getInstance)))) then do
            javaReturn (True :: Bool)
        else when (jio (AllBinaryGameCanvas.isInitialized gameCanvas)) $ do
            javaReturn (False :: Bool)
        jpure (True)


getState :: (JavaObjectClass this_) => this_ -> IO (Int)
getState object_ = jmethod object_ "getState" (\() -> (getState_impl (javaCast object_ :: DemoCanvas))) ()

getState_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getState_super object_ = (getState_impl (javaCast object_ :: DemoCanvas))

getState_impl :: DemoCanvas -> IO (Int)
getState_impl this = do
        jpure ((jget (this).state))


setState :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setState object_ a1 = jmethod object_ "setState" (\() -> (setState_impl (javaCast object_ :: DemoCanvas))) () a1

setState_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setState_super object_ a1 = (setState_impl (javaCast object_ :: DemoCanvas)) a1

setState_impl :: DemoCanvas -> Int -> IO (())
setState_impl this state = do
        jset (this).state (state)
        pure ()


isHighScoreSubmitted :: (JavaObjectClass this_) => this_ -> IO (Bool)
isHighScoreSubmitted object_ = jmethod object_ "isHighScoreSubmitted" (\() -> (isHighScoreSubmitted_impl (javaCast object_ :: DemoCanvas))) ()

isHighScoreSubmitted_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isHighScoreSubmitted_super object_ = (isHighScoreSubmitted_impl (javaCast object_ :: DemoCanvas))

isHighScoreSubmitted_impl :: DemoCanvas -> IO (Bool)
isHighScoreSubmitted_impl this = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Wow the AI got a high score!" this "isHighScoreSubmitted")
        jpure (False)


getRealHighScoresPaintable :: (JavaObjectClass this_) => this_ -> IO (HighScoresPaintable.HighScoresPaintable)
getRealHighScoresPaintable object_ = jmethod object_ "getRealHighScoresPaintable" (\() -> (getRealHighScoresPaintable_impl (javaCast object_ :: DemoCanvas))) ()

getRealHighScoresPaintable_super :: (JavaObjectClass this_) => this_ -> IO (HighScoresPaintable.HighScoresPaintable)
getRealHighScoresPaintable_super object_ = (getRealHighScoresPaintable_impl (javaCast object_ :: DemoCanvas))

getRealHighScoresPaintable_impl :: DemoCanvas -> IO (HighScoresPaintable.HighScoresPaintable)
getRealHighScoresPaintable_impl this = do
        jpure ((jget (this).realHighScoresPaintable))


setSpecialAnimationInterface :: (JavaObjectClass this_) => this_ -> SpecialAnimation.SpecialAnimation -> IO (())
setSpecialAnimationInterface object_ a1 = jmethod object_ "setSpecialAnimationInterface" (\() -> (setSpecialAnimationInterface_impl (javaCast object_ :: DemoCanvas))) () a1

setSpecialAnimationInterface_super :: (JavaObjectClass this_) => this_ -> SpecialAnimation.SpecialAnimation -> IO (())
setSpecialAnimationInterface_super object_ a1 = (setSpecialAnimationInterface_impl (javaCast object_ :: DemoCanvas)) a1

setSpecialAnimationInterface_impl :: DemoCanvas -> SpecialAnimation.SpecialAnimation -> IO (())
setSpecialAnimationInterface_impl this specialAnimationInterface = do
        Control.Monad.void (SpecialAnimation.setFrame specialAnimationInterface 0)
        jset (this).specialAnimationInterface (specialAnimationInterface)
        pure ()


getSpecialAnimationInterface :: (JavaObjectClass this_) => this_ -> IO (SpecialAnimation.SpecialAnimation)
getSpecialAnimationInterface object_ = jmethod object_ "getSpecialAnimationInterface" (\() -> (getSpecialAnimationInterface_impl (javaCast object_ :: DemoCanvas))) ()

getSpecialAnimationInterface_super :: (JavaObjectClass this_) => this_ -> IO (SpecialAnimation.SpecialAnimation)
getSpecialAnimationInterface_super object_ = (getSpecialAnimationInterface_impl (javaCast object_ :: DemoCanvas))

getSpecialAnimationInterface_impl :: DemoCanvas -> IO (SpecialAnimation.SpecialAnimation)
getSpecialAnimationInterface_impl this = do
        jpure ((jget (this).specialAnimationInterface))


setPaintableInterface :: (JavaObjectClass this_) => this_ -> PaintableInterface.PaintableInterface -> IO (())
setPaintableInterface object_ a1 = jmethod object_ "setPaintableInterface" (\() -> (setPaintableInterface_impl (javaCast object_ :: DemoCanvas))) () a1

setPaintableInterface_super :: (JavaObjectClass this_) => this_ -> PaintableInterface.PaintableInterface -> IO (())
setPaintableInterface_super object_ a1 = (setPaintableInterface_impl (javaCast object_ :: DemoCanvas)) a1

setPaintableInterface_impl :: DemoCanvas -> PaintableInterface.PaintableInterface -> IO (())
setPaintableInterface_impl this paintableInterface = do
        jset (this).paintableInterface (paintableInterface)
        pure ()


getPaintableInterface :: (JavaObjectClass this_) => this_ -> IO (PaintableInterface.PaintableInterface)
getPaintableInterface object_ = jmethod object_ "getPaintableInterface" (\() -> (getPaintableInterface_impl (javaCast object_ :: DemoCanvas))) ()

getPaintableInterface_super :: (JavaObjectClass this_) => this_ -> IO (PaintableInterface.PaintableInterface)
getPaintableInterface_super object_ = (getPaintableInterface_impl (javaCast object_ :: DemoCanvas))

getPaintableInterface_impl :: DemoCanvas -> IO (PaintableInterface.PaintableInterface)
getPaintableInterface_impl this = do
        jpure ((jget (this).paintableInterface))


setDefaultPaintableInterface :: (JavaObjectClass this_) => this_ -> Paintable.Paintable -> IO (())
setDefaultPaintableInterface object_ a1 = jmethod object_ "setDefaultPaintableInterface" (\() -> (setDefaultPaintableInterface_impl (javaCast object_ :: DemoCanvas))) () a1

setDefaultPaintableInterface_super :: (JavaObjectClass this_) => this_ -> Paintable.Paintable -> IO (())
setDefaultPaintableInterface_super object_ a1 = (setDefaultPaintableInterface_impl (javaCast object_ :: DemoCanvas)) a1

setDefaultPaintableInterface_impl :: DemoCanvas -> Paintable.Paintable -> IO (())
setDefaultPaintableInterface_impl this defaultPaintableInterface = do
        jset (this).defaultPaintableInterface (defaultPaintableInterface)
        pure ()


getDefaultPaintableInterface :: (JavaObjectClass this_) => this_ -> IO (Paintable.Paintable)
getDefaultPaintableInterface object_ = jmethod object_ "getDefaultPaintableInterface" (\() -> (getDefaultPaintableInterface_impl (javaCast object_ :: DemoCanvas))) ()

getDefaultPaintableInterface_super :: (JavaObjectClass this_) => this_ -> IO (Paintable.Paintable)
getDefaultPaintableInterface_super object_ = (getDefaultPaintableInterface_impl (javaCast object_ :: DemoCanvas))

getDefaultPaintableInterface_impl :: DemoCanvas -> IO (Paintable.Paintable)
getDefaultPaintableInterface_impl this = do
        jpure ((jget (this).defaultPaintableInterface))


getHighScoresFactoryInterface :: (JavaObjectClass this_) => this_ -> IO (HighScoresFactoryInterface.HighScoresFactoryInterface)
getHighScoresFactoryInterface object_ = jmethod object_ "getHighScoresFactoryInterface" (\() -> (getHighScoresFactoryInterface_impl (javaCast object_ :: DemoCanvas))) ()

getHighScoresFactoryInterface_super :: (JavaObjectClass this_) => this_ -> IO (HighScoresFactoryInterface.HighScoresFactoryInterface)
getHighScoresFactoryInterface_super object_ = (getHighScoresFactoryInterface_impl (javaCast object_ :: DemoCanvas))

getHighScoresFactoryInterface_impl :: DemoCanvas -> IO (HighScoresFactoryInterface.HighScoresFactoryInterface)
getHighScoresFactoryInterface_impl this = do
        jpure ((jget (this).highScoresFactoryInterface))


setMenuInputProcessor :: (JavaObjectClass this_) => this_ -> BasicMenuInputProcessor.BasicMenuInputProcessor -> IO (())
setMenuInputProcessor object_ a1 = jmethod object_ "setMenuInputProcessor" (\() -> (setMenuInputProcessor_impl (javaCast object_ :: DemoCanvas))) () a1

setMenuInputProcessor_super :: (JavaObjectClass this_) => this_ -> BasicMenuInputProcessor.BasicMenuInputProcessor -> IO (())
setMenuInputProcessor_super object_ a1 = (setMenuInputProcessor_impl (javaCast object_ :: DemoCanvas)) a1

setMenuInputProcessor_impl :: DemoCanvas -> BasicMenuInputProcessor.BasicMenuInputProcessor -> IO (())
setMenuInputProcessor_impl this menuInputProcessor = do
        jset (this).menuInputProcessor (menuInputProcessor)
        pure ()


getMenuInputProcessor :: (JavaObjectClass this_) => this_ -> IO (BasicMenuInputProcessor.BasicMenuInputProcessor)
getMenuInputProcessor object_ = jmethod object_ "getMenuInputProcessor" (\() -> (getMenuInputProcessor_impl (javaCast object_ :: DemoCanvas))) ()

getMenuInputProcessor_super :: (JavaObjectClass this_) => this_ -> IO (BasicMenuInputProcessor.BasicMenuInputProcessor)
getMenuInputProcessor_super object_ = (getMenuInputProcessor_impl (javaCast object_ :: DemoCanvas))

getMenuInputProcessor_impl :: DemoCanvas -> IO (BasicMenuInputProcessor.BasicMenuInputProcessor)
getMenuInputProcessor_impl this = do
        jpure ((jget (this).menuInputProcessor))


getMenuForm :: (JavaObjectClass this_) => this_ -> IO (ScrollSelectionForm.ScrollSelectionForm)
getMenuForm object_ = jmethod object_ "getMenuForm" (\() -> (getMenuForm_impl (javaCast object_ :: DemoCanvas))) ()

getMenuForm_super :: (JavaObjectClass this_) => this_ -> IO (ScrollSelectionForm.ScrollSelectionForm)
getMenuForm_super object_ = (getMenuForm_impl (javaCast object_ :: DemoCanvas))

getMenuForm_impl :: DemoCanvas -> IO (ScrollSelectionForm.ScrollSelectionForm)
getMenuForm_impl this = do
        jpure ((jget (this).menuForm))


setMenuForm :: (JavaObjectClass this_) => this_ -> ScrollSelectionForm.ScrollSelectionForm -> IO (())
setMenuForm object_ a1 = jmethod object_ "setMenuForm" (\() -> (setMenuForm_impl (javaCast object_ :: DemoCanvas))) () a1

setMenuForm_super :: (JavaObjectClass this_) => this_ -> ScrollSelectionForm.ScrollSelectionForm -> IO (())
setMenuForm_super object_ a1 = (setMenuForm_impl (javaCast object_ :: DemoCanvas)) a1

setMenuForm_impl :: DemoCanvas -> ScrollSelectionForm.ScrollSelectionForm -> IO (())
setMenuForm_impl this menuForm = do
        jset (this).menuForm (menuForm)
        pure ()


isInitialized :: (JavaObjectClass this_) => this_ -> IO (Bool)
isInitialized object_ = jmethod object_ "isInitialized" (\() -> (isInitialized_impl (javaCast object_ :: DemoCanvas))) ()

isInitialized_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isInitialized_super object_ = (isInitialized_impl (javaCast object_ :: DemoCanvas))

isInitialized_impl :: DemoCanvas -> IO (Bool)
isInitialized_impl this = do
        jpure ((jget (this).initialized))


getOverlayPaintable :: (JavaObjectClass this_) => this_ -> IO (Paintable.Paintable)
getOverlayPaintable object_ = jmethod object_ "getOverlayPaintable" (\() -> (getOverlayPaintable_impl (javaCast object_ :: DemoCanvas))) ()

getOverlayPaintable_super :: (JavaObjectClass this_) => this_ -> IO (Paintable.Paintable)
getOverlayPaintable_super object_ = (getOverlayPaintable_impl (javaCast object_ :: DemoCanvas))

getOverlayPaintable_impl :: DemoCanvas -> IO (Paintable.Paintable)
getOverlayPaintable_impl this = do
        jpure ((javaCast (jget (this).overlayPaintable) :: Paintable.Paintable))


setBasicGameDemoPaintable :: (JavaObjectClass this_) => this_ -> StatePaintable.StatePaintable -> IO (())
setBasicGameDemoPaintable object_ a1 = jmethod object_ "setBasicGameDemoPaintable" (\() -> (setBasicGameDemoPaintable_impl (javaCast object_ :: DemoCanvas))) () a1

setBasicGameDemoPaintable_super :: (JavaObjectClass this_) => this_ -> StatePaintable.StatePaintable -> IO (())
setBasicGameDemoPaintable_super object_ a1 = (setBasicGameDemoPaintable_impl (javaCast object_ :: DemoCanvas)) a1

setBasicGameDemoPaintable_impl :: DemoCanvas -> StatePaintable.StatePaintable -> IO (())
setBasicGameDemoPaintable_impl this basicGameDemoPaintable = do
        jset (this).basicGameDemoPaintable (basicGameDemoPaintable)
        pure ()


getBasicGameDemoPaintable :: (JavaObjectClass this_) => this_ -> IO (StatePaintable.StatePaintable)
getBasicGameDemoPaintable object_ = jmethod object_ "getBasicGameDemoPaintable" (\() -> (getBasicGameDemoPaintable_impl (javaCast object_ :: DemoCanvas))) ()

getBasicGameDemoPaintable_super :: (JavaObjectClass this_) => this_ -> IO (StatePaintable.StatePaintable)
getBasicGameDemoPaintable_super object_ = (getBasicGameDemoPaintable_impl (javaCast object_ :: DemoCanvas))

getBasicGameDemoPaintable_impl :: DemoCanvas -> IO (StatePaintable.StatePaintable)
getBasicGameDemoPaintable_impl this = do
        jpure ((jget (this).basicGameDemoPaintable))


setTempWait :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setTempWait object_ a1 = jmethod object_ "setTempWait" (\() -> (setTempWait_impl (javaCast object_ :: DemoCanvas))) () a1

setTempWait_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setTempWait_super object_ a1 = (setTempWait_impl (javaCast object_ :: DemoCanvas)) a1

setTempWait_impl :: DemoCanvas -> Int -> IO (())
setTempWait_impl this tempWait = do
        jset (this).tempWait (tempWait)
        pure ()


getTempWait :: (JavaObjectClass this_) => this_ -> IO (Int)
getTempWait object_ = jmethod object_ "getTempWait" (\() -> (getTempWait_impl (javaCast object_ :: DemoCanvas))) ()

getTempWait_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getTempWait_super object_ = (getTempWait_impl (javaCast object_ :: DemoCanvas))

getTempWait_impl :: DemoCanvas -> IO (Int)
getTempWait_impl this = do
        jpure ((jget (this).tempWait))


isSingleThread :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSingleThread object_ = jmethod object_ "isSingleThread" (\() -> (isSingleThread_impl (javaCast object_ :: DemoCanvas))) ()

isSingleThread_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isSingleThread_super object_ = (isSingleThread_impl (javaCast object_ :: DemoCanvas))

isSingleThread_impl :: DemoCanvas -> IO (Bool)
isSingleThread_impl this = do
        jpure (((jio (OpenGLFeatureUtil.isAnyThreed ((jio (OpenGLFeatureUtil.getInstance))))) || (jget SWTUtil.isSWT)))


isRunningInAnotherThread :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunningInAnotherThread object_ = jmethod object_ "isRunningInAnotherThread" (\() -> (isRunningInAnotherThread_impl (javaCast object_ :: DemoCanvas))) ()

isRunningInAnotherThread_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunningInAnotherThread_super object_ = (isRunningInAnotherThread_impl (javaCast object_ :: DemoCanvas))

isRunningInAnotherThread_impl :: DemoCanvas -> IO (Bool)
isRunningInAnotherThread_impl this = do
    javaCatchReturn $ do
        features <- (Features.getInstance)
        openGLFeatureFactory <- (OpenGLFeatureFactory.getInstance)
        if (jio (Features.isDefault features (javaCast (jget (openGLFeatureFactory).oPENGL_AS_GAME_THREAD)))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn =<< (RunnableCanvas.isRunning this)


getGameInitializationInterfaceFactoryInterface :: (JavaObjectClass this_) => this_ -> IO (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory)
getGameInitializationInterfaceFactoryInterface object_ = jmethod object_ "getGameInitializationInterfaceFactoryInterface" (\() -> (getGameInitializationInterfaceFactoryInterface_impl (javaCast object_ :: DemoCanvas))) ()

getGameInitializationInterfaceFactoryInterface_super :: (JavaObjectClass this_) => this_ -> IO (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory)
getGameInitializationInterfaceFactoryInterface_super object_ = (getGameInitializationInterfaceFactoryInterface_impl (javaCast object_ :: DemoCanvas))

getGameInitializationInterfaceFactoryInterface_impl :: DemoCanvas -> IO (BasicBuildGameInitializerFactory.BasicBuildGameInitializerFactory)
getGameInitializationInterfaceFactoryInterface_impl this = do
        jpure ((jget (this).gameInitializationInterfaceFactoryInterface))


getType :: (JavaObjectClass this_) => this_ -> IO (Int)
getType object_ = jmethod object_ "getType" (\() -> (getType_impl (javaCast object_ :: DemoCanvas))) ()

getType_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getType_super object_ = (getType_impl (javaCast object_ :: DemoCanvas))

getType_impl :: DemoCanvas -> IO (Int)
getType_impl this = do
        jpure (DemoCanvas.tYPE)


getTitle :: (JavaObjectClass this_) => this_ -> IO (String)
getTitle object_ = jmethod object_ "getTitle" (\() -> (getTitle_impl (javaCast object_ :: DemoCanvas))) ()

getTitle_super :: (JavaObjectClass this_) => this_ -> IO (String)
getTitle_super object_ = (getTitle_impl (javaCast object_ :: DemoCanvas))

getTitle_impl :: DemoCanvas -> IO (String)
getTitle_impl this = do
        (RunnableCanvas.getTitle_super this.base)


isPaused :: (JavaObjectClass this_) => this_ -> IO (Bool)
isPaused object_ = jmethod object_ "isPaused" (\() -> (isPaused_impl (javaCast object_ :: DemoCanvas))) ()

isPaused_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isPaused_super object_ = (isPaused_impl (javaCast object_ :: DemoCanvas))

isPaused_impl :: DemoCanvas -> IO (Bool)
isPaused_impl this = do
        (RunnableCanvas.isPaused_super this.base)



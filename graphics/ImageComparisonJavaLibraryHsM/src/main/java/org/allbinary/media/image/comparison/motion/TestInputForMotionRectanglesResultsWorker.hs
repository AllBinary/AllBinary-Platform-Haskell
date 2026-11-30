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
-- package org.allbinary.media.image.comparison.motion
module TestInputForMotionRectanglesResultsWorker where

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
import qualified MotionRectanglesResultsEvent -- same package or java.lang
import qualified MotionRectangles -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified Rectangle -- java.awt.Rectangle
import qualified InputEvent -- java.awt.event.InputEvent
import qualified KeyEvent -- java.awt.event.KeyEvent
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified InputRobotFactory -- org.allbinary.input.automation.robot.InputRobotFactory
import qualified InputRobotInterface -- org.allbinary.input.automation.robot.InputRobotInterface
import qualified TempInputRobotNames -- org.allbinary.input.automation.robot.TempInputRobotNames
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified MotionRectanglesResultsListener

default (Int, Int64, Double)

-- implements MotionRectanglesResultsListener
data TestInputForMotionRectanglesResultsWorker = TestInputForMotionRectanglesResultsWorker
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , index :: IORef (Int64)
    , running :: IORef (Bool)
    , motionRectanglesVector :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull TestInputForMotionRectanglesResultsWorker where
    javaNull = javaNullRecord "TestInputForMotionRectanglesResultsWorker"

instance JavaEquals TestInputForMotionRectanglesResultsWorker where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TestInputForMotionRectanglesResultsWorker where
    (==) = jrecordEquals

instance JavaObjectClass TestInputForMotionRectanglesResultsWorker where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TestInputForMotionRectanglesResultsWorker a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" TestInputForMotionRectanglesResultsWorker a where
    jfieldOf object = object.commonStrings

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "index" TestInputForMotionRectanglesResultsWorker a where
    jfieldOf object = object.index

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "running" TestInputForMotionRectanglesResultsWorker a where
    jfieldOf object = object.running

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "motionRectanglesVector" TestInputForMotionRectanglesResultsWorker a where
    jfieldOf object = object.motionRectanglesVector

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TestInputForMotionRectanglesResultsWorker
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    index <- newIORef 0
    running <- newIORef False
    motionRectanglesVector <- newIORef javaNull
    let this = TestInputForMotionRectanglesResultsWorker header_ logUtil commonStrings index running motionRectanglesVector
    jregisterLevel header_ this
    MotionRectanglesResultsListener.registerInterface_ header_
    jregisterMethod header_ "getMotionRectanglesVector" (\() -> getMotionRectanglesVector_impl this)
    jregisterMethod header_ "onMotionRectanglesImageComparisonResultsEvent" (\() -> onMotionRectanglesImageComparisonResultsEvent_impl this)
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "isRunning" (\() -> isRunning_impl this)
    jregisterMethod header_ "setRunning" (\() -> setRunning_impl this)
    jregisterMethod header_ "run" (\() -> run_impl this)
    pure this

initFields_ :: TestInputForMotionRectanglesResultsWorker -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO TestInputForMotionRectanglesResultsWorker
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TestInputForMotionRectanglesResultsWorker -> IO ()
init_ this = do
        initFields_ this
        assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jset (this).motionRectanglesVector (assignedValue)
        pure ()


getMotionRectanglesVector :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getMotionRectanglesVector object_ = jmethod object_ "getMotionRectanglesVector" (\() -> (getMotionRectanglesVector_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) ()

getMotionRectanglesVector_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getMotionRectanglesVector_super object_ = (getMotionRectanglesVector_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))

getMotionRectanglesVector_impl :: TestInputForMotionRectanglesResultsWorker -> IO (BasicArrayList.BasicArrayList)
getMotionRectanglesVector_impl this = do
        jpure ((jget (this).motionRectanglesVector))


onMotionRectanglesImageComparisonResultsEvent :: (JavaObjectClass this_) => this_ -> MotionRectanglesResultsEvent.MotionRectanglesResultsEvent -> IO (())
onMotionRectanglesImageComparisonResultsEvent object_ a1 = jmethod object_ "onMotionRectanglesImageComparisonResultsEvent" (\() -> (onMotionRectanglesImageComparisonResultsEvent_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) () a1

onMotionRectanglesImageComparisonResultsEvent_super :: (JavaObjectClass this_) => this_ -> MotionRectanglesResultsEvent.MotionRectanglesResultsEvent -> IO (())
onMotionRectanglesImageComparisonResultsEvent_super object_ a1 = (onMotionRectanglesImageComparisonResultsEvent_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker)) a1

onMotionRectanglesImageComparisonResultsEvent_impl :: TestInputForMotionRectanglesResultsWorker -> MotionRectanglesResultsEvent.MotionRectanglesResultsEvent -> IO (())
onMotionRectanglesImageComparisonResultsEvent_impl this motionRectanglesImageComparisonResultsEvent = do
        Control.Monad.void (BasicArrayList.add ((jio (TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector this))) (jio (MotionRectanglesResultsEvent.getMotionRectangles motionRectanglesImageComparisonResultsEvent)))
        Control.Monad.void (TestInputForMotionRectanglesResultsWorker.run this)
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker)) a1

onEvent_impl :: TestInputForMotionRectanglesResultsWorker -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this allBinaryEventObject = do
        Control.Monad.void (TestInputForMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent this (javaCast allBinaryEventObject :: MotionRectanglesResultsEvent.MotionRectanglesResultsEvent))
        pure ()


isRunning :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning object_ = jmethod object_ "isRunning" (\() -> (isRunning_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) ()

isRunning_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isRunning_super object_ = (isRunning_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))

isRunning_impl :: TestInputForMotionRectanglesResultsWorker -> IO (Bool)
isRunning_impl this = do
        jpure ((jget (this).running))


setRunning :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setRunning object_ a1 = jmethod object_ "setRunning" (\() -> (setRunning_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) () a1

setRunning_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
setRunning_super object_ a1 = (setRunning_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker)) a1

setRunning_impl :: TestInputForMotionRectanglesResultsWorker -> Bool -> IO (())
setRunning_impl this running = do
        jset (this).running (running)
        pure ()


run :: (JavaObjectClass this_) => this_ -> IO (())
run object_ = jmethod object_ "run" (\() -> (run_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))) ()

run_super :: (JavaObjectClass this_) => this_ -> IO (())
run_super object_ = (run_impl (javaCast object_ :: TestInputForMotionRectanglesResultsWorker))

run_impl :: TestInputForMotionRectanglesResultsWorker -> IO (())
run_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).rUN) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).rUN))
            Control.Monad.void (TestInputForMotionRectanglesResultsWorker.setRunning this True)
            timeHelper <- (TimeDelayHelper.new_1 1000)
            Control.Monad.void (TimeDelayHelper.setStartTimeTNT timeHelper)
            motionRectangles <- jpure ((javaCast (jio (BasicArrayList.get ((jio (TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector this))) 0)) :: MotionRectangles.MotionRectangles))
            motionRectangleVector <- (MotionRectangles.getVector motionRectangles)
            when ((jio (BasicArrayList.size motionRectangleVector)) > 0) $ do
                rectangle <- jpure ((javaCast (jio (BasicArrayList.get motionRectangleVector 0)) :: Rectangle.Rectangle))
                robotHashtable <- (InputRobotFactory.get_j0 ((jio (InputRobotFactory.getInstance))))
                inputTypeNameArray <- (ABHashtable.toArray ((jio (ABHashtable.keySet robotHashtable))))
                size <- jpure ((jlength inputTypeNameArray))
                forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                    inputTypeNameString <- jpure ((javaCast (jindex inputTypeNameArray (index)) :: String))
                    inputRobotInterface <- jpure ((javaCast (jio (ABHashtable.get robotHashtable inputTypeNameString)) :: InputRobotInterface.InputRobotInterface))
                    Control.Monad.void (InputRobotInterface.mouseMoveToTarget_j1 inputRobotInterface rectangle)
                    when ((Prelude.fromEnum (Prelude.compare (jio (InputRobotInterface.getName inputRobotInterface)) (TempInputRobotNames.dX_NAME)) - 1) == 0) $ do
                        Control.Monad.void (InputRobotInterface.mousePress inputRobotInterface (InputEvent.bUTTON1_MASK))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.mouseRelease inputRobotInterface (InputEvent.bUTTON1_MASK))
                        Control.Monad.void (InputRobotInterface.mousePress inputRobotInterface (InputEvent.bUTTON2_MASK))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.mouseRelease inputRobotInterface (InputEvent.bUTTON2_MASK))
                        Control.Monad.void (InputRobotInterface.mousePress inputRobotInterface (InputEvent.bUTTON3_MASK))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.mouseRelease inputRobotInterface (InputEvent.bUTTON3_MASK))
                        Control.Monad.void (InputRobotInterface.keyPress inputRobotInterface (KeyEvent.vK_1))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.keyRelease inputRobotInterface (KeyEvent.vK_1))
                        Control.Monad.void (InputRobotInterface.keyPress inputRobotInterface (KeyEvent.vK_2))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.keyRelease inputRobotInterface (KeyEvent.vK_2))
                        Control.Monad.void (InputRobotInterface.keyPress inputRobotInterface (KeyEvent.vK_3))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.keyRelease inputRobotInterface (KeyEvent.vK_3))
                        Control.Monad.void (InputRobotInterface.keyPress inputRobotInterface (KeyEvent.vK_4))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.keyRelease inputRobotInterface (KeyEvent.vK_4))
                        Control.Monad.void (InputRobotInterface.keyPress inputRobotInterface (KeyEvent.vK_F1))
                        Control.Monad.void (threadDelay (Prelude.fromIntegral 300 * 1000))
                        Control.Monad.void (InputRobotInterface.keyRelease inputRobotInterface (KeyEvent.vK_F1))
            jset (this).index ((jget (this).index) + 1)
            Control.Monad.void (BasicArrayList.remove ((jio (TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector this))) motionRectangles)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jio (CommonLabels.getInstance))).eLAPSED) ++ javaToString (jio (TimeDelayHelper.getElapsedTNT timeHelper))) this (jget ((jget (this).commonStrings)).rUN))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eND) this (jget ((jget (this).commonStrings)).rUN))
        pure ()



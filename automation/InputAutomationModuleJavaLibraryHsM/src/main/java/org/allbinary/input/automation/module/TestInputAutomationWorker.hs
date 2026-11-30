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
-- package org.allbinary.input.automation.module
module TestInputAutomationWorker where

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
import qualified ScreenCaptureImagesWorker -- org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker
import qualified ImageComparisonWorker -- org.allbinary.media.image.comparison.ImageComparisonWorker
import qualified SaveImageComparisonWorker -- org.allbinary.media.image.comparison.SaveImageComparisonWorker
import qualified MotionRectanglesWorker -- org.allbinary.media.image.comparison.motion.MotionRectanglesWorker
import qualified SaveMotionRectanglesResultsWorker -- org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker
import qualified TestInputForMotionRectanglesResultsWorker -- org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker

default (Int, Int64, Double)

data TestInputAutomationWorker = TestInputAutomationWorker
    { header_ :: JavaHeader
    , captureWorker :: IORef (ScreenCaptureImagesWorker.ScreenCaptureImagesWorker)
    , imageComparisonWorker :: IORef (ImageComparisonWorker.ImageComparisonWorker)
    , motionRectanglesWorker :: IORef (MotionRectanglesWorker.MotionRectanglesWorker)
    , changedPixelsImageComparisonResultsWorker :: IORef (SaveImageComparisonWorker.SaveImageComparisonWorker)
    , saveMotionRectanglesAsImagesWorker :: IORef (SaveMotionRectanglesResultsWorker.SaveMotionRectanglesResultsWorker)
    , moveMouseToFirstMotionRectanglesResultsWorker :: IORef (TestInputForMotionRectanglesResultsWorker.TestInputForMotionRectanglesResultsWorker)
    }

instance JavaNull TestInputAutomationWorker where
    javaNull = javaNullRecord "TestInputAutomationWorker"

instance JavaEquals TestInputAutomationWorker where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TestInputAutomationWorker where
    (==) = jrecordEquals

instance JavaObjectClass TestInputAutomationWorker where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.module.TestInputAutomationWorker"

instance (a ~ (ScreenCaptureImagesWorker.ScreenCaptureImagesWorker)) => JavaFieldOf.JFieldOf "captureWorker" TestInputAutomationWorker a where
    jfieldOf object = object.captureWorker

instance (a ~ (ImageComparisonWorker.ImageComparisonWorker)) => JavaFieldOf.JFieldOf "imageComparisonWorker" TestInputAutomationWorker a where
    jfieldOf object = object.imageComparisonWorker

instance (a ~ (MotionRectanglesWorker.MotionRectanglesWorker)) => JavaFieldOf.JFieldOf "motionRectanglesWorker" TestInputAutomationWorker a where
    jfieldOf object = object.motionRectanglesWorker

instance (a ~ (SaveImageComparisonWorker.SaveImageComparisonWorker)) => JavaFieldOf.JFieldOf "changedPixelsImageComparisonResultsWorker" TestInputAutomationWorker a where
    jfieldOf object = object.changedPixelsImageComparisonResultsWorker

instance (a ~ (SaveMotionRectanglesResultsWorker.SaveMotionRectanglesResultsWorker)) => JavaFieldOf.JFieldOf "saveMotionRectanglesAsImagesWorker" TestInputAutomationWorker a where
    jfieldOf object = object.saveMotionRectanglesAsImagesWorker

instance (a ~ (TestInputForMotionRectanglesResultsWorker.TestInputForMotionRectanglesResultsWorker)) => JavaFieldOf.JFieldOf "moveMouseToFirstMotionRectanglesResultsWorker" TestInputAutomationWorker a where
    jfieldOf object = object.moveMouseToFirstMotionRectanglesResultsWorker

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TestInputAutomationWorker
newRecord_ = do
    header_ <- newJavaHeader
    captureWorker <- newIORef javaNull
    imageComparisonWorker <- newIORef javaNull
    motionRectanglesWorker <- newIORef javaNull
    changedPixelsImageComparisonResultsWorker <- newIORef javaNull
    saveMotionRectanglesAsImagesWorker <- newIORef javaNull
    moveMouseToFirstMotionRectanglesResultsWorker <- newIORef javaNull
    let this = TestInputAutomationWorker header_ captureWorker imageComparisonWorker motionRectanglesWorker changedPixelsImageComparisonResultsWorker saveMotionRectanglesAsImagesWorker moveMouseToFirstMotionRectanglesResultsWorker
    jregisterLevel header_ this
    pure this

initFields_ :: TestInputAutomationWorker -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TestInputAutomationWorker
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TestInputAutomationWorker -> IO ()
init_ this = do
        initFields_ this
        assignedValue <- (ScreenCaptureImagesWorker.new_)
        jset (this).captureWorker (assignedValue)
        assignedValue <- (SaveImageComparisonWorker.new_)
        jset (this).changedPixelsImageComparisonResultsWorker (assignedValue)
        assignedValue <- (SaveMotionRectanglesResultsWorker.new_)
        jset (this).saveMotionRectanglesAsImagesWorker (assignedValue)
        assignedValue <- (TestInputForMotionRectanglesResultsWorker.new_)
        jset (this).moveMouseToFirstMotionRectanglesResultsWorker (assignedValue)
        Control.Monad.void (MotionRectanglesWorker.addListenerInterface ((jget (this).motionRectanglesWorker)) (javaCast (jget (this).saveMotionRectanglesAsImagesWorker)))
        Control.Monad.void (MotionRectanglesWorker.addListenerInterface ((jget (this).motionRectanglesWorker)) (javaCast (jget (this).moveMouseToFirstMotionRectanglesResultsWorker)))
        Control.Monad.void (ImageComparisonWorker.addListenerInterface ((jget (this).imageComparisonWorker)) (javaCast (jget (this).changedPixelsImageComparisonResultsWorker)))
        Control.Monad.void (ImageComparisonWorker.addListenerInterface ((jget (this).imageComparisonWorker)) (javaCast (jget (this).motionRectanglesWorker)))
        Control.Monad.void (ScreenCaptureImagesWorker.addListenerInterface ((jget (this).captureWorker)) (javaCast (jget (this).imageComparisonWorker)))
        pure ()



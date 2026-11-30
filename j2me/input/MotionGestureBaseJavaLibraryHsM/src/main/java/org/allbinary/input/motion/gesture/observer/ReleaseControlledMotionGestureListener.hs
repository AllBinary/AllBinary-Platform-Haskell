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
-- package org.allbinary.input.motion.gesture.observer
module ReleaseControlledMotionGestureListener where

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
import qualified CompleteMotionGestureListenerInterface -- same package or java.lang
import qualified MotionGestureEvent -- same package or java.lang
import qualified MotionGestureInput -- org.allbinary.input.motion.gesture.MotionGestureInput
import qualified TouchMotionGestureFactory -- org.allbinary.input.motion.gesture.TouchMotionGestureFactory
import qualified ForcedLogUtil -- org.allbinary.logic.communication.log.ForcedLogUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified AllBinaryEventObject -- org.allbinary.logic.util.event.AllBinaryEventObject
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified MotionGestureEventListener

default (Int, Int64, Double)

-- implements MotionGestureEventListener
data ReleaseControlledMotionGestureListener = ReleaseControlledMotionGestureListener
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , currentMotionGesture :: IORef (MotionGestureInput.MotionGestureInput)
    , isMouseGestureOccurring :: IORef (Bool)
    , motionGestureCollection :: IORef (BasicArrayList.BasicArrayList)
    , signed :: IORef (CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface)
    }

instance JavaNull ReleaseControlledMotionGestureListener where
    javaNull = javaNullRecord "ReleaseControlledMotionGestureListener"

instance JavaEquals ReleaseControlledMotionGestureListener where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ReleaseControlledMotionGestureListener where
    (==) = jrecordEquals

instance JavaObjectClass ReleaseControlledMotionGestureListener where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.gesture.observer.ReleaseControlledMotionGestureListener"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.commonStrings

instance (a ~ (MotionGestureInput.MotionGestureInput)) => JavaFieldOf.JFieldOf "currentMotionGesture" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.currentMotionGesture

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "isMouseGestureOccurring" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.isMouseGestureOccurring

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "motionGestureCollection" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.motionGestureCollection

instance (a ~ (CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface)) => JavaFieldOf.JFieldOf "signed" ReleaseControlledMotionGestureListener a where
    jfieldOf object = object.signed

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ReleaseControlledMotionGestureListener
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    currentMotionGesture <- newIORef javaNull
    isMouseGestureOccurring <- newIORef False
    motionGestureCollection <- newIORef javaNull
    signed <- newIORef javaNull
    let this = ReleaseControlledMotionGestureListener header_ logUtil commonStrings currentMotionGesture isMouseGestureOccurring motionGestureCollection signed
    jregisterLevel header_ this
    MotionGestureEventListener.registerInterface_ header_
    jregisterMethod header_ "onEvent" (\() -> onEvent_impl this)
    jregisterMethod header_ "onUpMotionGestureEvent" (\() -> onUpMotionGestureEvent_impl this)
    jregisterMethod header_ "onDownMotionGestureEvent" (\() -> onDownMotionGestureEvent_impl this)
    jregisterMethod header_ "onLeftMotionGestureEvent" (\() -> onLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onRightMotionGestureEvent" (\() -> onRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalDownRightMotionGestureEvent" (\() -> onDiagonalDownRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalDownLeftMotionGestureEvent" (\() -> onDiagonalDownLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalUpRightMotionGestureEvent" (\() -> onDiagonalUpRightMotionGestureEvent_impl this)
    jregisterMethod header_ "onDiagonalUpLeftMotionGestureEvent" (\() -> onDiagonalUpLeftMotionGestureEvent_impl this)
    jregisterMethod header_ "onPressedMotionGestureEvent" (\() -> onPressedMotionGestureEvent_impl this)
    jregisterMethod header_ "onScrolledMotionGestureEvent" (\() -> onScrolledMotionGestureEvent_impl this)
    jregisterMethod header_ "released" (\() -> released_impl this)
    jregisterMethod header_ "onMotionGestureEvent" (\() -> onMotionGestureEvent_impl this)
    pure this

initFields_ :: ReleaseControlledMotionGestureListener -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.currentMotionGesture ((jget ((jio (TouchMotionGestureFactory.getInstance))).nO_MOTION))
    jset this.isMouseGestureOccurring (False)
    jset this.motionGestureCollection =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
    pure ()

new_1 :: CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface -> IO ReleaseControlledMotionGestureListener
new_1 signed = do
    this <- newRecord_
    init_1 this signed
    pure this

init_1 :: ReleaseControlledMotionGestureListener -> CompleteMotionGestureListenerInterface.CompleteMotionGestureListenerInterface -> IO ()
init_1 this signed = do
        initFields_ this
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        jset (this).signed (signed)
        pure ()


onEvent :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent object_ a1 = jmethod object_ "onEvent" (\() -> (onEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onEvent_super :: (JavaObjectClass this_) => this_ -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_super object_ a1 = (onEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onEvent_impl :: ReleaseControlledMotionGestureListener -> AllBinaryEventObject.AllBinaryEventObject -> IO (())
onEvent_impl this eventObject = do
        Control.Monad.void (ForcedLogUtil.log (jget ((jget (this).commonStrings)).nOT_IMPLEMENTED) this)
        pure ()


onUpMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent object_ a1 = jmethod object_ "onUpMotionGestureEvent" (\() -> (onUpMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onUpMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent_super object_ a1 = (onUpMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onUpMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onUpMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDownMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent object_ a1 = jmethod object_ "onDownMotionGestureEvent" (\() -> (onDownMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onDownMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent_super object_ a1 = (onDownMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onDownMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDownMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent object_ a1 = jmethod object_ "onLeftMotionGestureEvent" (\() -> (onLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent_super object_ a1 = (onLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onLeftMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent object_ a1 = jmethod object_ "onRightMotionGestureEvent" (\() -> (onRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent_super object_ a1 = (onRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onRightMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalDownRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalDownRightMotionGestureEvent" (\() -> (onDiagonalDownRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onDiagonalDownRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent_super object_ a1 = (onDiagonalDownRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onDiagonalDownRightMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalDownLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalDownLeftMotionGestureEvent" (\() -> (onDiagonalDownLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onDiagonalDownLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent_super object_ a1 = (onDiagonalDownLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onDiagonalDownLeftMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalDownLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalUpRightMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalUpRightMotionGestureEvent" (\() -> (onDiagonalUpRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onDiagonalUpRightMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent_super object_ a1 = (onDiagonalUpRightMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onDiagonalUpRightMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpRightMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onDiagonalUpLeftMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent object_ a1 = jmethod object_ "onDiagonalUpLeftMotionGestureEvent" (\() -> (onDiagonalUpLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onDiagonalUpLeftMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent_super object_ a1 = (onDiagonalUpLeftMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onDiagonalUpLeftMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onDiagonalUpLeftMotionGestureEvent_impl this ev = do
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onPressedMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent object_ a1 = jmethod object_ "onPressedMotionGestureEvent" (\() -> (onPressedMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onPressedMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent_super object_ a1 = (onPressedMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onPressedMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onPressedMotionGestureEvent_impl this ev = do
        jset (this).isMouseGestureOccurring (True)
        jset (this).currentMotionGesture ((jget ((jio (TouchMotionGestureFactory.getInstance))).nO_MOTION))
        Control.Monad.void (ReleaseControlledMotionGestureListener.onMotionGestureEvent this ev)
        pure ()


onScrolledMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent object_ a1 = jmethod object_ "onScrolledMotionGestureEvent" (\() -> (onScrolledMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onScrolledMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_super object_ a1 = (onScrolledMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onScrolledMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onScrolledMotionGestureEvent_impl this motionGestureEvent = do
        pure ()


released :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
released object_ a1 = jmethod object_ "released" (\() -> (released_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

released_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
released_super object_ a1 = (released_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

released_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
released_impl this ev = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (this).commonStrings)).eXCEPTION_LABEL)))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) (jio (MotionGestureEvent.getMotionGesture ev))))))))) this "release" e)
            ) $ do
            when ((jget (this).isMouseGestureOccurring) == False) $ do
                javaReturn (())
            jset (this).isMouseGestureOccurring (False)
            Control.Monad.void (CompleteMotionGestureListenerInterface.onMotionGestureCompleted ((jget (this).signed)) (jget (this).motionGestureCollection))
            Control.Monad.void (BasicArrayList.clear ((jget (this).motionGestureCollection)))
    pure ()


onMotionGestureEvent :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent object_ a1 = jmethod object_ "onMotionGestureEvent" (\() -> (onMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener))) () a1

onMotionGestureEvent_super :: (JavaObjectClass this_) => this_ -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_super object_ a1 = (onMotionGestureEvent_impl (javaCast object_ :: ReleaseControlledMotionGestureListener)) a1

onMotionGestureEvent_impl :: ReleaseControlledMotionGestureListener -> MotionGestureEvent.MotionGestureEvent -> IO (())
onMotionGestureEvent_impl this ev = do
    javaCatchReturn $ do
        when ((jget (this).isMouseGestureOccurring) == False) $ do
            javaReturn (())
        motionGestureInput <- (MotionGestureEvent.getMotionGesture ev)
        if (motionGestureInput == (jget ((jio (TouchMotionGestureFactory.getInstance))).pRESSED)) then do
            Control.Monad.void (ReleaseControlledMotionGestureListener.onPressedMotionGestureEvent this ev)
        else if (motionGestureInput == (jget ((jio (TouchMotionGestureFactory.getInstance))).rELEASED)) then do
            Control.Monad.void (ReleaseControlledMotionGestureListener.released this ev)
        else do
            when ((jget (this).currentMotionGesture) /= motionGestureInput) $ do
                jset (this).currentMotionGesture (motionGestureInput)
                Control.Monad.void (BasicArrayList.add ((jget (this).motionGestureCollection)) (jio (MotionGestureEvent.getMotionGesture ev)))
    pure ()



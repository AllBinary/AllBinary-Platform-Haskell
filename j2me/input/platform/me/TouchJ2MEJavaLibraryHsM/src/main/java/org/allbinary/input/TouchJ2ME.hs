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
-- package org.allbinary.input
module TouchJ2ME where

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
import qualified MotionGestureRecognizer -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified AllMotionRecognizer -- org.allbinary.input.motion.AllMotionRecognizer
import qualified BasicMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import qualified GameMotionGestureListener -- org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
import qualified MotionGestureReceiveInterfaceFactory -- org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data TouchJ2ME = TouchJ2ME
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , dEVICE_ID :: IORef (Int)
    , motionRecognizer :: IORef (AllMotionRecognizer.AllMotionRecognizer)
    }

instance JavaNull TouchJ2ME where
    javaNull = javaNullRecord "TouchJ2ME"

instance JavaEquals TouchJ2ME where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TouchJ2ME where
    (==) = jrecordEquals

instance JavaObjectClass TouchJ2ME where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.TouchJ2ME"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TouchJ2ME a where
    jfieldOf object = object.logUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dEVICE_ID" TouchJ2ME a where
    jfieldOf object = object.dEVICE_ID

instance (a ~ (AllMotionRecognizer.AllMotionRecognizer)) => JavaFieldOf.JFieldOf "motionRecognizer" TouchJ2ME a where
    jfieldOf object = object.motionRecognizer

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TouchJ2ME
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    dEVICE_ID <- newIORef 0
    motionRecognizer <- newIORef javaNull
    let this = TouchJ2ME header_ logUtil dEVICE_ID motionRecognizer
    jregisterLevel header_ this
    jregisterMethod header_ "pointerDragged" (\() -> pointerDragged_impl this)
    jregisterMethod header_ "pointerPressed" (\() -> pointerPressed_impl this)
    jregisterMethod header_ "pointerReleased" (\() -> pointerReleased_impl this)
    pure this

initFields_ :: TouchJ2ME -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.dEVICE_ID (0)
    jset this.motionRecognizer =<< (AllMotionRecognizer.new_)
    pure ()

new_ :: IO TouchJ2ME
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TouchJ2ME -> IO ()
init_ this = do
        initFields_ this
        motionGesturesHandler <- (MotionGestureRecognizer.getMotionGesturesHandler ((jio (AllMotionRecognizer.getMotionGestureRecognizer ((jget (this).motionRecognizer))))))
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface motionGesturesHandler (javaCast (jio (GameMotionGestureListener.new_1 (jio (MotionGestureReceiveInterfaceFactory.getInstance))))))
        pure ()


pointerDragged :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerDragged object_ a1 a2 = jmethod object_ "pointerDragged" (\() -> (pointerDragged_impl (javaCast object_ :: TouchJ2ME))) () a1 a2

pointerDragged_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerDragged_super object_ a1 a2 = (pointerDragged_impl (javaCast object_ :: TouchJ2ME)) a1 a2

pointerDragged_impl :: TouchJ2ME -> Int -> Int -> IO (())
pointerDragged_impl this x y = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "pointerDragged" e)
            ) $ do
            Control.Monad.void (AllMotionRecognizer.processDraggedMotionEvent ((jget (this).motionRecognizer)) x y (jget this.dEVICE_ID) 0)
        pure ()


pointerPressed :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerPressed object_ a1 a2 = jmethod object_ "pointerPressed" (\() -> (pointerPressed_impl (javaCast object_ :: TouchJ2ME))) () a1 a2

pointerPressed_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerPressed_super object_ a1 a2 = (pointerPressed_impl (javaCast object_ :: TouchJ2ME)) a1 a2

pointerPressed_impl :: TouchJ2ME -> Int -> Int -> IO (())
pointerPressed_impl this x y = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "pointerPressed" e)
            ) $ do
            Control.Monad.void (AllMotionRecognizer.processStartMotionEvent ((jget (this).motionRecognizer)) x y (jget this.dEVICE_ID) 0)
        pure ()


pointerReleased :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerReleased object_ a1 a2 = jmethod object_ "pointerReleased" (\() -> (pointerReleased_impl (javaCast object_ :: TouchJ2ME))) () a1 a2

pointerReleased_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
pointerReleased_super object_ a1 a2 = (pointerReleased_impl (javaCast object_ :: TouchJ2ME)) a1 a2

pointerReleased_impl :: TouchJ2ME -> Int -> Int -> IO (())
pointerReleased_impl this x y = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "pointerReleased" e)
            ) $ do
            Control.Monad.void (AllMotionRecognizer.processEndMotionEvent ((jget (this).motionRecognizer)) x y (jget this.dEVICE_ID) 0)
        pure ()



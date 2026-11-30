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
-- package org.allbinary.animation.image
module ActualRotationAnimation (module ActualRotationAnimation, module RotationAnimation) where

import RotationAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setFrame, setFrame_super, setFrame_impl, getFrame, getFrame_super, getFrame_impl, paintXY, paintXY_super, paintXY_impl, paintThreedXYZ, paintThreedXYZ_super, paintThreedXYZ_impl, jouter, animationBehavior, lazyImageRotationAnimation, index)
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
import qualified LazyImageRotationAnimation -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified ImageCacheBase -- same package or java.lang
import qualified GL -- javax.microedition.khronos.opengles.GL
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified IndexedAnimation -- org.allbinary.animation.IndexedAnimation
import qualified NullRotationAnimationFactory -- org.allbinary.animation.NullRotationAnimationFactory
import qualified RotationAnimation -- org.allbinary.animation.RotationAnimation
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified ImageCache -- org.allbinary.image.ImageCache
import qualified ImageCacheFactory -- org.allbinary.image.ImageCacheFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AngleFactory -- org.allbinary.math.AngleFactory
import qualified AngleInfo -- org.allbinary.math.AngleInfo
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified CircularIndexUtil -- org.allbinary.util.CircularIndexUtil

default (Int, Int64, Double)

data ActualRotationAnimation = ActualRotationAnimation
    { header_ :: JavaHeader
    , base :: RotationAnimation.RotationAnimation
    , jouter :: IORef (LazyImageRotationAnimation.LazyImageRotationAnimation)
    , animationBehavior :: IORef (AnimationBehavior.AnimationBehavior)
    , lazyImageRotationAnimation :: IORef (LazyImageRotationAnimation.LazyImageRotationAnimation)
    , index :: IORef (Int)
    }

instance JavaNull ActualRotationAnimation where
    javaNull = javaNullRecord "ActualRotationAnimation"

instance JavaEquals ActualRotationAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ActualRotationAnimation where
    (==) = jrecordEquals

instance JavaObjectClass ActualRotationAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.ActualRotationAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (RotationAnimation.RotationAnimation) a => JavaFieldOf.JFieldOf n ActualRotationAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LazyImageRotationAnimation.LazyImageRotationAnimation)) => JavaFieldOf.JFieldOf "jouter" ActualRotationAnimation a where
    jfieldOf object = object.jouter

instance (a ~ (AnimationBehavior.AnimationBehavior)) => JavaFieldOf.JFieldOf "animationBehavior" ActualRotationAnimation a where
    jfieldOf object = object.animationBehavior

instance (a ~ (LazyImageRotationAnimation.LazyImageRotationAnimation)) => JavaFieldOf.JFieldOf "lazyImageRotationAnimation" ActualRotationAnimation a where
    jfieldOf object = object.lazyImageRotationAnimation

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" ActualRotationAnimation a where
    jfieldOf object = object.index

newRecord_ :: IO ActualRotationAnimation
newRecord_ = do
    base <- RotationAnimation.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    animationBehavior <- newIORef javaNull
    lazyImageRotationAnimation <- newIORef javaNull
    index <- newIORef 0
    let this = ActualRotationAnimation header_ base jouter animationBehavior lazyImageRotationAnimation index
    jregisterLevel header_ this
    jregisterMethod header_ "setFrame" (\() -> setFrame_impl this)
    jregisterMethod header_ "getFrame" (\() -> getFrame_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "paintThreedXYZ" (\() -> paintThreedXYZ_impl this)
    pure this

initFields_ :: ActualRotationAnimation -> IO ()
initFields_ this = do
    pure ()

new_3 :: LazyImageRotationAnimation.LazyImageRotationAnimation -> LazyImageRotationAnimation.LazyImageRotationAnimation -> AnimationBehavior.AnimationBehavior -> IO ActualRotationAnimation
new_3 jouter lazyImageRotationAnimation animationBehavior = do
    this <- newRecord_
    init_3 this jouter lazyImageRotationAnimation animationBehavior
    pure this

init_3 :: ActualRotationAnimation -> LazyImageRotationAnimation.LazyImageRotationAnimation -> LazyImageRotationAnimation.LazyImageRotationAnimation -> AnimationBehavior.AnimationBehavior -> IO ()
init_3 this jouter lazyImageRotationAnimation animationBehavior = do
        RotationAnimation.init_3 this.base (jio (AngleInfo.getInstance (jget ((jio (AngleFactory.getInstance))).qUARTER_TOTAL_ANGLE))) (jio (CircularIndexUtil.createInstance 4)) (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).jouter (jouter)
        jset (this).animationBehavior (animationBehavior)
        jset (this).lazyImageRotationAnimation (lazyImageRotationAnimation)
        pure ()


setFrame :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame object_ a1 = jmethod object_ "setFrame" (\() -> (setFrame_impl (javaCast object_ :: ActualRotationAnimation))) () a1

setFrame_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame_super object_ a1 = (setFrame_impl (javaCast object_ :: ActualRotationAnimation)) a1

setFrame_impl :: ActualRotationAnimation -> Int -> IO (())
setFrame_impl this index = do
        jset (this).index (index)
        pure ()


getFrame :: (JavaObjectClass this_) => this_ -> IO (Int)
getFrame object_ = jmethod object_ "getFrame" (\() -> (getFrame_impl (javaCast object_ :: ActualRotationAnimation))) ()

getFrame_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getFrame_super object_ = (getFrame_impl (javaCast object_ :: ActualRotationAnimation))

getFrame_impl :: ActualRotationAnimation -> IO (Int)
getFrame_impl this = do
        jpure ((jget (this).index))


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: ActualRotationAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: ActualRotationAnimation)) a1 a2 a3

paintXY_impl :: ActualRotationAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Exception.handle (\(e :: JavaException) -> do
            logUtil <- (LogUtil.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (ImageCache.insertFirst ((jio (ImageCacheFactory.getInstance))) (jget (this).jouter))
            jset ((jget (this).lazyImageRotationAnimation)).animation ((jget ((jget (this).lazyImageRotationAnimation)).nULL_INDEX_ANIMATION))
        pure ()


paintThreedXYZ :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ object_ a1 a2 a3 a4 = jmethod object_ "paintThreedXYZ" (\() -> (paintThreedXYZ_impl (javaCast object_ :: ActualRotationAnimation))) () a1 a2 a3 a4

paintThreedXYZ_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_super object_ a1 a2 a3 a4 = (paintThreedXYZ_impl (javaCast object_ :: ActualRotationAnimation)) a1 a2 a3 a4

paintThreedXYZ_impl :: ActualRotationAnimation -> Graphics.Graphics -> Int -> Int -> Int -> IO (())
paintThreedXYZ_impl this graphics x y z = do
        Control.Exception.handle (\(e :: JavaException) -> do
            logUtil <- (LogUtil.getInstance)
            Control.Monad.void (LogUtil.put logUtil (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).pROCESS) e)
            ) $ do
            Control.Monad.void (ImageCache.insertFirst ((jio (ImageCacheFactory.getInstance))) (jget (this).jouter))
            jset ((jget (this).lazyImageRotationAnimation)).animation ((jget ((jget (this).lazyImageRotationAnimation)).nULL_INDEX_ANIMATION))
        pure ()



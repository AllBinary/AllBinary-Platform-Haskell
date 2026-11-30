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
-- package org.allbinary.animation.vector
module RectangleFilledAnimation (module RectangleFilledAnimation, module Animation) where

import Animation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, nextFrame, nextFrame_super, nextFrame_impl, paintXY, paintXY_super, paintXY_impl, setWidth, setWidth_super, setWidth_impl, setHeight, setHeight_super, setHeight_impl, getBasicColorP, getBasicColorP_super, getBasicColorP_impl, setBasicColorP, setBasicColorP_super, setBasicColorP_impl, widthP, heightP)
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
import qualified BasicColorSetUtil -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Animation -- org.allbinary.animation.Animation
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified ColorCompositeInterface -- org.allbinary.graphics.color.ColorCompositeInterface

default (Int, Int64, Double)

-- implements ColorCompositeInterface
data RectangleFilledAnimation = RectangleFilledAnimation
    { header_ :: JavaHeader
    , base :: Animation.Animation
    , widthP :: IORef (Int)
    , heightP :: IORef (Int)
    }

instance JavaNull RectangleFilledAnimation where
    javaNull = javaNullRecord "RectangleFilledAnimation"

instance JavaEquals RectangleFilledAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RectangleFilledAnimation where
    (==) = jrecordEquals

instance JavaObjectClass RectangleFilledAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.vector.RectangleFilledAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Animation.Animation) a => JavaFieldOf.JFieldOf n RectangleFilledAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "widthP" RectangleFilledAnimation a where
    jfieldOf object = object.widthP

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "heightP" RectangleFilledAnimation a where
    jfieldOf object = object.heightP

newRecord_ :: IO RectangleFilledAnimation
newRecord_ = do
    base <- Animation.newRecord_
    let header_ = base.header_
    widthP <- newIORef 0
    heightP <- newIORef 0
    let this = RectangleFilledAnimation header_ base widthP heightP
    jregisterLevel header_ this
    ColorCompositeInterface.registerInterface_ header_
    jregisterMethod header_ "nextFrame" (\() -> nextFrame_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "setWidth" (\() -> setWidth_impl this)
    jregisterMethod header_ "setHeight" (\() -> setHeight_impl this)
    jregisterMethod header_ "getBasicColorP" (\() -> getBasicColorP_impl this)
    jregisterMethod header_ "setBasicColorP" (\() -> setBasicColorP_impl this)
    pure this

initFields_ :: RectangleFilledAnimation -> IO ()
initFields_ this = do
    pure ()

new_3 :: Int -> Int -> BasicColor.BasicColor -> IO RectangleFilledAnimation
new_3 width height basicColor = do
    this <- newRecord_
    init_3 this width height basicColor
    pure this

init_3 :: RectangleFilledAnimation -> Int -> Int -> BasicColor.BasicColor -> IO ()
init_3 this width height basicColor = do
        Animation.init_ this.base
        initFields_ this
        jset (this).widthP (width)
        jset (this).heightP (height)
        Control.Monad.void (RectangleFilledAnimation.setBasicColorP this basicColor)
        pure ()


nextFrame :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame object_ = jmethod object_ "nextFrame" (\() -> (nextFrame_impl (javaCast object_ :: RectangleFilledAnimation))) ()

nextFrame_super :: (JavaObjectClass this_) => this_ -> IO (())
nextFrame_super object_ = (nextFrame_impl (javaCast object_ :: RectangleFilledAnimation))

nextFrame_impl :: RectangleFilledAnimation -> IO (())
nextFrame_impl this = do
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: RectangleFilledAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: RectangleFilledAnimation)) a1 a2 a3

paintXY_impl :: RectangleFilledAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (BasicColorSetUtil.setBasicColorP3 ((jget (this).base.basicSetColorUtil)) graphics (jio (RectangleFilledAnimation.getBasicColorP this)) (jio (Animation.getColor this)))
        Control.Monad.void (Graphics.fillRect graphics x y (jget (this).widthP) (jget (this).heightP))
        pure ()


setWidth :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setWidth object_ a1 = jmethod object_ "setWidth" (\() -> (setWidth_impl (javaCast object_ :: RectangleFilledAnimation))) () a1

setWidth_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setWidth_super object_ a1 = (setWidth_impl (javaCast object_ :: RectangleFilledAnimation)) a1

setWidth_impl :: RectangleFilledAnimation -> Int -> IO (())
setWidth_impl this width = do
        jset (this).widthP (width)
        pure ()


setHeight :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setHeight object_ a1 = jmethod object_ "setHeight" (\() -> (setHeight_impl (javaCast object_ :: RectangleFilledAnimation))) () a1

setHeight_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setHeight_super object_ a1 = (setHeight_impl (javaCast object_ :: RectangleFilledAnimation)) a1

setHeight_impl :: RectangleFilledAnimation -> Int -> IO (())
setHeight_impl this height = do
        jset (this).heightP (height)
        pure ()


getBasicColorP :: (JavaObjectClass this_) => this_ -> IO (BasicColor.BasicColor)
getBasicColorP object_ = jmethod object_ "getBasicColorP" (\() -> (getBasicColorP_impl (javaCast object_ :: RectangleFilledAnimation))) ()

getBasicColorP_super :: (JavaObjectClass this_) => this_ -> IO (BasicColor.BasicColor)
getBasicColorP_super object_ = (getBasicColorP_impl (javaCast object_ :: RectangleFilledAnimation))

getBasicColorP_impl :: RectangleFilledAnimation -> IO (BasicColor.BasicColor)
getBasicColorP_impl this = do
        (Animation.getBasicColorP_super this.base)


setBasicColorP :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP object_ a1 = jmethod object_ "setBasicColorP" (\() -> (setBasicColorP_impl (javaCast object_ :: RectangleFilledAnimation))) () a1

setBasicColorP_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP_super object_ a1 = (setBasicColorP_impl (javaCast object_ :: RectangleFilledAnimation)) a1

setBasicColorP_impl :: RectangleFilledAnimation -> BasicColor.BasicColor -> IO (())
setBasicColorP_impl this basicColor = do
        Control.Monad.void (Animation.setBasicColorP_super this.base basicColor)
        pure ()



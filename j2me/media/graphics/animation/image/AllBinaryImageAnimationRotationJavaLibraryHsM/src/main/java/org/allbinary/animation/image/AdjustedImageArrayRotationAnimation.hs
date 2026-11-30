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
-- package org.allbinary.animation.image
module AdjustedImageArrayRotationAnimation (module AdjustedImageArrayRotationAnimation, module ImageArrayRotationAnimation) where

import ImageArrayRotationAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, createAdjustedImageArrayRotationAnimationInfo, createAdjustedImageArrayRotationAnimationInfo_super, createAdjustedImageArrayRotationAnimationInfo_impl, createAnimation, createAnimation_super, createAnimation_impl, init, init_super, init_impl, paintXY, paintXY_super, paintXY_impl, setDx, setDx_super, setDx_impl, getDx, getDx_super, getDx_impl, setDy, setDy_super, setDy_impl, getDy, getDy_super, getDy_impl, dx, dy)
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
import qualified ImageArrayRotationAnimationInfo -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified ImageArrayBaseRotationAnimation -- same package or java.lang
import qualified RotationAnimation -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified AngleInfo -- org.allbinary.math.AngleInfo
import qualified ImageArrayRotationAnimation

default (Int, Int64, Double)

data AdjustedImageArrayRotationAnimation = AdjustedImageArrayRotationAnimation
    { header_ :: JavaHeader
    , base :: ImageArrayRotationAnimation.ImageArrayRotationAnimation
    , dx :: IORef (Int)
    , dy :: IORef (Int)
    }

instance JavaNull AdjustedImageArrayRotationAnimation where
    javaNull = javaNullRecord "AdjustedImageArrayRotationAnimation"

instance JavaEquals AdjustedImageArrayRotationAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdjustedImageArrayRotationAnimation where
    (==) = jrecordEquals

instance JavaObjectClass AdjustedImageArrayRotationAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.AdjustedImageArrayRotationAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ImageArrayRotationAnimation.ImageArrayRotationAnimation) a => JavaFieldOf.JFieldOf n AdjustedImageArrayRotationAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dx" AdjustedImageArrayRotationAnimation a where
    jfieldOf object = object.dx

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dy" AdjustedImageArrayRotationAnimation a where
    jfieldOf object = object.dy

newRecord_ :: IO AdjustedImageArrayRotationAnimation
newRecord_ = do
    base <- ImageArrayRotationAnimation.newRecord_
    let header_ = base.header_
    dx <- newIORef 0
    dy <- newIORef 0
    let this = AdjustedImageArrayRotationAnimation header_ base dx dy
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    jregisterMethod header_ "setDx" (\() -> setDx_impl this)
    jregisterMethod header_ "getDx" (\() -> getDx_impl this)
    jregisterMethod header_ "setDy" (\() -> setDy_impl this)
    jregisterMethod header_ "getDy" (\() -> getDy_impl this)
    pure this

initFields_ :: AdjustedImageArrayRotationAnimation -> IO ()
initFields_ this = do
    pure ()


-- throws Exception
createAdjustedImageArrayRotationAnimationInfo :: (JavaObjectClass o1) => o1 -> AnimationBehavior.AnimationBehavior -> IO (AdjustedImageArrayRotationAnimation)
createAdjustedImageArrayRotationAnimationInfo anyTypeObject_ animationBehavior = do
        let anyType = jtoObject anyTypeObject_
        imageRotationAnimationInfo <- jpure ((javaCast anyType :: ImageArrayRotationAnimationInfo.ImageArrayRotationAnimationInfo))
        (new_6 (jio (ImageArrayRotationAnimationInfo.getImageArray imageRotationAnimationInfo)) (jio (ImageArrayRotationAnimationInfo.getAngleInfoP imageRotationAnimationInfo)) (jio (ImageArrayRotationAnimationInfo.getTotalAngle imageRotationAnimationInfo)) (jio (ImageArrayRotationAnimationInfo.getDx imageRotationAnimationInfo)) (jio (ImageArrayRotationAnimationInfo.getDy imageRotationAnimationInfo)) animationBehavior)


-- throws Exception
createAnimation :: JavaArray (Image.Image) -> AngleInfo.AngleInfo -> Int -> AnimationBehavior.AnimationBehavior -> IO (AdjustedImageArrayRotationAnimation)
createAnimation imageArray angleInfo totalAngle animationBehavior = do
        (new_6 imageArray angleInfo totalAngle (Prelude.negate (((jio (Image.getWidth ((jindex imageArray (0))))) `Data.Bits.shiftR` 2))) (Prelude.negate (((jio (Image.getHeight ((jindex imageArray (0))))) `Data.Bits.shiftR` 2))) animationBehavior)

new_6 :: JavaArray (Image.Image) -> AngleInfo.AngleInfo -> Int -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO AdjustedImageArrayRotationAnimation
new_6 imageArray angleInfo totalAngle dx dy animationBehavior = do
    this <- newRecord_
    init_6 this imageArray angleInfo totalAngle dx dy animationBehavior
    pure this

init_6 :: AdjustedImageArrayRotationAnimation -> JavaArray (Image.Image) -> AngleInfo.AngleInfo -> Int -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO ()
init_6 this imageArray angleInfo totalAngle dx dy animationBehavior = do
        ImageArrayRotationAnimation.init_4 this.base (imageArray) (angleInfo) (totalAngle) (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (AdjustedImageArrayRotationAnimation.init this dx dy)
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation)) a1 a2

init_impl :: AdjustedImageArrayRotationAnimation -> Int -> Int -> IO (())
init_impl this dx dy = do
        Control.Monad.void (AdjustedImageArrayRotationAnimation.setDx this dx)
        Control.Monad.void (AdjustedImageArrayRotationAnimation.setDy this dy)
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation)) a1 a2 a3

paintXY_impl :: AdjustedImageArrayRotationAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (ImageArrayRotationAnimation.paintXY_super this.base graphics (x + (jget (this).dx)) (y + (jget (this).dy)))
        pure ()


setDx :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setDx object_ a1 = jmethod object_ "setDx" (\() -> (setDx_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) () a1

setDx_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setDx_super object_ a1 = (setDx_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation)) a1

setDx_impl :: AdjustedImageArrayRotationAnimation -> Int -> IO (())
setDx_impl this dx = do
        jset (this).dx (dx)
        pure ()


getDx :: (JavaObjectClass this_) => this_ -> IO (Int)
getDx object_ = jmethod object_ "getDx" (\() -> (getDx_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) ()

getDx_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getDx_super object_ = (getDx_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))

getDx_impl :: AdjustedImageArrayRotationAnimation -> IO (Int)
getDx_impl this = do
        jpure ((jget (this).dx))


setDy :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setDy object_ a1 = jmethod object_ "setDy" (\() -> (setDy_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) () a1

setDy_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setDy_super object_ a1 = (setDy_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation)) a1

setDy_impl :: AdjustedImageArrayRotationAnimation -> Int -> IO (())
setDy_impl this dy = do
        jset (this).dy (dy)
        pure ()


getDy :: (JavaObjectClass this_) => this_ -> IO (Int)
getDy object_ = jmethod object_ "getDy" (\() -> (getDy_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))) ()

getDy_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getDy_super object_ = (getDy_impl (javaCast object_ :: AdjustedImageArrayRotationAnimation))

getDy_impl :: AdjustedImageArrayRotationAnimation -> IO (Int)
getDy_impl this = do
        jpure ((jget (this).dy))



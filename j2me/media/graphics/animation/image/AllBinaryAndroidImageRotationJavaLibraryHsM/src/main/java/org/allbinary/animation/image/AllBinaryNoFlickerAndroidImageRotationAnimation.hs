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
module AllBinaryNoFlickerAndroidImageRotationAnimation (module AllBinaryNoFlickerAndroidImageRotationAnimation, module ImageBaseRotationAnimation) where

import ImageBaseRotationAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setBasicColorP, setBasicColorP_super, setBasicColorP_impl, changeBasicColor, changeBasicColor_super, changeBasicColor_impl, setAlpha, setAlpha_super, setAlpha_impl, nextRotation, nextRotation_super, nextRotation_impl, previousRotation, previousRotation_super, previousRotation_impl, updateImage, updateImage_super, updateImage_impl, setFrame, setFrame_super, setFrame_impl, swap, swap_super, swap_impl, paintXY, paintXY_super, paintXY_impl, imageModifierUtil, androidImageUtil, matrix, halfWidth, halfHeight, increment, originalImage, twoImages, imageToShow, bufferedImageIndex)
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
import qualified CircularIndexUtil -- same package or java.lang
import qualified AngleIncrementInfo -- same package or java.lang
import qualified RotationAnimation -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified Matrix -- android.graphics.Matrix
import qualified Image -- javax.microedition.lcdui.Image
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified AngleInfo -- org.allbinary.math.AngleInfo
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified AndroidImageUtil -- org.allbinary.media.image.AndroidImageUtil
import qualified ImageCopyUtil -- org.allbinary.media.image.ImageCopyUtil
import qualified ImageModifierUtil -- org.allbinary.media.image.ImageModifierUtil
import qualified ImageBaseRotationAnimation

default (Int, Int64, Double)

data AllBinaryNoFlickerAndroidImageRotationAnimation = AllBinaryNoFlickerAndroidImageRotationAnimation
    { header_ :: JavaHeader
    , base :: ImageBaseRotationAnimation.ImageBaseRotationAnimation
    , imageModifierUtil :: IORef (ImageModifierUtil.ImageModifierUtil)
    , androidImageUtil :: IORef (AndroidImageUtil.AndroidImageUtil)
    , matrix :: IORef (Matrix.Matrix)
    , halfWidth :: IORef (Int)
    , halfHeight :: IORef (Int)
    , increment :: IORef (Int16)
    , originalImage :: IORef (Image.Image)
    , twoImages :: IORef (JavaArray (Image.Image))
    , imageToShow :: IORef (Image.Image)
    , bufferedImageIndex :: IORef (Int)
    }

instance JavaNull AllBinaryNoFlickerAndroidImageRotationAnimation where
    javaNull = javaNullRecord "AllBinaryNoFlickerAndroidImageRotationAnimation"

instance JavaEquals AllBinaryNoFlickerAndroidImageRotationAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AllBinaryNoFlickerAndroidImageRotationAnimation where
    (==) = jrecordEquals

instance JavaObjectClass AllBinaryNoFlickerAndroidImageRotationAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ImageBaseRotationAnimation.ImageBaseRotationAnimation) a => JavaFieldOf.JFieldOf n AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ImageModifierUtil.ImageModifierUtil)) => JavaFieldOf.JFieldOf "imageModifierUtil" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.imageModifierUtil

instance (a ~ (AndroidImageUtil.AndroidImageUtil)) => JavaFieldOf.JFieldOf "androidImageUtil" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.androidImageUtil

instance (a ~ (Matrix.Matrix)) => JavaFieldOf.JFieldOf "matrix" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.matrix

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "halfWidth" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.halfWidth

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "halfHeight" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.halfHeight

instance (a ~ (Int16)) => JavaFieldOf.JFieldOf "increment" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.increment

instance (a ~ (Image.Image)) => JavaFieldOf.JFieldOf "originalImage" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.originalImage

instance (a ~ (JavaArray (Image.Image))) => JavaFieldOf.JFieldOf "twoImages" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.twoImages

instance (a ~ (Image.Image)) => JavaFieldOf.JFieldOf "imageToShow" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.imageToShow

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "bufferedImageIndex" AllBinaryNoFlickerAndroidImageRotationAnimation a where
    jfieldOf object = object.bufferedImageIndex

newRecord_ :: IO AllBinaryNoFlickerAndroidImageRotationAnimation
newRecord_ = do
    base <- ImageBaseRotationAnimation.newRecord_
    let header_ = base.header_
    imageModifierUtil <- newIORef javaNull
    androidImageUtil <- newIORef javaNull
    matrix <- newIORef javaNull
    halfWidth <- newIORef 0
    halfHeight <- newIORef 0
    increment <- newIORef 0
    originalImage <- newIORef javaNull
    twoImages <- newIORef javaNull
    imageToShow <- newIORef javaNull
    bufferedImageIndex <- newIORef 0
    let this = AllBinaryNoFlickerAndroidImageRotationAnimation header_ base imageModifierUtil androidImageUtil matrix halfWidth halfHeight increment originalImage twoImages imageToShow bufferedImageIndex
    jregisterLevel header_ this
    jregisterMethod header_ "setBasicColorP" (\() -> setBasicColorP_impl this)
    jregisterMethod header_ "changeBasicColor" (\() -> changeBasicColor_impl this)
    jregisterMethod header_ "setAlpha" (\() -> setAlpha_impl this)
    jregisterMethod header_ "nextRotation" (\() -> nextRotation_impl this)
    jregisterMethod header_ "previousRotation" (\() -> previousRotation_impl this)
    jregisterMethod header_ "updateImage" (\() -> updateImage_impl this)
    jregisterMethod header_ "setFrame" (\() -> setFrame_impl this)
    jregisterMethod header_ "swap" (\() -> swap_impl this)
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    pure this

initFields_ :: AllBinaryNoFlickerAndroidImageRotationAnimation -> IO ()
initFields_ this = do
    jset this.imageModifierUtil =<< (ImageModifierUtil.getInstanceOrCreate)
    jset this.androidImageUtil =<< (AndroidImageUtil.getInstance)
    jset this.matrix =<< (Matrix.new_)
    jset this.twoImages ((jnewArray (2) javaNull))
    pure ()

new_5 :: Image.Image -> Image.Image -> AngleInfo.AngleInfo -> Int16 -> AnimationBehavior.AnimationBehavior -> IO AllBinaryNoFlickerAndroidImageRotationAnimation
new_5 originalImage image angleInfo totalAngle animationBehavior = do
    this <- newRecord_
    init_5 this originalImage image angleInfo totalAngle animationBehavior
    pure this

init_5 :: AllBinaryNoFlickerAndroidImageRotationAnimation -> Image.Image -> Image.Image -> AngleInfo.AngleInfo -> Int16 -> AnimationBehavior.AnimationBehavior -> IO ()
init_5 this originalImage image angleInfo totalAngle animationBehavior = do
        ImageBaseRotationAnimation.init_4 this.base (image) (angleInfo) (totalAngle) (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).originalImage (originalImage)
        jset (this).halfWidth ((((jio (Image.getWidth image)) `Data.Bits.shiftR` 1)))
        jset (this).halfHeight ((((jio (Image.getHeight image)) `Data.Bits.shiftR` 1)))
        jset (this).increment (((jio (AngleIncrementInfo.getAngleIncrement ((jio (AngleInfo.getAngleIncrementInfo ((jget (JavaFieldOf.jfieldOf @"angleInfo" (this)))))))))))
        jset (this).imageToShow (image)
        jsetIndex ((jget (this).twoImages)) (0) (image)
        assignedValue <- (ImageCopyUtil.createImage ((jio (ImageCopyUtil.getInstance))) image)
        jsetIndex ((jget (this).twoImages)) (1) (assignedValue)
        pure ()


setBasicColorP :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP object_ a1 = jmethod object_ "setBasicColorP" (\() -> (setBasicColorP_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) () a1

setBasicColorP_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP_super object_ a1 = (setBasicColorP_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation)) a1

setBasicColorP_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> BasicColor.BasicColor -> IO (())
setBasicColorP_impl this basicColor = do
        changed <- newIORef =<< jpure (False :: Bool)
        when (((jio (ImageBaseRotationAnimation.getBasicColorP this)) == javaNull) || ((jio (BasicColor.intValue ((jio (ImageBaseRotationAnimation.getBasicColorP this))))) /= (jio (BasicColor.intValue basicColor)))) $ do
            Control.Monad.void (ImageModifierUtil.setColor ((jget (this).imageModifierUtil)) (jget (this).originalImage) (jget (this).imageToShow) 0 basicColor)
            jset changed (True)
        Control.Monad.void (ImageBaseRotationAnimation.setBasicColorP_super this.base basicColor)
        when (jget changed) $ do
            Control.Monad.void (Matrix.setRotate ((jget (this).matrix)) (0.0) (Prelude.fromIntegral (jget (this).halfWidth)) (Prelude.fromIntegral (jget (this).halfHeight)))
            Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.updateImage this)
        pure ()


changeBasicColor :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
changeBasicColor object_ a1 = jmethod object_ "changeBasicColor" (\() -> (changeBasicColor_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) () a1

changeBasicColor_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
changeBasicColor_super object_ a1 = (changeBasicColor_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation)) a1

changeBasicColor_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> BasicColor.BasicColor -> IO (())
changeBasicColor_impl this basicColor = do
        Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.setBasicColorP this basicColor)
        pure ()


setAlpha :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setAlpha object_ a1 = jmethod object_ "setAlpha" (\() -> (setAlpha_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) () a1

setAlpha_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setAlpha_super object_ a1 = (setAlpha_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation)) a1

setAlpha_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> Int -> IO (())
setAlpha_impl this alpha = do
        changed <- newIORef =<< jpure (False :: Bool)
        when ((jget (JavaFieldOf.jfieldOf @"alphaP" (this))) /= alpha) $ do
            jset changed (True)
        Control.Monad.void (ImageBaseRotationAnimation.setAlpha_super this.base alpha)
        Control.Monad.void (ImageModifierUtil.setAlpha ((jget (this).imageModifierUtil)) (jget (this).originalImage) (jget (this).imageToShow) 0 (jget (JavaFieldOf.jfieldOf @"alphaP" (this))))
        when (jget changed) $ do
            Control.Monad.void (Matrix.setRotate ((jget (this).matrix)) (0.0) (Prelude.fromIntegral (jget (this).halfWidth)) (Prelude.fromIntegral (jget (this).halfHeight)))
            Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.updateImage this)
        pure ()


nextRotation :: (JavaObjectClass this_) => this_ -> IO (())
nextRotation object_ = jmethod object_ "nextRotation" (\() -> (nextRotation_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) ()

nextRotation_super :: (JavaObjectClass this_) => this_ -> IO (())
nextRotation_super object_ = (nextRotation_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))

nextRotation_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> IO (())
nextRotation_impl this = do
        Control.Monad.void (ImageBaseRotationAnimation.nextRotation_super this.base)
        Control.Monad.void (Matrix.setRotate ((jget (this).matrix)) (Prelude.fromIntegral (jget (this).increment)) (Prelude.fromIntegral (jget (this).halfWidth)) (Prelude.fromIntegral (jget (this).halfHeight)))
        Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.updateImage this)
        pure ()


previousRotation :: (JavaObjectClass this_) => this_ -> IO (())
previousRotation object_ = jmethod object_ "previousRotation" (\() -> (previousRotation_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) ()

previousRotation_super :: (JavaObjectClass this_) => this_ -> IO (())
previousRotation_super object_ = (previousRotation_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))

previousRotation_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> IO (())
previousRotation_impl this = do
        Control.Monad.void (ImageBaseRotationAnimation.previousRotation_super this.base)
        Control.Monad.void (Matrix.setRotate ((jget (this).matrix)) (Prelude.fromIntegral (Prelude.negate (jget (this).increment))) (Prelude.fromIntegral (jget (this).halfWidth)) (Prelude.fromIntegral (jget (this).halfHeight)))
        Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.updateImage this)
        pure ()


updateImage :: (JavaObjectClass this_) => this_ -> IO (())
updateImage object_ = jmethod object_ "updateImage" (\() -> (updateImage_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) ()

updateImage_super :: (JavaObjectClass this_) => this_ -> IO (())
updateImage_super object_ = (updateImage_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))

updateImage_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> IO (())
updateImage_impl this = do
        Control.Monad.void (AndroidImageUtil.rotate ((jget (this).androidImageUtil)) (jindex ((jget (this).twoImages)) ((jget (this).bufferedImageIndex))) (jget this.originalImage) (jget this.matrix) (jget ((jget this.imageModifierUtil)).paint))
        Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.swap this)
        pure ()


setFrame :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame object_ a1 = jmethod object_ "setFrame" (\() -> (setFrame_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) () a1

setFrame_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
setFrame_super object_ a1 = (setFrame_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation)) a1

setFrame_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> Int -> IO (())
setFrame_impl this index = do
        currentFrame <- (CircularIndexUtil.getIndex ((jget (JavaFieldOf.jfieldOf @"circularIndexUtil" (this)))))
        Control.Monad.void (CircularIndexUtil.setIndex ((jget (JavaFieldOf.jfieldOf @"circularIndexUtil" (this)))) index)
        newFrame <- (CircularIndexUtil.getIndex ((jget (JavaFieldOf.jfieldOf @"circularIndexUtil" (this)))))
        Control.Monad.void (AngleInfo.adjustAngle ((jget (JavaFieldOf.jfieldOf @"angleInfo" (this)))) newFrame)
        Control.Monad.void (Matrix.setRotate ((jget (this).matrix)) ((Prelude.fromIntegral ((newFrame - currentFrame))) * (Prelude.fromIntegral (jget (this).increment))) (Prelude.fromIntegral (jget (this).halfWidth)) (Prelude.fromIntegral (jget (this).halfHeight)))
        Control.Monad.void (AllBinaryNoFlickerAndroidImageRotationAnimation.updateImage this)
        pure ()


swap :: (JavaObjectClass this_) => this_ -> IO (())
swap object_ = jmethod object_ "swap" (\() -> (swap_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) ()

swap_super :: (JavaObjectClass this_) => this_ -> IO (())
swap_super object_ = (swap_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))

swap_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> IO (())
swap_impl this = do
        jset (this).imageToShow ((jindex ((jget (this).twoImages)) ((jget (this).bufferedImageIndex))))
        if ((jget (this).bufferedImageIndex) == 0) then do
            jset (this).bufferedImageIndex (1)
        else do
            jset (this).bufferedImageIndex (0)
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: AllBinaryNoFlickerAndroidImageRotationAnimation)) a1 a2 a3

paintXY_impl :: AllBinaryNoFlickerAndroidImageRotationAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (Graphics.drawImage graphics (jget (this).imageToShow) x y (jget (JavaFieldOf.jfieldOf @"anchor" (this))))
        pure ()



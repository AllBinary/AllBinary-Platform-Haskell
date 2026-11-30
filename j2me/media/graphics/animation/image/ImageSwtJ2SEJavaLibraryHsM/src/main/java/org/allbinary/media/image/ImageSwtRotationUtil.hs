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
-- package org.allbinary.media.image
module ImageSwtRotationUtil where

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
import qualified ImageUtil -- same package or java.lang
import qualified EclipseRectangle -- same package or java.lang
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified SWT -- org.eclipse.swt.SWT
import qualified GC -- org.eclipse.swt.graphics.GC
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified EclipseImage -- org.eclipse.swt.graphics.EclipseImage

default (Int, Int64, Double)

data ImageSwtRotationUtil = ImageSwtRotationUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , imageUtil :: IORef (ImageUtil.ImageUtil)
    , gameFeatureFactory :: IORef (GameFeatureFactory.GameFeatureFactory)
    , features :: IORef (Features.Features)
    , nO_COPY :: IORef (String)
    }

instance JavaNull ImageSwtRotationUtil where
    javaNull = javaNullRecord "ImageSwtRotationUtil"

instance JavaEquals ImageSwtRotationUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageSwtRotationUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageSwtRotationUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageSwtRotationUtil"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageSwtRotationUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageSwtRotationUtil a where
    jfieldOf object = object.commonStrings

instance (a ~ (ImageUtil.ImageUtil)) => JavaFieldOf.JFieldOf "imageUtil" ImageSwtRotationUtil a where
    jfieldOf object = object.imageUtil

instance (a ~ (GameFeatureFactory.GameFeatureFactory)) => JavaFieldOf.JFieldOf "gameFeatureFactory" ImageSwtRotationUtil a where
    jfieldOf object = object.gameFeatureFactory

instance (a ~ (Features.Features)) => JavaFieldOf.JFieldOf "features" ImageSwtRotationUtil a where
    jfieldOf object = object.features

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nO_COPY" ImageSwtRotationUtil a where
    jfieldOf object = object.nO_COPY

instance_ :: ImageSwtRotationUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageSwtRotationUtil
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    imageUtil <- newIORef javaNull
    gameFeatureFactory <- newIORef javaNull
    features <- newIORef javaNull
    nO_COPY <- newIORef ""
    let this = ImageSwtRotationUtil header_ logUtil commonStrings imageUtil gameFeatureFactory features nO_COPY
    jregisterLevel header_ this
    jregisterMethod header_ "getRotatedImage" (\() -> getRotatedImage_impl this)
    jregisterMethod header_ "getRotatedImage2" (\() -> getRotatedImage2_impl this)
    jregisterMethod header_ "rotateImage" (\() -> rotateImage_impl this)
    jregisterMethod header_ "getRotatedImageSWT" (\() -> getRotatedImageSWT_impl this)
    jregisterMethod header_ "getRotatedImages" (\() -> getRotatedImages_impl this)
    jregisterMethod header_ "createSpriteImage" (\() -> createSpriteImage_impl this)
    pure this

initFields_ :: ImageSwtRotationUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.imageUtil =<< (ImageUtil.getInstance)
    jset this.gameFeatureFactory =<< (GameFeatureFactory.getInstance)
    jset this.features =<< (Features.getInstance)
    jset this.nO_COPY ("SWT should not copy images after initial loading as the alpha is not honored")
    pure ()


getInstance :: IO (ImageSwtRotationUtil)
getInstance = do
        jpure (ImageSwtRotationUtil.instance_)

new_ :: IO ImageSwtRotationUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageSwtRotationUtil -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getRotatedImage :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImage object_ a1 a2 = jmethod object_ "getRotatedImage" (\() -> (getRotatedImage_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1 a2

getRotatedImage_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImage_super object_ a1 a2 = (getRotatedImage_impl (javaCast object_ :: ImageSwtRotationUtil)) a1 a2

getRotatedImage_impl :: ImageSwtRotationUtil -> EclipseImage.EclipseImage -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImage_impl this bufferedImage totalAngle = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (bufferedImage)
        jpure (bufferedImage)


getRotatedImage2 :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Float -> IO (EclipseImage.EclipseImage)
getRotatedImage2 object_ a1 a2 a3 a4 = jmethod object_ "getRotatedImage2" (\() -> (getRotatedImage2_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1 a2 a3 a4

getRotatedImage2_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Float -> IO (EclipseImage.EclipseImage)
getRotatedImage2_super object_ a1 a2 a3 a4 = (getRotatedImage2_impl (javaCast object_ :: ImageSwtRotationUtil)) a1 a2 a3 a4

getRotatedImage2_impl :: ImageSwtRotationUtil -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Float -> IO (EclipseImage.EclipseImage)
getRotatedImage2_impl this bufferedImage newBufferedImage gc angle = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (bufferedImage)
        jpure (bufferedImage)


rotateImage :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
rotateImage object_ a1 a2 a3 a4 = jmethod object_ "rotateImage" (\() -> (rotateImage_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1 a2 a3 a4

rotateImage_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
rotateImage_super object_ a1 a2 a3 a4 = (rotateImage_impl (javaCast object_ :: ImageSwtRotationUtil)) a1 a2 a3 a4

rotateImage_impl :: ImageSwtRotationUtil -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
rotateImage_impl this originalSwtImage newSwtImage gc totalAngle = do
        (ImageSwtRotationUtil.getRotatedImage2 this originalSwtImage newSwtImage gc (Prelude.fromIntegral totalAngle))


getRotatedImageSWT :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImageSWT object_ a1 a2 a3 a4 = jmethod object_ "getRotatedImageSWT" (\() -> (getRotatedImageSWT_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1 a2 a3 a4

getRotatedImageSWT_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImageSWT_super object_ a1 a2 a3 a4 = (getRotatedImageSWT_impl (javaCast object_ :: ImageSwtRotationUtil)) a1 a2 a3 a4

getRotatedImageSWT_impl :: ImageSwtRotationUtil -> EclipseImage.EclipseImage -> EclipseImage.EclipseImage -> GC.GC -> Int -> IO (EclipseImage.EclipseImage)
getRotatedImageSWT_impl this bufferedImage newSwtImage gc totalAngle = do
        (ImageSwtRotationUtil.getRotatedImage2 this bufferedImage newSwtImage gc (Prelude.fromIntegral totalAngle))


getRotatedImages :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> IO (JavaArray (EclipseImage.EclipseImage))
getRotatedImages object_ a1 a2 a3 = jmethod object_ "getRotatedImages" (\() -> (getRotatedImages_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1 a2 a3

getRotatedImages_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> IO (JavaArray (EclipseImage.EclipseImage))
getRotatedImages_super object_ a1 a2 a3 = (getRotatedImages_impl (javaCast object_ :: ImageSwtRotationUtil)) a1 a2 a3

getRotatedImages_impl :: ImageSwtRotationUtil -> EclipseImage.EclipseImage -> Int -> Int -> IO (JavaArray (EclipseImage.EclipseImage))
getRotatedImages_impl this bufferedImage numberOfFrames totalAngle = do
        bufferedImageArray <- jpure ((jnewArray (numberOfFrames) javaNull))
        angle <- newIORef =<< jpure (0 :: Int)
        size <- jpure ((jlength bufferedImageArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset angle ((((totalAngle `quot` size)) * index))
            assignedValue <- (ImageSwtRotationUtil.getRotatedImage this bufferedImage (jget angle))
            jsetIndex bufferedImageArray (index) (assignedValue)
        jpure (bufferedImageArray)


createSpriteImage :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> IO (EclipseImage.EclipseImage)
createSpriteImage object_ a1 = jmethod object_ "createSpriteImage" (\() -> (createSpriteImage_impl (javaCast object_ :: ImageSwtRotationUtil))) () a1

createSpriteImage_super :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> IO (EclipseImage.EclipseImage)
createSpriteImage_super object_ a1 = (createSpriteImage_impl (javaCast object_ :: ImageSwtRotationUtil)) a1

createSpriteImage_impl :: ImageSwtRotationUtil -> JavaArray (EclipseImage.EclipseImage) -> IO (EclipseImage.EclipseImage)
createSpriteImage_impl this bufferedImageArray = do
        columns <- newIORef =<< jpure (9 :: Int)
        rows <- newIORef =<< jpure (0 :: Int)
        size <- jpure ((jlength bufferedImageArray))
        when (size < (jget columns)) $ do
            jset columns (size)
        jset rows (((size `quot` (jget columns))))
        when ((size `rem` (jget columns)) /= 0) $ do
            jset rows ((jget rows) + 1)
        firstBufferedImage <- jpure ((jindex bufferedImageArray (0)))
        imageData <- newIORef =<< (EclipseImage.getImageData firstBufferedImage)
        bufferedImage <- (ImageUtil.create ((jget (this).imageUtil)) ((jget ((jget imageData)).width) * (jget columns)) ((jget ((jget imageData)).height) * (jget rows)))
        gc <- (GC.new_1 (javaCast bufferedImage))
        Control.Monad.void (GC.setAntialias gc (SWT.oN))
        Control.Monad.void (GC.setInterpolation gc (SWT.hIGH))
        columnIndex <- newIORef =<< jpure (0 :: Int)
        rowIndex <- newIORef =<< jpure (0 :: Int)
        nextBufferedImage <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            when (((index `quot` 9) /= 0) && ((index `rem` 9) == 0)) $ do
                jset rowIndex ((jget rowIndex) + 1)
                jset columnIndex (0)
            jset nextBufferedImage ((jindex bufferedImageArray (index)))
            assignedValue <- (EclipseImage.getImageData ((jget nextBufferedImage)))
            jset imageData (assignedValue)
            Control.Monad.void (GC.drawImage_j9 gc bufferedImage 0 0 (jget ((jio (EclipseImage.getBounds bufferedImage))).width) (jget ((jio (EclipseImage.getBounds bufferedImage))).height) ((jget ((jget imageData)).width) * (jget columnIndex)) ((jget ((jget imageData)).height) * (jget rowIndex)) (jget ((jget imageData)).width) (jget ((jget imageData)).height))
            jset columnIndex ((jget columnIndex) + 1)
        Control.Monad.void (GC.dispose gc)
        jpure (bufferedImage)



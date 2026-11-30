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
module ImageCopyUtil where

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
import qualified SwtOpenGLESImageBridge -- same package or java.lang
import qualified EclipseImage -- same package or java.lang
import qualified PlatformBitmapBase -- same package or java.lang
import qualified Decorations -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified DisplayInfoSingleton -- org.allbinary.graphics.displayable.DisplayInfoSingleton
import qualified OpenGLFeatureFactory -- org.allbinary.graphics.opengles.OpenGLFeatureFactory
import qualified OpenGLUtil -- org.allbinary.graphics.opengles.OpenGLUtil
import qualified OpenGLESDeviceImageTranslate -- org.allbinary.image.opengles.OpenGLESDeviceImageTranslate
import qualified OpenGLESImage -- org.allbinary.image.opengles.OpenGLESImage
import qualified OpenGLESImageExclusionUtil -- org.allbinary.image.opengles.OpenGLESImageExclusionUtil
import qualified OpenGLESImageProperties -- org.allbinary.image.opengles.OpenGLESImageProperties
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified SwtDeviceComponent -- org.microemu.app.ui.swt.SwtDeviceComponent
import qualified PostLoadSwtImmutableImageProcessor -- org.microemu.device.swt.PostLoadSwtImmutableImageProcessor
import qualified PostLoadSwtMutableImageProcessor -- org.microemu.device.swt.PostLoadSwtMutableImageProcessor
import qualified SwtImmutableImage -- org.microemu.device.swt.SwtImmutableImage
import qualified SwtMutableImage -- org.microemu.device.swt.SwtMutableImage

default (Int, Int64, Double)

data ImageCopyUtil = ImageCopyUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , gameFeatureFactory :: IORef (GameFeatureFactory.GameFeatureFactory)
    , features :: IORef (Features.Features)
    , openGLFeatureFactory :: IORef (OpenGLFeatureFactory.OpenGLFeatureFactory)
    , openGLUtil :: IORef (OpenGLUtil.OpenGLUtil)
    , openGLESImageExclusionUtil :: IORef (OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil)
    , nO_COPY :: IORef (String)
    , uNABLE :: IORef (String)
    , iNFORMATION :: IORef (String)
    , lEADERBOARD :: IORef (String)
    }

instance JavaNull ImageCopyUtil where
    javaNull = javaNullRecord "ImageCopyUtil"

instance JavaEquals ImageCopyUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageCopyUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageCopyUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageCopyUtil"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageCopyUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageCopyUtil a where
    jfieldOf object = object.commonStrings

instance (a ~ (GameFeatureFactory.GameFeatureFactory)) => JavaFieldOf.JFieldOf "gameFeatureFactory" ImageCopyUtil a where
    jfieldOf object = object.gameFeatureFactory

instance (a ~ (Features.Features)) => JavaFieldOf.JFieldOf "features" ImageCopyUtil a where
    jfieldOf object = object.features

instance (a ~ (OpenGLFeatureFactory.OpenGLFeatureFactory)) => JavaFieldOf.JFieldOf "openGLFeatureFactory" ImageCopyUtil a where
    jfieldOf object = object.openGLFeatureFactory

instance (a ~ (OpenGLUtil.OpenGLUtil)) => JavaFieldOf.JFieldOf "openGLUtil" ImageCopyUtil a where
    jfieldOf object = object.openGLUtil

instance (a ~ (OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil)) => JavaFieldOf.JFieldOf "openGLESImageExclusionUtil" ImageCopyUtil a where
    jfieldOf object = object.openGLESImageExclusionUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nO_COPY" ImageCopyUtil a where
    jfieldOf object = object.nO_COPY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNABLE" ImageCopyUtil a where
    jfieldOf object = object.uNABLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNFORMATION" ImageCopyUtil a where
    jfieldOf object = object.iNFORMATION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lEADERBOARD" ImageCopyUtil a where
    jfieldOf object = object.lEADERBOARD

instance_ :: ImageCopyUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageCopyUtil
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    gameFeatureFactory <- newIORef javaNull
    features <- newIORef javaNull
    openGLFeatureFactory <- newIORef javaNull
    openGLUtil <- newIORef javaNull
    openGLESImageExclusionUtil <- newIORef javaNull
    nO_COPY <- newIORef ""
    uNABLE <- newIORef ""
    iNFORMATION <- newIORef ""
    lEADERBOARD <- newIORef ""
    let this = ImageCopyUtil header_ logUtil commonStrings gameFeatureFactory features openGLFeatureFactory openGLUtil openGLESImageExclusionUtil nO_COPY uNABLE iNFORMATION lEADERBOARD
    jregisterLevel header_ this
    jregisterMethod header_ "createImageForRotation" (\() -> createImageForRotation_impl this)
    jregisterMethod header_ "createImage" (\() -> createImage_impl this)
    jregisterMethod header_ "createImageWH" (\() -> createImageWH_impl this)
    jregisterMethod header_ "createImage2" (\() -> createImage2_impl this)
    jregisterMethod header_ "createImageScale" (\() -> createImageScale_impl this)
    pure this

initFields_ :: ImageCopyUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.gameFeatureFactory =<< (GameFeatureFactory.getInstance)
    jset this.features =<< (Features.getInstance)
    jset this.openGLFeatureFactory =<< (OpenGLFeatureFactory.getInstance)
    jset this.openGLUtil =<< (OpenGLUtil.getInstance)
    jset this.openGLESImageExclusionUtil =<< (OpenGLESImageExclusionUtil.getInstance)
    jset this.nO_COPY ("SWT should not copy images after initial loading as the alpha is not honored")
    jset this.uNABLE ("Unable to scale image without dimensions")
    jset this.iNFORMATION ("about_")
    jset this.lEADERBOARD ("leaderboard")
    pure ()


getInstance :: IO (ImageCopyUtil)
getInstance = do
        jpure (ImageCopyUtil.instance_)

new_ :: IO ImageCopyUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageCopyUtil -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
createImageForRotation :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImageForRotation object_ a1 = jmethod object_ "createImageForRotation" (\() -> (createImageForRotation_impl (javaCast object_ :: ImageCopyUtil))) () a1

createImageForRotation_super :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImageForRotation_super object_ a1 = (createImageForRotation_impl (javaCast object_ :: ImageCopyUtil)) a1

createImageForRotation_impl :: ImageCopyUtil -> Image.Image -> IO (Image.Image)
createImageForRotation_impl this originalImage = do
    javaCatchReturn $ do
        if (jio (Features.isFeature ((jget (this).features)) (javaCast (jget ((jget (this).openGLFeatureFactory)).oPENGL)))) then do
            image <- newIORef =<< jpure (originalImage)
            assignedValue <- (SwtOpenGLESImageBridge.addImage (jget (this).openGLUtil) (jget image))
            jset image (assignedValue)
            javaReturn ((jget image))
        else do
            javaReturn =<< (ImageCopyUtil.createImage this originalImage)


-- throws Exception
createImage :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImage object_ a1 = jmethod object_ "createImage" (\() -> (createImage_impl (javaCast object_ :: ImageCopyUtil))) () a1

createImage_super :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImage_super object_ a1 = (createImage_impl (javaCast object_ :: ImageCopyUtil)) a1

createImage_impl :: ImageCopyUtil -> Image.Image -> IO (Image.Image)
createImage_impl this originalImage = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (originalImage)
        originalImage2 <- newIORef =<< jpure (originalImage)
        when (jio (Features.isFeature ((jget (this).features)) (javaCast (jget ((jget (this).openGLFeatureFactory)).oPENGL)))) $ do
            when ((jio (Image.getType originalImage)) >= OpenGLESImage.tYPE) $ do
                openGLESImage <- (SwtOpenGLESImageBridge.getOpenGLESImage originalImage)
                assignedValue <- (SwtOpenGLESImageBridge.getBitmapImage openGLESImage)
                jset originalImage2 (assignedValue)
        image <- newIORef =<< jpure (javaNull)
        if (jio (Image.isMutable ((jget originalImage2)))) then do
            originalMutableImage <- jpure ((javaCast (jget originalImage2) :: SwtMutableImage.SwtMutableImage))
            assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_1 (jio (SwtDeviceComponent.createImage_j1 (jio (EclipseImage.getImageData ((jget (originalMutableImage).image))))))))
            jset image (assignedValue)
        else do
            originalImmutableImage <- jpure ((javaCast (jget originalImage2) :: SwtImmutableImage.SwtImmutableImage))
            assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_1 (jio (SwtDeviceComponent.createImage_j1 (jio (EclipseImage.getImageData ((jget (originalImmutableImage).image))))))))
            jset image (assignedValue)
        assignedValue <- (SwtOpenGLESImageBridge.addImage (jget (this).openGLUtil) (jget image))
        jset image (assignedValue)
        jpure ((jget image))


-- throws Exception
createImageWH :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImageWH object_ a1 a2 a3 a4 = jmethod object_ "createImageWH" (\() -> (createImageWH_impl (javaCast object_ :: ImageCopyUtil))) () a1 a2 a3 a4

createImageWH_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImageWH_super object_ a1 a2 a3 a4 = (createImageWH_impl (javaCast object_ :: ImageCopyUtil)) a1 a2 a3 a4

createImageWH_impl :: ImageCopyUtil -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImageWH_impl this originalImage width height mutable = do
    javaCatchReturn $ do
        originalImage2 <- newIORef =<< jpure (originalImage)
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (originalImage)
        when (jio (Features.isFeature ((jget (this).features)) (javaCast (jget ((jget (this).openGLFeatureFactory)).oPENGL)))) $ do
            when (jio (SwtOpenGLESImageBridge.isCustomScaling (jget (this).openGLESImageExclusionUtil) originalImage)) $ do
                javaReturn =<< (ImageCopyUtil.createImage2 this originalImage width height mutable)
            when ((jio (Image.getType originalImage)) >= OpenGLESImage.tYPE) $ do
                openGLESImage <- (SwtOpenGLESImageBridge.getOpenGLESImage originalImage)
                assignedValue <- (SwtOpenGLESImageBridge.getBitmapImage openGLESImage)
                jset originalImage2 (assignedValue)
        image <- newIORef =<< jpure (javaNull)
        if ((jio (Image.isMutable ((jget originalImage2)))) && mutable) then do
            originalMutableImage <- jpure ((javaCast (jget originalImage2) :: SwtMutableImage.SwtMutableImage))
            if ((jio (SwtMutableImage.getImage originalMutableImage)) /= javaNull) then do
                imageData2 <- (EclipseImage.getImageData ((jget (originalMutableImage).image)))
                imageData <- (ImageData.scaledTo imageData2 width height)
                assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_1 (jio (SwtDeviceComponent.createImage_j1 imageData))))
                jset image (assignedValue)
            else do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_2 (jio (SwtMutableImage.getName originalMutableImage)) (jio (PostLoadSwtMutableImageProcessor.new_1 originalMutableImage))))
                jset image (assignedValue)
        else do
            originalImmutableImage <- jpure ((javaCast (jget originalImage2) :: SwtImmutableImage.SwtImmutableImage))
            if ((jio (SwtImmutableImage.getImage originalImmutableImage)) /= javaNull) then do
                imageData2 <- (EclipseImage.getImageData ((jget (originalImmutableImage).image)))
                if ((width > 0) && (height > 0)) then do
                    imageData <- (ImageData.scaledTo imageData2 width height)
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtImmutableImage.new_2 (jio (Image.getName originalImage)) (jio (SwtDeviceComponent.createImage_j1 imageData))))
                    jset image (assignedValue)
                else do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget this.uNABLE) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtImmutableImage.new_2 (jio (SwtImmutableImage.getName originalImmutableImage)) (jio (PostLoadSwtImmutableImageProcessor.new_1 originalImmutableImage))))
                    jset image (assignedValue)
            else do
                assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtImmutableImage.new_2 (jio (SwtImmutableImage.getName originalImmutableImage)) (jio (PostLoadSwtImmutableImageProcessor.new_1 originalImmutableImage))))
                jset image (assignedValue)
        assignedValue <- (SwtOpenGLESImageBridge.addImage (jget (this).openGLUtil) (jget image))
        jset image (assignedValue)
        jpure ((jget image))


-- throws Exception
createImage2 :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImage2 object_ a1 a2 a3 a4 = jmethod object_ "createImage2" (\() -> (createImage2_impl (javaCast object_ :: ImageCopyUtil))) () a1 a2 a3 a4

createImage2_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImage2_super object_ a1 a2 a3 a4 = (createImage2_impl (javaCast object_ :: ImageCopyUtil)) a1 a2 a3 a4

createImage2_impl :: ImageCopyUtil -> Image.Image -> Int -> Int -> Bool -> IO (Image.Image)
createImage2_impl this originalImage width height mutable = do
    javaCatchReturn $ do
        originalImage2 <- jpure (originalImage)
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (originalImage)
        image <- newIORef =<< jpure (javaNull)
        if (jio (Features.isFeature ((jget (this).features)) (javaCast (jget ((jget (this).openGLFeatureFactory)).oPENGL)))) then do
            displayInfoSingleton <- (DisplayInfoSingleton.getInstance)
            if ((jio (Image.getType originalImage)) >= OpenGLESImage.tYPE) then do
                openGLESImage <- (SwtOpenGLESImageBridge.getOpenGLESImage originalImage)
                openGLESImageProperties <- jpure ((jget (openGLESImage).openGLESImageProperties))
                openGLWidth <- (PlatformBitmapBase.getWidth ((jget (openGLESImage).openGLBitmap)))
                openGLHeight <- (PlatformBitmapBase.getHeight ((jget (openGLESImage).openGLBitmap)))
                jset (openGLESImageProperties).scaleX2 (((((Prelude.fromIntegral width)) / (Prelude.fromIntegral openGLWidth))))
                jset (openGLESImageProperties).scaleX ((jget (openGLESImageProperties).scaleX2))
                jset (openGLESImageProperties).scaleY2 (((((Prelude.fromIntegral height)) / (Prelude.fromIntegral openGLHeight))))
                jset (openGLESImageProperties).scaleY ((jget (openGLESImageProperties).scaleY2))
                jset (openGLESImageProperties).scaleX (((jget (openGLESImageProperties).scaleX) * 0.75))
                jset (openGLESImageProperties).scaleY (((jget (openGLESImageProperties).scaleY) * 0.75))
                when (((jio (Image.getHeight originalImage)) `rem` 2) /= 0) $ do
                    jset (openGLESImageProperties).scaleX2 (((jget (openGLESImageProperties).scaleX2) + (1.0 / (Prelude.fromIntegral openGLWidth))))
                    jset (openGLESImageProperties).scaleY2 (((jget (openGLESImageProperties).scaleY2) + (1.0 / (Prelude.fromIntegral openGLHeight))))
                assignedValue <- (SwtOpenGLESImageBridge.asImage openGLESImage)
                jset image (assignedValue)
            else do
                jset image (originalImage)
                openGLESImage <- (SwtOpenGLESImageBridge.getOpenGLESImage (jio (SwtOpenGLESImageBridge.addImage (jget (this).openGLUtil) (jget image))))
                openGLESImageProperties <- jpure ((jget (openGLESImage).openGLESImageProperties))
                jset (openGLESImageProperties).scaleX2 (((((Prelude.fromIntegral width)) / (Prelude.fromIntegral (jio (OpenGLESImage.getWidth openGLESImage))))))
                jset (openGLESImageProperties).scaleX ((jget (openGLESImageProperties).scaleX2))
                jset (openGLESImageProperties).scaleY2 (((((Prelude.fromIntegral height)) / (Prelude.fromIntegral (jio (OpenGLESImage.getHeight openGLESImage))))))
                jset (openGLESImageProperties).scaleY ((jget (openGLESImageProperties).scaleY2))
                if (Data.List.isPrefixOf (jget (this).iNFORMATION) (jio (Image.getName ((jget image))))) then do
                    assignedValue <- (fmap javaCast (OpenGLESDeviceImageTranslate.new_))
                    jset (openGLESImage).openGLESImageTranslate (assignedValue)
                    openGLESDeviceImageTranslate <- jpure ((javaCast (jget (openGLESImage).openGLESImageTranslate) :: OpenGLESDeviceImageTranslate.OpenGLESDeviceImageTranslate))
                    jset (openGLESDeviceImageTranslate).translateX ((((Prelude.fromIntegral (jio (DisplayInfoSingleton.getLastWidth displayInfoSingleton))) / 1.4) / (jget (openGLESImageProperties).scaleX)))
                    jset (openGLESDeviceImageTranslate).translateY (((Prelude.fromIntegral ((jio (DisplayInfoSingleton.getLastHeight displayInfoSingleton)) `quot` 4)) / (jget (openGLESImageProperties).scaleY)))
                    jset (openGLESImageProperties).scaleX (((jget (openGLESImageProperties).scaleX) * 0.25))
                    jset (openGLESImageProperties).scaleY (((jget (openGLESImageProperties).scaleY) * 0.25))
                else do
                    jset (openGLESImageProperties).scaleX (((jget (openGLESImageProperties).scaleX) * 0.75))
                    jset (openGLESImageProperties).scaleY (((jget (openGLESImageProperties).scaleY) * 0.75))
                    when (Data.List.isPrefixOf (jget (this).lEADERBOARD) (jio (Image.getName ((jget image))))) $ do
                        assignedValue <- (fmap javaCast (OpenGLESDeviceImageTranslate.new_))
                        jset (openGLESImage).openGLESImageTranslate (assignedValue)
                        openGLESDeviceImageTranslate <- jpure ((javaCast (jget (openGLESImage).openGLESImageTranslate) :: OpenGLESDeviceImageTranslate.OpenGLESDeviceImageTranslate))
                        jset (openGLESDeviceImageTranslate).translateX (((Prelude.fromIntegral ((Prelude.negate (jio (DisplayInfoSingleton.getLastWidth displayInfoSingleton))) `quot` 40)) / (jget (openGLESImageProperties).scaleX)))
                    if (Data.List.isPrefixOf (jget (this).lEADERBOARD) (jio (Image.getName ((jget image))))) then do
                        pure ()
                    else do
                        jset (openGLESImageProperties).scaleX (1.0)
                        jset (openGLESImageProperties).scaleY (1.0)
                assignedValue <- (SwtOpenGLESImageBridge.asImage openGLESImage)
                jset image (assignedValue)
        else do
            if ((jio (Image.isMutable originalImage2)) && mutable) then do
                originalMutableImage <- jpure ((javaCast originalImage2 :: SwtMutableImage.SwtMutableImage))
                if ((jio (SwtMutableImage.getImage originalMutableImage)) /= javaNull) then do
                    imageData2 <- (EclipseImage.getImageData ((jget (originalMutableImage).image)))
                    imageData <- (ImageData.scaledTo imageData2 width height)
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_1 (jio (SwtDeviceComponent.createImage_j1 imageData))))
                    jset image (assignedValue)
                else do
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtMutableImage.new_2 (jio (SwtMutableImage.getName originalMutableImage)) (jio (PostLoadSwtMutableImageProcessor.new_1 originalMutableImage))))
                    jset image (assignedValue)
            else do
                originalImmutableImage <- jpure ((javaCast originalImage2 :: SwtImmutableImage.SwtImmutableImage))
                if ((jio (SwtImmutableImage.getImage originalImmutableImage)) /= javaNull) then do
                    imageData2 <- (EclipseImage.getImageData ((jget (originalImmutableImage).image)))
                    imageData <- (ImageData.scaledTo imageData2 width height)
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtImmutableImage.new_2 (jio (Image.getName originalImage)) (jio (SwtDeviceComponent.createImage_j1 imageData))))
                    jset image (assignedValue)
                else do
                    assignedValue <- (fmap (\value_ -> javaCast value_ :: Image.Image) (SwtImmutableImage.new_2 (jio (SwtImmutableImage.getName originalImmutableImage)) (jio (PostLoadSwtImmutableImageProcessor.new_1 originalImmutableImage))))
                    jset image (assignedValue)
            assignedValue <- (SwtOpenGLESImageBridge.addImage (jget (this).openGLUtil) (jget image))
            jset image (assignedValue)
        jpure ((jget image))


-- throws Exception
createImageScale :: (JavaObjectClass this_) => this_ -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale object_ a1 a2 a3 = jmethod object_ "createImageScale" (\() -> (createImageScale_impl (javaCast object_ :: ImageCopyUtil))) () a1 a2 a3

createImageScale_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale_super object_ a1 a2 a3 = (createImageScale_impl (javaCast object_ :: ImageCopyUtil)) a1 a2 a3

createImageScale_impl :: ImageCopyUtil -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale_impl this originalImage canvasScale resize = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
            javaReturn (originalImage)
        newWidth <- newIORef =<< jpure ((Prelude.truncate (((Prelude.fromIntegral (jio (Image.getWidth originalImage))) * canvasScale))) :: Int)
        newHeight <- newIORef =<< jpure ((Prelude.truncate (((Prelude.fromIntegral (jio (Image.getHeight originalImage))) * canvasScale))) :: Int)
        when resize $ do
            when ((jget newWidth) < (jget newHeight)) $ do
                jset newWidth ((jget newHeight))
            when ((jget newHeight) < (jget newWidth)) $ do
                jset newHeight ((jget newWidth))
        image <- (ImageCopyUtil.createImageWH this originalImage (jget newWidth) (jget newHeight) True)
        if (jio (Image.isMutable image)) then do
            originalImageData <- (EclipseImage.getImageData (((javaCast (jio (Image.getImage originalImage)) :: EclipseImage.EclipseImage))))
            mutableImage2 <- jpure ((javaCast image :: SwtMutableImage.SwtMutableImage))
            halfWidthDelta <- jpure (((((jget newWidth) - (jio (Image.getWidth originalImage)))) `quot` 2))
            halfHeightDelta <- jpure (((((jget newHeight) - (jio (Image.getHeight originalImage)))) `quot` 2))
            originalPixelArray <- jpure ((jnewArray (((jio (Image.getWidth originalImage)) * (jio (Image.getHeight originalImage)))) 0 :: JavaArray (Int)))
            newPixelArray <- jpure ((jnewArray (((jio (Image.getWidth image)) * (jio (Image.getHeight image)))) 0 :: JavaArray (Int)))
            width <- (Image.getWidth originalImage)
            height <- (Image.getHeight originalImage)
            forM_ [0 .. height - 1] $ \i -> javaIteration (pure ()) $ do
                Control.Monad.void (ImageData.getPixels originalImageData 0 i width originalPixelArray ((i * width)))
            forM_ [halfWidthDelta .. width - 1] $ \index -> javaIteration (pure ()) $ do
                forM_ [halfHeightDelta .. height - 1] $ \index2 -> javaIteration (pure ()) $ do
                    jsetIndex newPixelArray ((index + ((index2 * width)))) ((jindex originalPixelArray ((((index - halfWidthDelta)) + ((((index2 - halfHeightDelta)) * width))))))
            Control.Monad.void (ImageData.setPixels ((jio (EclipseImage.getImageData (((javaCast (jio (SwtMutableImage.getImage mutableImage2)) :: EclipseImage.EclipseImage)))))) 0 0 (jio (Image.getWidth image)) newPixelArray 0)
            javaReturn (image)
        else do
            originalImmutableImage <- jpure ((javaCast image :: SwtImmutableImage.SwtImmutableImage))
            originalImageData <- (EclipseImage.getImageData (((javaCast (jio (Image.getImage originalImage)) :: EclipseImage.EclipseImage))))
            halfWidthDelta <- jpure (((((jget newWidth) - (jio (Image.getWidth originalImage)))) `quot` 2))
            halfHeightDelta <- jpure (((((jget newHeight) - (jio (Image.getHeight originalImage)))) `quot` 2))
            originalPixelArray <- jpure ((jnewArray (((jio (Image.getWidth originalImage)) * (jio (Image.getHeight originalImage)))) 0 :: JavaArray (Int)))
            newPixelArray <- jpure ((jnewArray (((jio (Image.getWidth image)) * (jio (Image.getHeight image)))) 0 :: JavaArray (Int)))
            width <- (Image.getWidth originalImage)
            height <- (Image.getHeight originalImage)
            forM_ [0 .. height - 1] $ \i -> javaIteration (pure ()) $ do
                Control.Monad.void (ImageData.getPixels originalImageData 0 i width originalPixelArray ((i * width)))
            forM_ [halfWidthDelta .. width - 1] $ \index -> javaIteration (pure ()) $ do
                forM_ [halfHeightDelta .. height - 1] $ \index2 -> javaIteration (pure ()) $ do
                    jsetIndex newPixelArray ((index + ((index2 * width)))) ((jindex originalPixelArray ((((index - halfWidthDelta)) + ((((index2 - halfHeightDelta)) * width))))))
            Control.Monad.void (ImageData.setPixels ((jio (EclipseImage.getImageData (((javaCast (jio (SwtImmutableImage.getImage originalImmutableImage)) :: EclipseImage.EclipseImage)))))) 0 0 (jio (Image.getWidth image)) newPixelArray 0)
            javaReturn (image)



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
import qualified ImageCreationUtil -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified Anchor -- org.allbinary.graphics.Anchor
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ImageCopyUtil = ImageCopyUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , imageCreationUtil :: IORef (ImageCreationUtil.ImageCreationUtil)
    , anchor :: IORef (Int)
    , gameFeatureFactory :: IORef (GameFeatureFactory.GameFeatureFactory)
    , features :: IORef (Features.Features)
    , nO_COPY :: IORef (String)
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

instance (a ~ (ImageCreationUtil.ImageCreationUtil)) => JavaFieldOf.JFieldOf "imageCreationUtil" ImageCopyUtil a where
    jfieldOf object = object.imageCreationUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "anchor" ImageCopyUtil a where
    jfieldOf object = object.anchor

instance (a ~ (GameFeatureFactory.GameFeatureFactory)) => JavaFieldOf.JFieldOf "gameFeatureFactory" ImageCopyUtil a where
    jfieldOf object = object.gameFeatureFactory

instance (a ~ (Features.Features)) => JavaFieldOf.JFieldOf "features" ImageCopyUtil a where
    jfieldOf object = object.features

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nO_COPY" ImageCopyUtil a where
    jfieldOf object = object.nO_COPY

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
    imageCreationUtil <- newIORef javaNull
    anchor <- newIORef 0
    gameFeatureFactory <- newIORef javaNull
    features <- newIORef javaNull
    nO_COPY <- newIORef ""
    let this = ImageCopyUtil header_ logUtil commonStrings imageCreationUtil anchor gameFeatureFactory features nO_COPY
    jregisterLevel header_ this
    jregisterMethod header_ "createImageForRotation" (\() -> createImageForRotation_impl this)
    jregisterMethod header_ "createImage" (\() -> createImage_impl this)
    jregisterMethod header_ "createImageScale" (\() -> createImageScale_impl this)
    pure this

initFields_ :: ImageCopyUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.imageCreationUtil =<< (ImageCreationUtil.getInstance)
    jset this.anchor ((jget Anchor.tOP_LEFT))
    jset this.gameFeatureFactory =<< (GameFeatureFactory.getInstance)
    jset this.features =<< (Features.getInstance)
    jset this.nO_COPY ("J2ME does not need to copy images after initial loading")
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
        (ImageCopyUtil.createImage this originalImage)


-- throws Exception
createImage :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImage object_ a1 = jmethod object_ "createImage" (\() -> (createImage_impl (javaCast object_ :: ImageCopyUtil))) () a1

createImage_super :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (Image.Image)
createImage_super object_ a1 = (createImage_impl (javaCast object_ :: ImageCopyUtil)) a1

createImage_impl :: ImageCopyUtil -> Image.Image -> IO (Image.Image)
createImage_impl this originalImage = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) (JavaException "Exception" ""))
            javaReturn (originalImage)
        image <- (ImageCreationUtil.createImageWH ((jget (this).imageCreationUtil)) (jio (Image.getWidth originalImage)) (jio (Image.getHeight originalImage)))
        if (jio (Image.isMutable image)) then do
            Control.Monad.void (Graphics.drawImage ((jio (Image.getGraphics image))) originalImage 0 0 (jget (this).anchor))
            javaReturn (image)
        else do
            javaThrow ((JavaException "Exception" "Not Mutable"))


-- throws Exception
createImageScale :: (JavaObjectClass this_) => this_ -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale object_ a1 a2 a3 = jmethod object_ "createImageScale" (\() -> (createImageScale_impl (javaCast object_ :: ImageCopyUtil))) () a1 a2 a3

createImageScale_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale_super object_ a1 a2 a3 = (createImageScale_impl (javaCast object_ :: ImageCopyUtil)) a1 a2 a3

createImageScale_impl :: ImageCopyUtil -> Image.Image -> Float -> Bool -> IO (Image.Image)
createImageScale_impl this originalImage canvasScale resize = do
    javaCatchReturn $ do
        when (Prelude.not (jio (Features.isFeature ((jget (this).features)) (jget ((jget (this).gameFeatureFactory)).pOST_IMAGE_LOADING_MODIFICATION)))) $ do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (this).nO_COPY) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) (JavaException "Exception" ""))
            javaReturn (originalImage)
        newWidth <- newIORef =<< jpure ((Prelude.truncate (((Prelude.fromIntegral (jio (Image.getWidth originalImage))) * canvasScale))) :: Int)
        newHeight <- newIORef =<< jpure ((Prelude.truncate (((Prelude.fromIntegral (jio (Image.getHeight originalImage))) * canvasScale))) :: Int)
        when resize $ do
            when ((jget newWidth) < (jget newHeight)) $ do
                jset newWidth ((jget newHeight))
            when ((jget newHeight) < (jget newWidth)) $ do
                jset newHeight ((jget newWidth))
        image <- (ImageCreationUtil.createImageWH ((jget (this).imageCreationUtil)) (jget newWidth) (jget newHeight))
        if (jio (Image.isMutable image)) then do
            halfWidthDelta <- jpure (((((jget newWidth) - (jio (Image.getWidth originalImage)))) `quot` 2))
            halfHeightDelta <- jpure (((((jget newHeight) - (jio (Image.getHeight originalImage)))) `quot` 2))
            graphics <- (Image.getGraphics image)
            Control.Monad.void (Graphics.drawImage graphics originalImage halfWidthDelta halfHeightDelta (jget (this).anchor))
            javaReturn (image)
        else do
            javaThrow ((JavaException "Exception" "Not Mutable"))



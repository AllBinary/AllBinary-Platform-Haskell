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
-- package org.allbinary.media.image
module ImageModifierUtil where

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
import qualified Any -- same package or java.lang
import qualified ImageCreationUtil -- same package or java.lang
import qualified Graphics -- same package or java.lang
import qualified BufferedImage -- java.awt.image.BufferedImage
import qualified ColorModel -- java.awt.image.ColorModel
import qualified WritableRaster -- java.awt.image.WritableRaster
import qualified Image -- javax.microedition.lcdui.Image
import qualified Anchor -- org.allbinary.graphics.Anchor
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ImageModifierUtil = ImageModifierUtil
    { header_ :: JavaHeader
    , imageUtil :: IORef (ImageUtil.ImageUtil)
    , colorArray :: IORef (JavaArray (Int))
    }

instance JavaNull ImageModifierUtil where
    javaNull = javaNullRecord "ImageModifierUtil"

instance JavaEquals ImageModifierUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageModifierUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageModifierUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageModifierUtil"

instance (a ~ (ImageUtil.ImageUtil)) => JavaFieldOf.JFieldOf "imageUtil" ImageModifierUtil a where
    jfieldOf object = object.imageUtil

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "colorArray" ImageModifierUtil a where
    jfieldOf object = object.colorArray

instance_ :: ImageModifierUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageModifierUtil
newRecord_ = do
    header_ <- newJavaHeader
    imageUtil <- newIORef javaNull
    colorArray <- newIORef javaNull
    let this = ImageModifierUtil header_ imageUtil colorArray
    jregisterLevel header_ this
    jregisterMethod header_ "setBasicColorP" (\() -> setBasicColorP_impl this)
    jregisterMethod header_ "setColor" (\() -> setColor_impl this)
    jregisterMethod header_ "changeColor" (\() -> changeColor_impl this)
    jregisterMethod header_ "setAlpha" (\() -> setAlpha_impl this)
    jregisterMethod header_ "getImageArray" (\() -> getImageArray_impl this)
    jregisterMethod header_ "handleImage" (\() -> handleImage_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    pure this

initFields_ :: ImageModifierUtil -> IO ()
initFields_ this = do
    jset this.imageUtil =<< (ImageUtil.getInstance)
    jset this.colorArray ((jnewArray (1) 0 :: JavaArray (Int)))
    pure ()

new_ :: IO ImageModifierUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageModifierUtil -> IO ()
init_ this = do
    initFields_ this


getInstanceOrCreate :: IO (ImageModifierUtil)
getInstanceOrCreate = do
        jpure (ImageModifierUtil.instance_)


setBasicColorP :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP object_ a1 = jmethod object_ "setBasicColorP" (\() -> (setBasicColorP_impl (javaCast object_ :: ImageModifierUtil))) () a1

setBasicColorP_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP_super object_ a1 = (setBasicColorP_impl (javaCast object_ :: ImageModifierUtil)) a1

setBasicColorP_impl :: ImageModifierUtil -> BasicColor.BasicColor -> IO (())
setBasicColorP_impl this basicColor = do
        pure ()


setColor :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
setColor object_ a1 a2 a3 a4 = jmethod object_ "setColor" (\() -> (setColor_impl (javaCast object_ :: ImageModifierUtil))) () a1 a2 a3 a4

setColor_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
setColor_super object_ a1 a2 a3 a4 = (setColor_impl (javaCast object_ :: ImageModifierUtil)) a1 a2 a3 a4

setColor_impl :: ImageModifierUtil -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
setColor_impl this unusedOriginalImage image imageIndex basicColor = do
        newBufferedImage <- (ImageUtil.getBufferedImage ((jget (this).imageUtil)) image)
        r <- jpure ((jget (basicColor).red))
        g <- jpure ((jget (basicColor).green))
        b <- jpure ((jget (basicColor).blue))
        width <- (Image.getWidth image)
        height <- (Image.getHeight image)
        colorModel <- newIORef =<< jpure (javaNull)
        dataElements <- newIORef =<< jpure (javaNull)
        ax <- newIORef =<< jpure (0 :: Int)
        rx <- newIORef =<< jpure (0 :: Int)
        gx <- newIORef =<< jpure (0 :: Int)
        bx <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. width - 1] $ \index -> javaIteration (pure ()) $ do
            forM_ [0 .. height - 1] $ \index2 -> javaIteration (pure ()) $ do
                assignedValue <- (BufferedImage.getColorModel newBufferedImage)
                jset colorModel (assignedValue)
                assignedValue <- (BufferedImage.getDataElements ((jio (BufferedImage.getRaster newBufferedImage))) index index2 javaNull)
                jset dataElements (assignedValue)
                assignedValue <- (ColorModel.getAlpha ((jget colorModel)) (jget dataElements))
                jset ax (assignedValue)
                assignedValue <- (ColorModel.getRed ((jget colorModel)) (jget dataElements))
                jset rx (assignedValue)
                assignedValue <- (ColorModel.getGreen ((jget colorModel)) (jget dataElements))
                jset gx (assignedValue)
                assignedValue <- (ColorModel.getBlue ((jget colorModel)) (jget dataElements))
                jset bx (assignedValue)
                when ((((jget rx) /= 0) || ((jget gx) /= 0)) || ((jget bx) /= 0)) $ do
                    Control.Monad.void (BufferedImage.setRGB newBufferedImage index index2 ((((((jget ax) `Data.Bits.shiftL` 24)) Data.Bits..|. (((Prelude.fromIntegral r :: Int) `Data.Bits.shiftL` 16))) Data.Bits..|. (((Prelude.fromIntegral g :: Int) `Data.Bits.shiftL` 8))) Data.Bits..|. (Prelude.fromIntegral (b) :: Int)))
        pure ()


changeColor :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
changeColor object_ a1 a2 a3 a4 = jmethod object_ "changeColor" (\() -> (changeColor_impl (javaCast object_ :: ImageModifierUtil))) () a1 a2 a3 a4

changeColor_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
changeColor_super object_ a1 a2 a3 a4 = (changeColor_impl (javaCast object_ :: ImageModifierUtil)) a1 a2 a3 a4

changeColor_impl :: ImageModifierUtil -> Image.Image -> Image.Image -> Int -> BasicColor.BasicColor -> IO (())
changeColor_impl this unusedOriginalImage image imageIndex basicColor = do
        newBufferedImage <- (ImageUtil.getBufferedImage ((jget (this).imageUtil)) image)
        mAX <- jpure (255.0)
        r <- jpure ((((Prelude.fromIntegral (jget (basicColor).red))) / mAX))
        g <- jpure ((((Prelude.fromIntegral (jget (basicColor).green))) / mAX))
        b <- jpure ((((Prelude.fromIntegral (jget (basicColor).blue))) / mAX))
        width <- (Image.getWidth image)
        height <- (Image.getHeight image)
        colorModel <- newIORef =<< jpure (javaNull)
        dataElements <- newIORef =<< jpure (javaNull)
        ax <- newIORef =<< jpure (0 :: Int)
        rx <- newIORef =<< jpure (0 :: Int)
        gx <- newIORef =<< jpure (0 :: Int)
        bx <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. width - 1] $ \index -> javaIteration (pure ()) $ do
            forM_ [0 .. height - 1] $ \index2 -> javaIteration (pure ()) $ do
                assignedValue <- (BufferedImage.getColorModel newBufferedImage)
                jset colorModel (assignedValue)
                assignedValue <- (BufferedImage.getDataElements ((jio (BufferedImage.getRaster newBufferedImage))) index index2 javaNull)
                jset dataElements (assignedValue)
                assignedValue <- (ColorModel.getAlpha ((jget colorModel)) (jget dataElements))
                jset ax (assignedValue)
                assignedValue <- (ColorModel.getRed ((jget colorModel)) (jget dataElements))
                jset rx (assignedValue)
                assignedValue <- (ColorModel.getGreen ((jget colorModel)) (jget dataElements))
                jset gx (assignedValue)
                assignedValue <- (ColorModel.getBlue ((jget colorModel)) (jget dataElements))
                jset bx (assignedValue)
                jset rx ((Prelude.truncate ((Prelude.fromIntegral (jget rx)) * r)))
                jset gx ((Prelude.truncate ((Prelude.fromIntegral (jget gx)) * g)))
                jset bx ((Prelude.truncate ((Prelude.fromIntegral (jget bx)) * b)))
                Control.Monad.void (BufferedImage.setRGB newBufferedImage index index2 ((((((jget ax) `Data.Bits.shiftL` 24)) Data.Bits..|. (((jget rx) `Data.Bits.shiftL` 16))) Data.Bits..|. (((jget gx) `Data.Bits.shiftL` 8))) Data.Bits..|. ((jget bx))))
        pure ()


setAlpha :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> Int -> IO (())
setAlpha object_ a1 a2 a3 a4 = jmethod object_ "setAlpha" (\() -> (setAlpha_impl (javaCast object_ :: ImageModifierUtil))) () a1 a2 a3 a4

setAlpha_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Image.Image -> Int -> Int -> IO (())
setAlpha_super object_ a1 a2 a3 a4 = (setAlpha_impl (javaCast object_ :: ImageModifierUtil)) a1 a2 a3 a4

setAlpha_impl :: ImageModifierUtil -> Image.Image -> Image.Image -> Int -> Int -> IO (())
setAlpha_impl this unusedOriginalImage image imageIndex alphaInt = do
        alpha <- jpure ((Prelude.fromIntegral alphaInt))
        newBufferedImage <- (ImageUtil.getBufferedImage ((jget (this).imageUtil)) image)
        width <- (Image.getWidth image)
        height <- (Image.getHeight image)
        raster <- (BufferedImage.getAlphaRaster newBufferedImage)
        forM_ [0 .. width - 1] $ \index -> javaIteration (pure ()) $ do
            forM_ [0 .. height - 1] $ \index2 -> javaIteration (pure ()) $ do
                Control.Monad.void (WritableRaster.getPixel raster index index2 (jget (this).colorArray))
                jsetIndex ((jget (this).colorArray)) (0) (((Prelude.fromIntegral alpha :: Int) Data.Bits..&. (jindex ((jget (this).colorArray)) (0))))
                Control.Monad.void (WritableRaster.setPixel raster index index2 (jget (this).colorArray))
        pure ()


getImageArray :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> IO (JavaArray (Image.Image))
getImageArray object_ a1 = jmethod object_ "getImageArray" (\() -> (getImageArray_impl (javaCast object_ :: ImageModifierUtil))) () a1

getImageArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> IO (JavaArray (Image.Image))
getImageArray_super object_ a1 = (getImageArray_impl (javaCast object_ :: ImageModifierUtil)) a1

getImageArray_impl :: ImageModifierUtil -> JavaArray (Image.Image) -> IO (JavaArray (Image.Image))
getImageArray_impl this originalImageArray = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (PreLogUtil.putOE (jget (commonStrings).eXCEPTION) this "getImageArray" e)
            javaReturn (originalImageArray)
            ) $ do
            newImageArray <- jpure ((jnewArray ((jlength originalImageArray)) javaNull))
            size <- jpure ((jlength newImageArray))
            originalImage <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                jset originalImage ((jindex originalImageArray (index)))
                image <- (ImageCreationUtil.createImageWH ((jio (ImageCreationUtil.getInstance))) (jio (Image.getWidth ((jget originalImage)))) (jio (Image.getHeight ((jget originalImage)))))
                Control.Monad.void (Graphics.drawImage ((jio (Image.getGraphics image))) (jget originalImage) 0 0 (jget Anchor.tOP_LEFT))
                jsetIndex newImageArray (index) (image)
            javaReturn (newImageArray)


handleImage :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> Int -> Image.Image -> IO (())
handleImage object_ a1 a2 a3 = jmethod object_ "handleImage" (\() -> (handleImage_impl (javaCast object_ :: ImageModifierUtil))) () a1 a2 a3

handleImage_super :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> Int -> Image.Image -> IO (())
handleImage_super object_ a1 a2 a3 = (handleImage_impl (javaCast object_ :: ImageModifierUtil)) a1 a2 a3

handleImage_impl :: ImageModifierUtil -> JavaArray (Image.Image) -> Int -> Image.Image -> IO (())
handleImage_impl this imageArray index image = do
        pure ()


reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: ImageModifierUtil))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: ImageModifierUtil))

reset_impl :: ImageModifierUtil -> IO (())
reset_impl this = do
        pure ()



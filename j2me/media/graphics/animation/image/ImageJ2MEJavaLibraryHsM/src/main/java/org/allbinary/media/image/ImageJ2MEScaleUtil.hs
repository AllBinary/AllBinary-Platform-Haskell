{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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
module ImageJ2MEScaleUtil where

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
import qualified Image -- javax.microedition.lcdui.Image

default (Int, Int64, Double)

data ImageJ2MEScaleUtil = ImageJ2MEScaleUtil
    { header_ :: JavaHeader
    }

instance JavaNull ImageJ2MEScaleUtil where
    javaNull = javaNullRecord "ImageJ2MEScaleUtil"

instance JavaEquals ImageJ2MEScaleUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageJ2MEScaleUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageJ2MEScaleUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageJ2MEScaleUtil"

instance_ :: ImageJ2MEScaleUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageJ2MEScaleUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = ImageJ2MEScaleUtil header_
    jregisterLevel header_ this
    jregisterMethod header_ "scaleArray" (\() -> scaleArray_impl this)
    jregisterMethod header_ "scale" (\() -> scale_impl this)
    pure this

initFields_ :: ImageJ2MEScaleUtil -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (ImageJ2MEScaleUtil)
getInstance = do
        jpure (ImageJ2MEScaleUtil.instance_)

new_ :: IO ImageJ2MEScaleUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageJ2MEScaleUtil -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
scaleArray :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> Int -> Int -> IO (JavaArray (Image.Image))
scaleArray object_ a1 a2 a3 = jmethod object_ "scaleArray" (\() -> (scaleArray_impl (javaCast object_ :: ImageJ2MEScaleUtil))) () a1 a2 a3

scaleArray_super :: (JavaObjectClass this_) => this_ -> JavaArray (Image.Image) -> Int -> Int -> IO (JavaArray (Image.Image))
scaleArray_super object_ a1 a2 a3 = (scaleArray_impl (javaCast object_ :: ImageJ2MEScaleUtil)) a1 a2 a3

scaleArray_impl :: ImageJ2MEScaleUtil -> JavaArray (Image.Image) -> Int -> Int -> IO (JavaArray (Image.Image))
scaleArray_impl this images width height = do
        scaledImages <- jpure ((jnewArray ((jlength images)) javaNull))
        index <- newIORef =<< jpure ((jlength images) :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            assignedValue <- (ImageJ2MEScaleUtil.scale this (jindex images ((jget index))) width height)
            jsetIndex scaledImages ((jget index)) (assignedValue)
        jpure (scaledImages)


-- throws Exception
scale :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> IO (Image.Image)
scale object_ a1 a2 a3 = jmethod object_ "scale" (\() -> (scale_impl (javaCast object_ :: ImageJ2MEScaleUtil))) () a1 a2 a3

scale_super :: (JavaObjectClass this_) => this_ -> Image.Image -> Int -> Int -> IO (Image.Image)
scale_super object_ a1 a2 a3 = (scale_impl (javaCast object_ :: ImageJ2MEScaleUtil)) a1 a2 a3

scale_impl :: ImageJ2MEScaleUtil -> Image.Image -> Int -> Int -> IO (Image.Image)
scale_impl this image width height = do
        sourceWidth <- (Image.getWidth image)
        sourceHeight <- (Image.getHeight image)
        originalData <- jpure ((jnewArray (((jio (Image.getWidth image)) * (jio (Image.getHeight image)))) 0 :: JavaArray (Int)))
        Control.Monad.void (Image.getRGB image originalData 0 (jio (Image.getWidth image)) 0 0 (jio (Image.getWidth image)) (jio (Image.getHeight image)))
        scaledData <- jpure ((jnewArray ((width * height)) 0 :: JavaArray (Int)))
        heightRatioFactor <- jpure ((((8 * sourceHeight)) `quot` height))
        widthRatioFactor <- jpure ((((8 * sourceWidth)) `quot` width))
        scaledIndex <- newIORef =<< jpure (((jlength scaledData) - 1) :: Int)
        dx <- newIORef =<< jpure (0 :: Int)
        dy <- newIORef =<< jpure (0 :: Int)
        index <- newIORef =<< jpure (height :: Int)
        fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
            jset dy (((((jget index) * heightRatioFactor)) `Data.Bits.shiftR` 3))
            index2 <- newIORef =<< jpure (width :: Int)
            fix $ \loop -> pure () >>= \() -> when ((jpreIncrement index2 (Prelude.subtract 1)) >= 0) $ javaIteration (do { loop }) $ do
                jset dx (((((jget index2) * widthRatioFactor)) `Data.Bits.shiftR` 3))
                jsetIndex scaledData ((jpostIncrement scaledIndex (Prelude.subtract 1))) ((jindex originalData ((((sourceWidth * (jget dy))) + (jget dx)))))
        scaledImage <- (Image.createRGBImage scaledData width height True)
        jpure (scaledImage)



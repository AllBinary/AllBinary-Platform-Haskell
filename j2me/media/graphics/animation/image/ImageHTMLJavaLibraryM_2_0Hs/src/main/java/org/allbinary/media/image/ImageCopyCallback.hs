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
module ImageCopyCallback where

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
import qualified ImageModifierUtil -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified Anchor -- org.allbinary.graphics.Anchor
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified PlaynImage -- org.microemu.device.playn.PlaynImage
import qualified ResourceCallbackStrings -- org.microemu.device.ResourceCallbackStrings
import qualified Callback -- playn.core.Callback
import qualified Canvas -- playn.core.Canvas
import qualified CoreImage -- playn.core.CoreImage
import qualified ImageImpl -- playn.core.ImageImpl
import qualified HTMLPlaynUtil -- playn.html.HTMLPlaynUtil

default (Int, Int64, Double)

-- implements Callback
data ImageCopyCallback = ImageCopyCallback
    { header_ :: JavaHeader
    , jouter :: IORef (ImageModifierUtil.ImageModifierUtil)
    , imageModifierUtil :: IORef (ImageModifierUtil.ImageModifierUtil)
    , imageArray :: IORef (JavaArray (Image.Image))
    , index :: IORef (Int)
    , image :: IORef (Image.Image)
    , image3 :: IORef (CoreImage.CoreImage)
    }

instance JavaNull ImageCopyCallback where
    javaNull = javaNullRecord "ImageCopyCallback"

instance JavaEquals ImageCopyCallback where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageCopyCallback where
    (==) = jrecordEquals

instance JavaObjectClass ImageCopyCallback where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageCopyCallback"

instance (a ~ (ImageModifierUtil.ImageModifierUtil)) => JavaFieldOf.JFieldOf "jouter" ImageCopyCallback a where
    jfieldOf object = object.jouter

instance (a ~ (ImageModifierUtil.ImageModifierUtil)) => JavaFieldOf.JFieldOf "imageModifierUtil" ImageCopyCallback a where
    jfieldOf object = object.imageModifierUtil

instance (a ~ (JavaArray (Image.Image))) => JavaFieldOf.JFieldOf "imageArray" ImageCopyCallback a where
    jfieldOf object = object.imageArray

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "index" ImageCopyCallback a where
    jfieldOf object = object.index

instance (a ~ (Image.Image)) => JavaFieldOf.JFieldOf "image" ImageCopyCallback a where
    jfieldOf object = object.image

instance (a ~ (CoreImage.CoreImage)) => JavaFieldOf.JFieldOf "image3" ImageCopyCallback a where
    jfieldOf object = object.image3

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageCopyCallback
newRecord_ = do
    header_ <- newJavaHeader
    jouter <- newIORef javaNull
    imageModifierUtil <- newIORef javaNull
    imageArray <- newIORef javaNull
    index <- newIORef 0
    image <- newIORef javaNull
    image3 <- newIORef javaNull
    let this = ImageCopyCallback header_ jouter imageModifierUtil imageArray index image image3
    jregisterLevel header_ this
    Callback.registerInterface_ header_
    jregisterMethod header_ "onSuccess" (\() -> onSuccess_impl this)
    jregisterMethod header_ "onFailure" (\() -> onFailure_impl this)
    pure this

initFields_ :: ImageCopyCallback -> IO ()
initFields_ this = do
    pure ()

new_6 :: ImageModifierUtil.ImageModifierUtil -> ImageModifierUtil.ImageModifierUtil -> JavaArray (Image.Image) -> Int -> Image.Image -> CoreImage.CoreImage -> IO ImageCopyCallback
new_6 jouter imageModifierUtil imageArray index image image3 = do
    this <- newRecord_
    init_6 this jouter imageModifierUtil imageArray index image image3
    pure this

init_6 :: ImageCopyCallback -> ImageModifierUtil.ImageModifierUtil -> ImageModifierUtil.ImageModifierUtil -> JavaArray (Image.Image) -> Int -> Image.Image -> CoreImage.CoreImage -> IO ()
init_6 this jouter imageModifierUtil imageArray index image image3 = do
        initFields_ this
        jset (this).jouter (jouter)
        jset (this).imageModifierUtil (imageModifierUtil)
        jset (this).imageArray (imageArray)
        jset (this).index (index)
        jset (this).image (image)
        jset (this).image3 (image3)
        pure ()


onSuccess :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
onSuccess object_ a1 = jmethod object_ "onSuccess" (\() -> (onSuccess_impl (javaCast object_ :: ImageCopyCallback))) () (jtoObject a1)

onSuccess_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
onSuccess_super object_ a1 = (onSuccess_impl (javaCast object_ :: ImageCopyCallback)) (jtoObject a1)

onSuccess_impl :: ImageCopyCallback -> JavaObject -> IO (())
onSuccess_impl this resourceObject_ = do
        let resource = jtoObject resourceObject_
        logUtil <- (LogUtil.getInstance)
        resourceCallbackStrings <- jpure ((jget ((jget (this).imageModifierUtil)).resourceCallbackStrings))
        Control.Monad.void (LogUtil.putF logUtil (javaToString (jget (resourceCallbackStrings).dONE) ++ (jio (Image.getName ((jget (this).image))))) this (jget (resourceCallbackStrings).hANDLE_IMAGE))
        Control.Monad.void (ImageModifierUtil.copy ((jget (this).imageModifierUtil)) (jget (this).imageArray) (jget (this).index) (jget (this).image) (jget (this).image3))
        pure ()


onFailure :: (JavaObjectClass this_) => this_ -> JavaException -> IO (())
onFailure object_ a1 = jmethod object_ "onFailure" (\() -> (onFailure_impl (javaCast object_ :: ImageCopyCallback))) () a1

onFailure_super :: (JavaObjectClass this_) => this_ -> JavaException -> IO (())
onFailure_super object_ a1 = (onFailure_impl (javaCast object_ :: ImageCopyCallback)) a1

onFailure_impl :: ImageCopyCallback -> JavaException -> IO (())
onFailure_impl this e = do
        logUtil <- (LogUtil.getInstance)
        resourceCallbackStrings <- jpure ((jget ((jget (this).imageModifierUtil)).resourceCallbackStrings))
        Control.Monad.void (LogUtil.put logUtil (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget ((jget (this).imageModifierUtil)).commonStrings)).eXCEPTION_LABEL)))) (jget (resourceCallbackStrings).eRROR)))) (jio (Image.getName ((jget (this).image))))))))) this (jget (resourceCallbackStrings).hANDLE_IMAGE) e)
        pure ()



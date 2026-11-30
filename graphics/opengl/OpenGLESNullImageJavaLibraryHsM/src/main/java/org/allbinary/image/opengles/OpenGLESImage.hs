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
-- package org.allbinary.image.opengles
module OpenGLESImage (module OpenGLESImage, module Image) where

import Image hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, set, set_super, set_impl, initTexture, initTexture_super, initTexture_impl, drawRegion, drawRegion_super, drawRegion_impl, draw, draw_super, draw_impl, getType, getType_super, getType_impl, nULL_OPENGL_IMAGE, texture2dList, commonStrings, textureFactory, openGLBitmap, openGLESImageProperties, imageProcessor, openGLESImageTranslate, tYPE)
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
import qualified OpenGLESImageProperties -- same package or java.lang
import qualified OpenGLESImageProcessor -- same package or java.lang
import qualified OpenGLESImageTranslate -- same package or java.lang
import qualified GL -- javax.microedition.khronos.opengles.GL
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified Image -- javax.microedition.lcdui.Image
import qualified NullImage -- javax.microedition.lcdui.NullImage
import qualified PlatformBitmapBase -- org.allbinary.platform.graphics.PlatformBitmapBase
import qualified PlatformBitmapBaseFactory -- org.allbinary.platform.graphics.PlatformBitmapBaseFactory
import qualified PlatformTextureBaseFactory -- org.allbinary.platform.opengles.PlatformTextureBaseFactory
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified OpenGLSurfaceChangedInterface

default (Int, Int64, Double)

-- implements OpenGLSurfaceChangedInterface
data OpenGLESImage = OpenGLESImage
    { header_ :: JavaHeader
    , base :: Image.Image
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , textureFactory :: IORef (PlatformTextureBaseFactory.PlatformTextureBaseFactory)
    , openGLBitmap :: IORef (PlatformBitmapBase.PlatformBitmapBase)
    , openGLESImageProperties :: IORef (OpenGLESImageProperties.OpenGLESImageProperties)
    , imageProcessor :: IORef (OpenGLESImageProcessor.OpenGLESImageProcessor)
    , openGLESImageTranslate :: IORef (OpenGLESImageTranslate.OpenGLESImageTranslate)
    }

instance JavaNull OpenGLESImage where
    javaNull = javaNullRecord "OpenGLESImage"

instance JavaEquals OpenGLESImage where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLESImage where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLESImage where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.opengles.OpenGLESImage"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Image.Image) a => JavaFieldOf.JFieldOf n OpenGLESImage a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" OpenGLESImage a where
    jfieldOf object = object.commonStrings

instance (a ~ (PlatformTextureBaseFactory.PlatformTextureBaseFactory)) => JavaFieldOf.JFieldOf "textureFactory" OpenGLESImage a where
    jfieldOf object = object.textureFactory

instance (a ~ (PlatformBitmapBase.PlatformBitmapBase)) => JavaFieldOf.JFieldOf "openGLBitmap" OpenGLESImage a where
    jfieldOf object = object.openGLBitmap

instance (a ~ (OpenGLESImageProperties.OpenGLESImageProperties)) => JavaFieldOf.JFieldOf "openGLESImageProperties" OpenGLESImage a where
    jfieldOf object = object.openGLESImageProperties

instance (a ~ (OpenGLESImageProcessor.OpenGLESImageProcessor)) => JavaFieldOf.JFieldOf "imageProcessor" OpenGLESImage a where
    jfieldOf object = object.imageProcessor

instance (a ~ (OpenGLESImageTranslate.OpenGLESImageTranslate)) => JavaFieldOf.JFieldOf "openGLESImageTranslate" OpenGLESImage a where
    jfieldOf object = object.openGLESImageTranslate

nULL_OPENGL_IMAGE :: OpenGLESImage
{-# NOINLINE nULL_OPENGL_IMAGE #-}
nULL_OPENGL_IMAGE = unsafePerformIO ((new_3 (NullImage.nULL_IMAGE) (PlatformBitmapBaseFactory.nULL_PLATFORM_BITMAP_BASE_FACTORY) (PlatformTextureBaseFactory.nULL_PLATFORM_TEXTURE_BASE_FACTORY)))

texture2dList :: BasicArrayList.BasicArrayList
{-# NOINLINE texture2dList #-}
texture2dList = unsafePerformIO ((fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_)))

tYPE :: Int
tYPE = 4

newRecord_ :: IO OpenGLESImage
newRecord_ = do
    base <- Image.newRecord_
    let header_ = base.header_
    commonStrings <- newIORef javaNull
    textureFactory <- newIORef javaNull
    openGLBitmap <- newIORef javaNull
    openGLESImageProperties <- newIORef javaNull
    imageProcessor <- newIORef javaNull
    openGLESImageTranslate <- newIORef javaNull
    let this = OpenGLESImage header_ base commonStrings textureFactory openGLBitmap openGLESImageProperties imageProcessor openGLESImageTranslate
    jregisterLevel header_ this
    OpenGLSurfaceChangedInterface.registerInterface_ header_
    jregisterMethod header_ "set" (\() -> set_impl this)
    jregisterMethod header_ "initTexture" (\() -> initTexture_impl this)
    jregisterMethod header_ "drawRegion" (\() -> drawRegion_impl this)
    jregisterMethod header_ "draw" (\() -> draw_impl this)
    jregisterMethod header_ "getType" (\() -> getType_impl this)
    pure this

initFields_ :: OpenGLESImage -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.openGLESImageProperties =<< (OpenGLESImageProperties.new_)
    jset this.imageProcessor =<< (OpenGLESImageProcessor.getInstance)
    jset this.openGLESImageTranslate =<< (OpenGLESImageTranslate.getInstance)
    pure ()

new_3 :: Image.Image -> PlatformBitmapBaseFactory.PlatformBitmapBaseFactory -> PlatformTextureBaseFactory.PlatformTextureBaseFactory -> IO OpenGLESImage
new_3 image bitmapFactory textureFactory = do
    this <- newRecord_
    init_3 this image bitmapFactory textureFactory
    pure this

init_3 :: OpenGLESImage -> Image.Image -> PlatformBitmapBaseFactory.PlatformBitmapBaseFactory -> PlatformTextureBaseFactory.PlatformTextureBaseFactory -> IO ()
init_3 this image bitmapFactory textureFactory = do
        Image.init_ this.base
        initFields_ this
        assignedValue <- (PlatformBitmapBaseFactory.createBitmap bitmapFactory image)
        jset (this).openGLBitmap (assignedValue)
        jset (this).textureFactory (textureFactory)
        pure ()


-- throws Exception
set :: (JavaObjectClass this_) => this_ -> GL.GL -> IO (())
set object_ a1 = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: OpenGLESImage))) () a1

set_super :: (JavaObjectClass this_) => this_ -> GL.GL -> IO (())
set_super object_ a1 = (set_impl (javaCast object_ :: OpenGLESImage)) a1

set_impl :: OpenGLESImage -> GL.GL -> IO (())
set_impl this gl = do
        javaThrow ((JavaException "Exception" (jget ((jget (this).commonStrings)).nOT_IMPLEMENTED)))
        pure ()


initTexture :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> IO (Bool)
initTexture object_ a1 = jmethod object_ "initTexture" (\() -> (initTexture_impl (javaCast object_ :: OpenGLESImage))) () a1

initTexture_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> IO (Bool)
initTexture_super object_ a1 = (initTexture_impl (javaCast object_ :: OpenGLESImage)) a1

initTexture_impl :: OpenGLESImage -> GL10.GL10 -> IO (Bool)
initTexture_impl this gl = do
        jpure (False)


drawRegion :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> Int -> Float -> Float -> Float -> Float -> Int -> Int -> Int -> IO (())
drawRegion object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "drawRegion" (\() -> (drawRegion_impl (javaCast object_ :: OpenGLESImage))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

drawRegion_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> Int -> Float -> Float -> Float -> Float -> Int -> Int -> Int -> IO (())
drawRegion_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (drawRegion_impl (javaCast object_ :: OpenGLESImage)) a1 a2 a3 a4 a5 a6 a7 a8 a9

drawRegion_impl :: OpenGLESImage -> GL10.GL10 -> Int -> Float -> Float -> Float -> Float -> Int -> Int -> Int -> IO (())
drawRegion_impl this gl viewHeight x_src y_src width height x y z = do
        pure ()


draw :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> Int -> Int -> Int -> IO (())
draw object_ a1 a2 a3 a4 = jmethod object_ "draw" (\() -> (draw_impl (javaCast object_ :: OpenGLESImage))) () a1 a2 a3 a4

draw_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> Int -> Int -> Int -> IO (())
draw_super object_ a1 a2 a3 a4 = (draw_impl (javaCast object_ :: OpenGLESImage)) a1 a2 a3 a4

draw_impl :: OpenGLESImage -> GL10.GL10 -> Int -> Int -> Int -> IO (())
draw_impl this gl x y z = do
        pure ()


getType :: (JavaObjectClass this_) => this_ -> IO (Int)
getType object_ = jmethod object_ "getType" (\() -> (getType_impl (javaCast object_ :: OpenGLESImage))) ()

getType_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getType_super object_ = (getType_impl (javaCast object_ :: OpenGLESImage))

getType_impl :: OpenGLESImage -> IO (Int)
getType_impl this = do
        jpure (OpenGLESImage.tYPE)



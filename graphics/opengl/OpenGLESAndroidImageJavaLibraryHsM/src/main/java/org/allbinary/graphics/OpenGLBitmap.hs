{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.graphics
module OpenGLBitmap (module OpenGLBitmap, module PlatformBitmapBase) where

import PlatformBitmapBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getPixels, getPixels_super, getPixels_impl, setPixels, setPixels_super, setPixels_impl, getWidth, getWidth_super, getWidth_impl, getHeight, getHeight_super, getHeight_impl, recycle, recycle_super, recycle_impl, bitmap)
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
import qualified Any -- same package or java.lang
import qualified Bitmap -- android.graphics.Bitmap
import qualified PlatformBitmapBase -- org.allbinary.platform.graphics.PlatformBitmapBase

default (Int, Int64, Double)

data OpenGLBitmap = OpenGLBitmap
    { header_ :: JavaHeader
    , base :: PlatformBitmapBase.PlatformBitmapBase
    , bitmap :: IORef (Bitmap.Bitmap)
    }

instance JavaNull OpenGLBitmap where
    javaNull = javaNullRecord "OpenGLBitmap"

instance JavaEquals OpenGLBitmap where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLBitmap where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLBitmap where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.OpenGLBitmap"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PlatformBitmapBase.PlatformBitmapBase) a => JavaFieldOf.JFieldOf n OpenGLBitmap a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Bitmap.Bitmap)) => JavaFieldOf.JFieldOf "bitmap" OpenGLBitmap a where
    jfieldOf object = object.bitmap

newRecord_ :: IO OpenGLBitmap
newRecord_ = do
    base <- PlatformBitmapBase.newRecord_
    let header_ = base.header_
    bitmap <- newIORef javaNull
    let this = OpenGLBitmap header_ base bitmap
    jregisterLevel header_ this
    jregisterMethod header_ "getPixels" (\() -> getPixels_impl this)
    jregisterMethod header_ "setPixels" (\() -> setPixels_impl this)
    jregisterMethod header_ "getWidth" (\() -> getWidth_impl this)
    jregisterMethod header_ "getHeight" (\() -> getHeight_impl this)
    jregisterMethod header_ "recycle" (\() -> recycle_impl this)
    pure this

initFields_ :: OpenGLBitmap -> IO ()
initFields_ this = do
    pure ()

new_1 :: (JavaObjectClass o1) => o1 -> IO OpenGLBitmap
new_1 bitmapObject_ = do
    this <- newRecord_
    init_1 this bitmapObject_
    pure this

init_1 :: (JavaObjectClass o1) => OpenGLBitmap -> o1 -> IO ()
init_1 this bitmapObject_ = do
        let bitmap = jtoObject bitmapObject_
        PlatformBitmapBase.init_ this.base
        initFields_ this
        jset (this).bitmap ((javaCast bitmap :: Bitmap.Bitmap))
        pure ()


getPixels :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
getPixels object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "getPixels" (\() -> (getPixels_impl (javaCast object_ :: OpenGLBitmap))) () a1 a2 a3 a4 a5 a6 a7

getPixels_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
getPixels_super object_ a1 a2 a3 a4 a5 a6 a7 = (getPixels_impl (javaCast object_ :: OpenGLBitmap)) a1 a2 a3 a4 a5 a6 a7

getPixels_impl :: OpenGLBitmap -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
getPixels_impl this pixels offset stride x y width height = do
        Control.Monad.void (Bitmap.getPixels ((jget (this).bitmap)) pixels offset stride x y width height)
        pure ()


setPixels :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
setPixels object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "setPixels" (\() -> (setPixels_impl (javaCast object_ :: OpenGLBitmap))) () a1 a2 a3 a4 a5 a6 a7

setPixels_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
setPixels_super object_ a1 a2 a3 a4 a5 a6 a7 = (setPixels_impl (javaCast object_ :: OpenGLBitmap)) a1 a2 a3 a4 a5 a6 a7

setPixels_impl :: OpenGLBitmap -> JavaArray (Int) -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
setPixels_impl this pixels offset stride x y width height = do
        Control.Monad.void (Bitmap.setPixels ((jget (this).bitmap)) pixels offset stride x y width height)
        pure ()


getWidth :: (JavaObjectClass this_) => this_ -> IO (Int)
getWidth object_ = jmethod object_ "getWidth" (\() -> (getWidth_impl (javaCast object_ :: OpenGLBitmap))) ()

getWidth_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getWidth_super object_ = (getWidth_impl (javaCast object_ :: OpenGLBitmap))

getWidth_impl :: OpenGLBitmap -> IO (Int)
getWidth_impl this = do
        (Bitmap.getWidth ((jget (this).bitmap)))


getHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
getHeight object_ = jmethod object_ "getHeight" (\() -> (getHeight_impl (javaCast object_ :: OpenGLBitmap))) ()

getHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getHeight_super object_ = (getHeight_impl (javaCast object_ :: OpenGLBitmap))

getHeight_impl :: OpenGLBitmap -> IO (Int)
getHeight_impl this = do
        (Bitmap.getHeight ((jget (this).bitmap)))


recycle :: (JavaObjectClass this_) => this_ -> IO (())
recycle object_ = jmethod object_ "recycle" (\() -> (recycle_impl (javaCast object_ :: OpenGLBitmap))) ()

recycle_super :: (JavaObjectClass this_) => this_ -> IO (())
recycle_super object_ = (recycle_impl (javaCast object_ :: OpenGLBitmap))

recycle_impl :: OpenGLBitmap -> IO (())
recycle_impl this = do
        Control.Monad.void (Bitmap.recycle ((jget (this).bitmap)))
        pure ()



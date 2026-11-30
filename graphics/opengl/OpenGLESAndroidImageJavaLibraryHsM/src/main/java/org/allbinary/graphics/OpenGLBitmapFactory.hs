{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.graphics
module OpenGLBitmapFactory (module OpenGLBitmapFactory, module PlatformBitmapBaseFactory) where

import PlatformBitmapBaseFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, createBitmap_j3, createBitmap_j3_super, createBitmap_j3_impl, createBitmap, decodeStream, decodeStream_super, decodeStream_impl, createBitmap_j1, createBitmap_j1_super, createBitmap_j1_impl, createBitmap, instance_, aRGB_8888)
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
import qualified OpenGLBitmapConfig -- same package or java.lang
import qualified OpenGLBitmap -- same package or java.lang
import qualified InputStream -- java.io.InputStream
import qualified Image -- javax.microedition.lcdui.Image
import qualified Bitmap -- android.graphics.Bitmap
import qualified BitmapFactory -- android.graphics.BitmapFactory
import qualified IOException -- java.io.IOException
import qualified PlatformBitmapBaseFactory -- org.allbinary.platform.graphics.PlatformBitmapBaseFactory
import qualified PlatformBitmapBase -- org.allbinary.platform.graphics.PlatformBitmapBase
import qualified AndroidImageInterface -- org.microemu.android.device.AndroidImageInterface

default (Int, Int64, Double)

data OpenGLBitmapFactory = OpenGLBitmapFactory
    { header_ :: JavaHeader
    , base :: PlatformBitmapBaseFactory.PlatformBitmapBaseFactory
    , aRGB_8888 :: IORef (OpenGLBitmapConfig.OpenGLBitmapConfig)
    }

instance JavaNull OpenGLBitmapFactory where
    javaNull = javaNullRecord "OpenGLBitmapFactory"

instance JavaEquals OpenGLBitmapFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLBitmapFactory where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLBitmapFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.OpenGLBitmapFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PlatformBitmapBaseFactory.PlatformBitmapBaseFactory) a => JavaFieldOf.JFieldOf n OpenGLBitmapFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (OpenGLBitmapConfig.OpenGLBitmapConfig)) => JavaFieldOf.JFieldOf "aRGB_8888" OpenGLBitmapFactory a where
    jfieldOf object = object.aRGB_8888

instance_ :: OpenGLBitmapFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO OpenGLBitmapFactory
newRecord_ = do
    base <- PlatformBitmapBaseFactory.newRecord_
    let header_ = base.header_
    aRGB_8888 <- newIORef javaNull
    let this = OpenGLBitmapFactory header_ base aRGB_8888
    jregisterLevel header_ this
    jregisterMethod header_ "createBitmap_3" (\() -> createBitmap_j3_impl this)
    jregisterMethod header_ "decodeStream" (\() -> decodeStream_impl this)
    jregisterMethod header_ "createBitmap_1" (\() -> createBitmap_j1_impl this)
    pure this

initFields_ :: OpenGLBitmapFactory -> IO ()
initFields_ this = do
    jset this.aRGB_8888 =<< (OpenGLBitmapConfig.new_1 (jget (Bitmap.config).aRGB_8888))
    pure ()

new_ :: IO OpenGLBitmapFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OpenGLBitmapFactory -> IO ()
init_ this = do
    PlatformBitmapBaseFactory.init_ this.base
    initFields_ this


getInstance :: IO (OpenGLBitmapFactory)
getInstance = do
        jpure (OpenGLBitmapFactory.instance_)


createBitmap_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> OpenGLBitmapConfig.OpenGLBitmapConfig -> IO (OpenGLBitmap.OpenGLBitmap)
createBitmap_j3 object_ a1 a2 a3 = jmethod object_ "createBitmap_3" (\() -> (createBitmap_j3_impl (javaCast object_ :: OpenGLBitmapFactory))) () a1 a2 a3

createBitmap_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> OpenGLBitmapConfig.OpenGLBitmapConfig -> IO (OpenGLBitmap.OpenGLBitmap)
createBitmap_j3_super object_ a1 a2 a3 = (createBitmap_j3_impl (javaCast object_ :: OpenGLBitmapFactory)) a1 a2 a3

createBitmap_j3_impl :: OpenGLBitmapFactory -> Int -> Int -> OpenGLBitmapConfig.OpenGLBitmapConfig -> IO (OpenGLBitmap.OpenGLBitmap)
createBitmap_j3_impl this width height config = do
        (OpenGLBitmap.new_1 (jio (Bitmap.createBitmap width height (jget (config).bitmapConfig))))


-- throws IOException
decodeStream :: (JavaObjectClass this_) => this_ -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
decodeStream object_ a1 = jmethod object_ "decodeStream" (\() -> (decodeStream_impl (javaCast object_ :: OpenGLBitmapFactory))) () a1

decodeStream_super :: (JavaObjectClass this_) => this_ -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
decodeStream_super object_ a1 = (decodeStream_impl (javaCast object_ :: OpenGLBitmapFactory)) a1

decodeStream_impl :: OpenGLBitmapFactory -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
decodeStream_impl this inputStream = do
        (OpenGLBitmap.new_1 (jio (BitmapFactory.decodeStream inputStream)))


createBitmap_j1 :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (PlatformBitmapBase.PlatformBitmapBase)
createBitmap_j1 object_ a1 = jmethod object_ "createBitmap_1" (\() -> (createBitmap_j1_impl (javaCast object_ :: OpenGLBitmapFactory))) () a1

createBitmap_j1_super :: (JavaObjectClass this_) => this_ -> Image.Image -> IO (PlatformBitmapBase.PlatformBitmapBase)
createBitmap_j1_super object_ a1 = (createBitmap_j1_impl (javaCast object_ :: OpenGLBitmapFactory)) a1

createBitmap_j1_impl :: OpenGLBitmapFactory -> Image.Image -> IO (PlatformBitmapBase.PlatformBitmapBase)
createBitmap_j1_impl this image = do
        (fmap (\value_ -> javaCast value_ :: PlatformBitmapBase.PlatformBitmapBase) (OpenGLBitmap.new_1 (jio (AndroidImageInterface.getBitmap (((javaCast image :: AndroidImageInterface.AndroidImageInterface)))))))

-- The Java overloads of createBitmap by their parameter count
class JArity_OpenGLBitmapFactory_createBitmap f_ where
    createBitmap :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (OpenGLBitmapConfig.OpenGLBitmapConfig), r_ ~ (OpenGLBitmap.OpenGLBitmap)) => JArity_OpenGLBitmapFactory_createBitmap (this_ -> a1 -> a2 -> a3 -> IO r_) where
    createBitmap = createBitmap_j3
instance (JavaObjectClass this_, a1 ~ (Image.Image), r_ ~ (PlatformBitmapBase.PlatformBitmapBase)) => JArity_OpenGLBitmapFactory_createBitmap (this_ -> a1 -> IO r_) where
    createBitmap = createBitmap_j1



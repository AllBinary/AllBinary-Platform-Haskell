{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
module OpenGLImageUtilBase where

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
import qualified IOException -- java.io.IOException
import qualified InputStream -- java.io.InputStream
import qualified OpenGLBitmap -- org.allbinary.graphics.OpenGLBitmap
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor

default (Int, Int64, Double)

data OpenGLImageUtilBase = OpenGLImageUtilBase
    { header_ :: JavaHeader
    }

instance JavaNull OpenGLImageUtilBase where
    javaNull = javaNullRecord "OpenGLImageUtilBase"

instance JavaEquals OpenGLImageUtilBase where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLImageUtilBase where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLImageUtilBase where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.opengles.OpenGLImageUtilBase"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO OpenGLImageUtilBase
newRecord_ = do
    header_ <- newJavaHeader
    let this = OpenGLImageUtilBase header_
    jregisterLevel header_ this
    jregisterMethod header_ "paint" (\() -> paint_j3_impl this)
    jregisterMethod header_ "paint_4" (\() -> paint_j4_impl this)
    jregisterMethod header_ "createImage" (\() -> createImage_impl this)
    jregisterMethod header_ "createImageFromInputStream" (\() -> createImageFromInputStream_impl this)
    pure this

initFields_ :: OpenGLImageUtilBase -> IO ()
initFields_ this = do
    pure ()

new_ :: IO OpenGLImageUtilBase
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OpenGLImageUtilBase -> IO ()
init_ this = do
    initFields_ this


paint_j3 :: (JavaObjectClass this_) => this_ -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j3 object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_j3_impl (javaCast object_ :: OpenGLImageUtilBase))) () a1 a2 a3

paint_j3_super :: (JavaObjectClass this_) => this_ -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j3_super object_ a1 a2 a3 = (paint_j3_impl (javaCast object_ :: OpenGLImageUtilBase)) a1 a2 a3

paint_j3_impl :: OpenGLImageUtilBase -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j3_impl this alphaBitmap originalBitmap index = do
        javaThrow ((JavaException "RuntimeException" ""))


paint_j4 :: (JavaObjectClass this_) => this_ -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> BasicColor.BasicColor -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j4 object_ a1 a2 a3 a4 = jmethod object_ "paint_4" (\() -> (paint_j4_impl (javaCast object_ :: OpenGLImageUtilBase))) () a1 a2 a3 a4

paint_j4_super :: (JavaObjectClass this_) => this_ -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> BasicColor.BasicColor -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j4_super object_ a1 a2 a3 a4 = (paint_j4_impl (javaCast object_ :: OpenGLImageUtilBase)) a1 a2 a3 a4

paint_j4_impl :: OpenGLImageUtilBase -> OpenGLBitmap.OpenGLBitmap -> OpenGLBitmap.OpenGLBitmap -> Int -> BasicColor.BasicColor -> IO (OpenGLBitmap.OpenGLBitmap)
paint_j4_impl this colorBitmap originalBitmap alpha basicColor = do
        javaThrow ((JavaException "RuntimeException" ""))

-- The Java overloads of paint by their parameter count
class JArity_OpenGLImageUtilBase_paint f_ where
    paint :: f_
instance (JavaObjectClass this_, a1 ~ (OpenGLBitmap.OpenGLBitmap), a2 ~ (OpenGLBitmap.OpenGLBitmap), a3 ~ (Int), r_ ~ (OpenGLBitmap.OpenGLBitmap)) => JArity_OpenGLImageUtilBase_paint (this_ -> a1 -> a2 -> a3 -> IO r_) where
    paint = paint_j3
instance (JavaObjectClass this_, a1 ~ (OpenGLBitmap.OpenGLBitmap), a2 ~ (OpenGLBitmap.OpenGLBitmap), a3 ~ (Int), a4 ~ (BasicColor.BasicColor), r_ ~ (OpenGLBitmap.OpenGLBitmap)) => JArity_OpenGLImageUtilBase_paint (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    paint = paint_j4


-- throws IOException
createImage :: (JavaObjectClass this_) => this_ -> String -> IO (OpenGLBitmap.OpenGLBitmap)
createImage object_ a1 = jmethod object_ "createImage" (\() -> (createImage_impl (javaCast object_ :: OpenGLImageUtilBase))) () a1

createImage_super :: (JavaObjectClass this_) => this_ -> String -> IO (OpenGLBitmap.OpenGLBitmap)
createImage_super object_ a1 = (createImage_impl (javaCast object_ :: OpenGLImageUtilBase)) a1

createImage_impl :: OpenGLImageUtilBase -> String -> IO (OpenGLBitmap.OpenGLBitmap)
createImage_impl this name = do
        javaThrow ((JavaException "RuntimeException" ""))


-- throws IOException
createImageFromInputStream :: (JavaObjectClass this_) => this_ -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
createImageFromInputStream object_ a1 = jmethod object_ "createImageFromInputStream" (\() -> (createImageFromInputStream_impl (javaCast object_ :: OpenGLImageUtilBase))) () a1

createImageFromInputStream_super :: (JavaObjectClass this_) => this_ -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
createImageFromInputStream_super object_ a1 = (createImageFromInputStream_impl (javaCast object_ :: OpenGLImageUtilBase)) a1

createImageFromInputStream_impl :: OpenGLImageUtilBase -> InputStream.InputStream -> IO (OpenGLBitmap.OpenGLBitmap)
createImageFromInputStream_impl this inputStream = do
        javaThrow ((JavaException "RuntimeException" ""))



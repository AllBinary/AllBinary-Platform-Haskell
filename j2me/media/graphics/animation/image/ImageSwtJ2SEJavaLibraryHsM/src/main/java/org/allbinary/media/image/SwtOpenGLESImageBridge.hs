{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.image
module SwtOpenGLESImageBridge where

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
import qualified PlatformBitmapBase -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified OpenGLUtil -- org.allbinary.graphics.opengles.OpenGLUtil
import qualified OpenGLESImage -- org.allbinary.image.opengles.OpenGLESImage
import qualified OpenGLESImageExclusionUtil -- org.allbinary.image.opengles.OpenGLESImageExclusionUtil

default (Int, Int64, Double)

data SwtOpenGLESImageBridge = SwtOpenGLESImageBridge
    { header_ :: JavaHeader
    }

instance JavaNull SwtOpenGLESImageBridge where
    javaNull = javaNullRecord "SwtOpenGLESImageBridge"

instance JavaEquals SwtOpenGLESImageBridge where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SwtOpenGLESImageBridge where
    (==) = jrecordEquals

instance JavaObjectClass SwtOpenGLESImageBridge where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.SwtOpenGLESImageBridge"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO SwtOpenGLESImageBridge
newRecord_ = do
    header_ <- newJavaHeader
    let this = SwtOpenGLESImageBridge header_
    jregisterLevel header_ this
    pure this

initFields_ :: SwtOpenGLESImageBridge -> IO ()
initFields_ this = do
    pure ()

new_ :: IO SwtOpenGLESImageBridge
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: SwtOpenGLESImageBridge -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


addImage :: OpenGLUtil.OpenGLUtil -> Image.Image -> IO (Image.Image)
addImage util image = do
        (OpenGLUtil.addImage util image)


isCustomScaling :: OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil -> Image.Image -> IO (Bool)
isCustomScaling util image = do
        (OpenGLESImageExclusionUtil.isCustomScaling util image)


getOpenGLESImage :: Image.Image -> IO (OpenGLESImage.OpenGLESImage)
getOpenGLESImage image = do
        jpure ((javaCast image :: OpenGLESImage.OpenGLESImage))


getBitmapImage :: OpenGLESImage.OpenGLESImage -> IO (Image.Image)
getBitmapImage image = do
        (PlatformBitmapBase.getImage ((jget (image).openGLBitmap)))


asImage :: OpenGLESImage.OpenGLESImage -> IO (Image.Image)
asImage image = do
        jpure ((javaCast image :: Image.Image))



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
module ImageUtil where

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
import qualified Shell -- same package or java.lang
import qualified EclipseRectangle -- same package or java.lang
import qualified EclipseControl -- same package or java.lang
import qualified Widget -- same package or java.lang
import qualified TypedEvent -- same package or java.lang
import qualified Decorations -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified Displayable -- same package or java.lang
import qualified SWT -- org.eclipse.swt.SWT
import qualified EclipseCanvas -- org.eclipse.swt.widgets.EclipseCanvas
import qualified Composite -- org.eclipse.swt.widgets.Composite
import qualified GC -- org.eclipse.swt.graphics.GC
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified EclipsePaintEvent -- org.eclipse.swt.events.EclipsePaintEvent
import qualified PaintListener -- org.eclipse.swt.events.PaintListener
import qualified Transform -- org.eclipse.swt.graphics.Transform
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified BareMain -- org.microemu.app.BareMain
import qualified EclipseImage -- org.eclipse.swt.graphics.EclipseImage

default (Int, Int64, Double)

data ImageUtil = ImageUtil
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , commonSeps :: IORef (CommonSeps.CommonSeps)
    , iIOIMAGE_POOL_NAME :: IORef (String)
    , cREATE_BUFFERED_IMAGE :: IORef (String)
    }

instance JavaNull ImageUtil where
    javaNull = javaNullRecord "ImageUtil"

instance JavaEquals ImageUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageUtil"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageUtil a where
    jfieldOf object = object.commonStrings

instance (a ~ (CommonSeps.CommonSeps)) => JavaFieldOf.JFieldOf "commonSeps" ImageUtil a where
    jfieldOf object = object.commonSeps

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iIOIMAGE_POOL_NAME" ImageUtil a where
    jfieldOf object = object.iIOIMAGE_POOL_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cREATE_BUFFERED_IMAGE" ImageUtil a where
    jfieldOf object = object.cREATE_BUFFERED_IMAGE

instance_ :: ImageUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO ImageUtil
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    commonSeps <- newIORef javaNull
    iIOIMAGE_POOL_NAME <- newIORef ""
    cREATE_BUFFERED_IMAGE <- newIORef ""
    let this = ImageUtil header_ logUtil commonStrings commonSeps iIOIMAGE_POOL_NAME cREATE_BUFFERED_IMAGE
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "createBufferedImage" (\() -> createBufferedImage_impl this)
    jregisterMethod header_ "createBufferedImage2" (\() -> createBufferedImage2_impl this)
    jregisterMethod header_ "createBufferedImage3" (\() -> createBufferedImage3_impl this)
    jregisterMethod header_ "createBufferedImage4" (\() -> createBufferedImage4_impl this)
    jregisterMethod header_ "createBufferedImage5" (\() -> createBufferedImage5_impl this)
    jregisterMethod header_ "createBufferedImage6" (\() -> createBufferedImage6_impl this)
    jregisterMethod header_ "drawTransformedImage" (\() -> drawTransformedImage_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: ImageUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.commonSeps =<< (CommonSeps.getInstance)
    jset this.iIOIMAGE_POOL_NAME ("IIOIMAGE_POOL_NAME")
    jset this.cREATE_BUFFERED_IMAGE ("createBufferedImage")
    pure ()


getInstance :: IO (ImageUtil)
getInstance = do
        jpure (ImageUtil.instance_)

new_ :: IO ImageUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageUtil -> IO ()
init_ this = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


create :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (EclipseImage.EclipseImage)
create object_ a1 a2 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: ImageUtil))) () a1 a2

create_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (EclipseImage.EclipseImage)
create_super object_ a1 a2 = (create_impl (javaCast object_ :: ImageUtil)) a1 a2

create_impl :: ImageUtil -> Int -> Int -> IO (EclipseImage.EclipseImage)
create_impl this width height = do
        display <- (Shell.getDisplay ((jget BareMain.shell)))
        (EclipseImage.new_3 (javaCast display) width height)


-- throws Exception
createBufferedImage :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage object_ a1 a2 a3 = jmethod object_ "createBufferedImage" (\() -> (createBufferedImage_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3

createBufferedImage_super :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage_super object_ a1 a2 a3 = (createBufferedImage_impl (javaCast object_ :: ImageUtil)) a1 a2 a3

createBufferedImage_impl :: ImageUtil -> JavaArray (EclipseImage.EclipseImage) -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage_impl this bufferedImageArray percent scale = do
        size <- jpure ((jlength bufferedImageArray))
        scaledBufferedImageArray <- jpure ((jnewArray (size) javaNull))
        bufferedImage <- newIORef =<< jpure (javaNull)
        imageData <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset bufferedImage ((jindex bufferedImageArray (index)))
            assignedValue <- (EclipseImage.getImageData ((jget bufferedImage)))
            jset imageData (assignedValue)
            newWidth <- jpure (((((jget ((jget imageData)).width) * percent) `quot` 100)))
            newHeight <- jpure (((((jget ((jget imageData)).height) * percent) `quot` 100)))
            assignedValue <- (ImageUtil.createBufferedImage5 this (jget bufferedImage) newWidth newHeight scale)
            jsetIndex scaledBufferedImageArray (index) (assignedValue)
        jpure (scaledBufferedImageArray)


-- throws Exception
createBufferedImage2 :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Float -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage2 object_ a1 a2 a3 = jmethod object_ "createBufferedImage2" (\() -> (createBufferedImage2_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3

createBufferedImage2_super :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Float -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage2_super object_ a1 a2 a3 = (createBufferedImage2_impl (javaCast object_ :: ImageUtil)) a1 a2 a3

createBufferedImage2_impl :: ImageUtil -> JavaArray (EclipseImage.EclipseImage) -> Float -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage2_impl this bufferedImageArray percent scale = do
        size <- jpure ((jlength bufferedImageArray))
        scaledBufferedImageArray <- jpure ((jnewArray (size) javaNull))
        bufferedImage <- newIORef =<< jpure (javaNull)
        imageData <- newIORef =<< jpure (javaNull)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset bufferedImage ((jindex bufferedImageArray (index)))
            assignedValue <- (EclipseImage.getImageData ((jget bufferedImage)))
            jset imageData (assignedValue)
            newWidth <- jpure ((Prelude.truncate (((Prelude.fromIntegral (jget ((jget imageData)).width)) * percent))))
            newHeight <- jpure ((Prelude.truncate (((Prelude.fromIntegral (jget ((jget imageData)).height)) * percent))))
            assignedValue <- (ImageUtil.createBufferedImage5 this (jget bufferedImage) newWidth newHeight scale)
            jsetIndex scaledBufferedImageArray (index) (assignedValue)
        jpure (scaledBufferedImageArray)


-- throws Exception
createBufferedImage3 :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Int -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage3 object_ a1 a2 a3 a4 = jmethod object_ "createBufferedImage3" (\() -> (createBufferedImage3_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3 a4

createBufferedImage3_super :: (JavaObjectClass this_) => this_ -> JavaArray (EclipseImage.EclipseImage) -> Int -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage3_super object_ a1 a2 a3 a4 = (createBufferedImage3_impl (javaCast object_ :: ImageUtil)) a1 a2 a3 a4

createBufferedImage3_impl :: ImageUtil -> JavaArray (EclipseImage.EclipseImage) -> Int -> Int -> Bool -> IO (JavaArray (EclipseImage.EclipseImage))
createBufferedImage3_impl this bufferedImageArray width height scale = do
        size <- jpure ((jlength bufferedImageArray))
        scaledBufferedImageArray <- jpure ((jnewArray (size) javaNull))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            assignedValue <- (ImageUtil.createBufferedImage5 this (jindex bufferedImageArray (index)) width height scale)
            jsetIndex scaledBufferedImageArray (index) (assignedValue)
        jpure (scaledBufferedImageArray)


-- throws Exception
createBufferedImage4 :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> IO (EclipseImage.EclipseImage)
createBufferedImage4 object_ a1 a2 a3 = jmethod object_ "createBufferedImage4" (\() -> (createBufferedImage4_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3

createBufferedImage4_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> IO (EclipseImage.EclipseImage)
createBufferedImage4_super object_ a1 a2 a3 = (createBufferedImage4_impl (javaCast object_ :: ImageUtil)) a1 a2 a3

createBufferedImage4_impl :: ImageUtil -> EclipseImage.EclipseImage -> Int -> Int -> IO (EclipseImage.EclipseImage)
createBufferedImage4_impl this bufferedImage newWidth newHeight = do
        (ImageUtil.createBufferedImage5 this bufferedImage newWidth newHeight True)


-- throws Exception
createBufferedImage5 :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage5 object_ a1 a2 a3 a4 = jmethod object_ "createBufferedImage5" (\() -> (createBufferedImage5_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3 a4

createBufferedImage5_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage5_super object_ a1 a2 a3 a4 = (createBufferedImage5_impl (javaCast object_ :: ImageUtil)) a1 a2 a3 a4

createBufferedImage5_impl :: ImageUtil -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage5_impl this bufferedImage newWidth newHeight scale = do
        (ImageUtil.createBufferedImage6 this bufferedImage newWidth newHeight scale False)


-- throws Exception
createBufferedImage6 :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage6 object_ a1 a2 a3 a4 a5 = jmethod object_ "createBufferedImage6" (\() -> (createBufferedImage6_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3 a4 a5

createBufferedImage6_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage6_super object_ a1 a2 a3 a4 a5 = (createBufferedImage6_impl (javaCast object_ :: ImageUtil)) a1 a2 a3 a4 a5

createBufferedImage6_impl :: ImageUtil -> EclipseImage.EclipseImage -> Int -> Int -> Bool -> Bool -> IO (EclipseImage.EclipseImage)
createBufferedImage6_impl this bufferedImage newWidth newHeight scale allowTranslate = do
        imageData <- (EclipseImage.getImageData bufferedImage)
        width <- jpure ((Prelude.fromIntegral (jget (imageData).width)))
        height <- jpure ((Prelude.fromIntegral (jget (imageData).height)))
        d_newWidth <- jpure ((Prelude.fromIntegral newWidth))
        d_newHeight <- jpure ((Prelude.fromIntegral newHeight))
        widthRatio <- jpure ((d_newWidth / width))
        heightRatio <- jpure ((d_newHeight / height))
        ratioX <- newIORef =<< jpure (1.0 :: Float)
        ratioY <- newIORef =<< jpure (1.0 :: Float)
        when scale $ do
            jset ratioX (widthRatio)
            jset ratioY (heightRatio)
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendint ((jio (StringMaker.append ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.appendfloat ((jio (StringMaker.new_))) width))) (jget ((jget (this).commonSeps)).fORWARD_SLASH)))) height))) (jget ((jget (this).commonSeps)).cOLON)))) newWidth))) (jget ((jget (this).commonSeps)).fORWARD_SLASH)))) newHeight))) (jget ((jget (this).commonSeps)).cOLON)))) widthRatio))) (jget ((jget (this).commonSeps)).fORWARD_SLASH)))) heightRatio))))) this (jget (this).cREATE_BUFFERED_IMAGE))
        dx <- newIORef =<< jpure (0.0 :: Float)
        dy <- newIORef =<< jpure (0.0 :: Float)
        when ((Prelude.not scale) && allowTranslate) $ do
            jset dx (((((Prelude.fromIntegral newWidth) - width)) / 2.0))
            jset dy (((((Prelude.fromIntegral newHeight) - height)) / 2.0))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.appendfloat ((jio (StringMaker.append ((jio (StringMaker.new_))) "Translate dx: "))) (jget dx)))) " dy: "))) (jget dy)))))) this (jget (this).cREATE_BUFFERED_IMAGE))
        newBufferedImage <- (EclipseImage.new_3 (javaCast (jio (Shell.getDisplay ((jget BareMain.shell))))) newWidth newHeight)
        gc <- (GC.new_1 (javaCast newBufferedImage))
        affineTransform <- (Transform.new_1 (jio (GC.getDevice gc)))
        Control.Monad.void (Transform.scale affineTransform (jget ratioX) (jget ratioY))
        Control.Monad.void (Transform.translate affineTransform (jget dx) (jget dy))
        Control.Monad.void (GC.setTransform gc affineTransform)
        Control.Monad.void (GC.setAntialias gc (SWT.oN))
        Control.Monad.void (GC.setInterpolation gc (SWT.hIGH))
        Control.Monad.void (GC.drawImage_j9 gc bufferedImage 0 0 (jget ((jio (EclipseImage.getBounds bufferedImage))).width) (jget ((jio (EclipseImage.getBounds bufferedImage))).height) 0 0 newWidth newHeight)
        Control.Monad.void (GC.dispose gc)
        jpure (newBufferedImage)


drawTransformedImage :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Composite.Composite -> Int -> Int -> Int -> Int -> IO (EclipseCanvas.EclipseCanvas)
drawTransformedImage object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "drawTransformedImage" (\() -> (drawTransformedImage_impl (javaCast object_ :: ImageUtil))) () a1 a2 a3 a4 a5 a6

drawTransformedImage_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> Composite.Composite -> Int -> Int -> Int -> Int -> IO (EclipseCanvas.EclipseCanvas)
drawTransformedImage_super object_ a1 a2 a3 a4 a5 a6 = (drawTransformedImage_impl (javaCast object_ :: ImageUtil)) a1 a2 a3 a4 a5 a6

drawTransformedImage_impl :: ImageUtil -> EclipseImage.EclipseImage -> Composite.Composite -> Int -> Int -> Int -> Int -> IO (EclipseCanvas.EclipseCanvas)
drawTransformedImage_impl this image parent dx dy width height = do
        imageCanvas <- (EclipseCanvas.new_2 parent (SWT.nONE))
        Control.Monad.void (EclipseCanvas.addPaintListener imageCanvas (jio (jnewInterfaceObject PaintListener.registerInterface_ PaintListener.fromHeader_ >>= anonymousImageUtil0_ this image dx dy width height)))
        jpure (imageCanvas)


toString :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> IO (String)
toString object_ a1 = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: ImageUtil))) () a1

toString_super :: (JavaObjectClass this_) => this_ -> EclipseImage.EclipseImage -> IO (String)
toString_super object_ a1 = (toString_impl (javaCast object_ :: ImageUtil)) a1

toString_impl :: ImageUtil -> EclipseImage.EclipseImage -> IO (String)
toString_impl this bufferedImage = do
        commonLabels <- (CommonLabels.getInstance)
        stringBuffer <- (StringMaker.new_)
        imageData <- (EclipseImage.getImageData bufferedImage)
        Control.Monad.void (StringMaker.append stringBuffer " org.eclipse.swt.graphics.Image: ")
        Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).wIDTH_LABEL))
        Control.Monad.void (StringMaker.appendint stringBuffer (jget (imageData).width))
        Control.Monad.void (StringMaker.append stringBuffer (jget (commonLabels).hEIGHT_LABEL))
        Control.Monad.void (StringMaker.appendint stringBuffer (jget (imageData).height))
        Control.Monad.void (StringMaker.append stringBuffer " Type: ")
        Control.Monad.void (StringMaker.appendint stringBuffer (jget (imageData).type_))
        (StringMaker.toString stringBuffer)


-- Java anonymous class new PaintListener() {...}
anonymousImageUtil0_ (this :: ImageUtil) (image :: EclipseImage.EclipseImage) (dx :: Int) (dy :: Int) (width :: Int) (height :: Int) (anonymous_ :: PaintListener.PaintListener) = do
    jregisterMethod (jheaderOf anonymous_) "paintControl" (\() -> anonymousImageUtil0_paintControl this image dx dy width height anonymous_)
    pure anonymous_

anonymousImageUtil0_paintControl (this :: ImageUtil) (image :: EclipseImage.EclipseImage) (dx :: Int) (dy :: Int) (width :: Int) (height :: Int) (anonymous_ :: PaintListener.PaintListener) (event :: EclipsePaintEvent.EclipsePaintEvent) = ( do
                gc <- jpure ((jget (event).gc))
                affineTransform <- (Transform.new_1 (jio (GC.getDevice gc)))
                Control.Monad.void (Transform.translate affineTransform (Prelude.fromIntegral dx) (Prelude.fromIntegral dy))
                Control.Monad.void (GC.setAntialias gc (SWT.oN))
                Control.Monad.void (GC.setInterpolation gc (SWT.hIGH))
                Control.Monad.void (GC.drawImage_j9 gc image 0 0 (jget ((jio (EclipseImage.getBounds image))).width) (jget ((jio (EclipseImage.getBounds image))).height) 0 0 width height)
                pure ()
 ) :: IO (())


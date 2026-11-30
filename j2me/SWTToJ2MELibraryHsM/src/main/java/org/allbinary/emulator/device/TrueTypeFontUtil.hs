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
-- package org.allbinary.emulator.device
module TrueTypeFontUtil (module TrueTypeFontUtil, module TrueTypeFontUtilBase) where

import TrueTypeFontUtilBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, getFontBitmapGL, getFontBitmapGL_super, getFontBitmapGL_impl, saveFontAtlasAsFile, saveFontAtlasAsFile_super, saveFontAtlasAsFile_impl, getFontBitmap, getFontBitmap_super, getFontBitmap_impl, getFontWidths, getFontWidths_super, getFontWidths_impl, instance_, preResourceImageUtil, widthFloatArray, fontImage, widthScale)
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
import qualified GPoint -- same package or java.lang
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified SWT -- org.eclipse.swt.SWT
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified ImageLoader -- org.eclipse.swt.graphics.ImageLoader
import qualified PaletteData -- org.eclipse.swt.graphics.PaletteData
import qualified AvianUtil -- org.allbinary.AvianUtil
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified BasicColorFactory -- org.allbinary.graphics.color.BasicColorFactory
import qualified CanvasStrings -- org.allbinary.graphics.displayable.CanvasStrings
import qualified OpenGLCapabilities -- org.allbinary.graphics.opengles.OpenGLCapabilities
import qualified PreResourceImageUtil -- org.allbinary.image.PreResourceImageUtil
import qualified OpenGLESImage -- org.allbinary.image.opengles.OpenGLESImage
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified TrueTypeFontUtilBase

default (Int, Int64, Double)

data TrueTypeFontUtil = TrueTypeFontUtil
    { header_ :: JavaHeader
    , base :: TrueTypeFontUtilBase.TrueTypeFontUtilBase
    , preResourceImageUtil :: IORef (PreResourceImageUtil.PreResourceImageUtil)
    , widthFloatArray :: IORef (JavaArray (Float))
    , fontImage :: IORef (OpenGLESImage.OpenGLESImage)
    , widthScale :: IORef (Float)
    }

instance JavaNull TrueTypeFontUtil where
    javaNull = javaNullRecord "TrueTypeFontUtil"

instance JavaEquals TrueTypeFontUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TrueTypeFontUtil where
    (==) = jrecordEquals

instance JavaObjectClass TrueTypeFontUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.emulator.device.TrueTypeFontUtil"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TrueTypeFontUtilBase.TrueTypeFontUtilBase) a => JavaFieldOf.JFieldOf n TrueTypeFontUtil a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (PreResourceImageUtil.PreResourceImageUtil)) => JavaFieldOf.JFieldOf "preResourceImageUtil" TrueTypeFontUtil a where
    jfieldOf object = object.preResourceImageUtil

instance (a ~ (JavaArray (Float))) => JavaFieldOf.JFieldOf "widthFloatArray" TrueTypeFontUtil a where
    jfieldOf object = object.widthFloatArray

instance (a ~ (OpenGLESImage.OpenGLESImage)) => JavaFieldOf.JFieldOf "fontImage" TrueTypeFontUtil a where
    jfieldOf object = object.fontImage

instance (a ~ (Float)) => JavaFieldOf.JFieldOf "widthScale" TrueTypeFontUtil a where
    jfieldOf object = object.widthScale

instance_ :: TrueTypeFontUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO TrueTypeFontUtil
newRecord_ = do
    base <- TrueTypeFontUtilBase.newRecord_
    let header_ = base.header_
    preResourceImageUtil <- newIORef javaNull
    widthFloatArray <- newIORef javaNull
    fontImage <- newIORef javaNull
    widthScale <- newIORef 0.0
    let this = TrueTypeFontUtil header_ base preResourceImageUtil widthFloatArray fontImage widthScale
    jregisterLevel header_ this
    jregisterMethod header_ "getFontBitmapGL" (\() -> getFontBitmapGL_impl this)
    jregisterMethod header_ "saveFontAtlasAsFile" (\() -> saveFontAtlasAsFile_impl this)
    jregisterMethod header_ "getFontBitmap" (\() -> getFontBitmap_impl this)
    jregisterMethod header_ "getFontWidths" (\() -> getFontWidths_impl this)
    pure this

initFields_ :: TrueTypeFontUtil -> IO ()
initFields_ this = do
    jset this.preResourceImageUtil =<< (PreResourceImageUtil.getInstance)
    jset this.fontImage (OpenGLESImage.nULL_OPENGL_IMAGE)
    pure ()


getInstance :: IO (TrueTypeFontUtil)
getInstance = do
        jpure (TrueTypeFontUtil.instance_)

new_ :: IO TrueTypeFontUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TrueTypeFontUtil -> IO ()
init_ this = do
        TrueTypeFontUtilBase.init_1 this.base (2)
        initFields_ this
        pure () -- super(...) is in the record above
        if (jio (AvianUtil.isAvian)) then do
            jset (this).widthFloatArray ((jarrayFromList [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0] :: JavaArray Float))
        else do
            jset (this).widthFloatArray ((jarrayFromList [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0] :: JavaArray Float))
        jset (this).widthScale ((if (((jget (JavaFieldOf.jfieldOf @"scale" (this))) == 2)) then 1.2 else 1.0))
        pure ()


getFontBitmapGL :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL object_ a1 a2 a3 a4 = jmethod object_ "getFontBitmapGL" (\() -> (getFontBitmapGL_impl (javaCast object_ :: TrueTypeFontUtil))) () a1 a2 a3 a4

getFontBitmapGL_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL_super object_ a1 a2 a3 a4 = (getFontBitmapGL_impl (javaCast object_ :: TrueTypeFontUtil)) a1 a2 a3 a4

getFontBitmapGL_impl :: TrueTypeFontUtil -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL_impl this gl filename cellSize basicColor = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (PreLogUtil.putOE (jget (commonStrings).eXCEPTION) this (jget (commonStrings).eXCEPTION) e)
            javaThrow ((JavaException "RuntimeException" ""))
            ) $ do
            if ((jget (this).fontImage) == OpenGLESImage.nULL_OPENGL_IMAGE) then do
                canvasStrings <- (CanvasStrings.getInstance)
                openGLCapabilities <- (OpenGLCapabilities.getInstance)
                if ((jio (OpenGLCapabilities.isTextureSizeValid openGLCapabilities 1024)) && ((jget (JavaFieldOf.jfieldOf @"scale" (this))) == 2)) then do
                    fONT_ATLAS_1024 <- jpure ("/font_1024.png")
                    image <- (Image.createImageFromInputStream (jio (ResourceUtil.getResourceAsStream ((jio (ResourceUtil.getInstance))) fONT_ATLAS_1024)))
                    Control.Monad.void (Image.setName image (jget (canvasStrings).fONT_ATLAS))
                    jset (this).fontImage ((javaCast (jio (PreResourceImageUtil.encapsulate ((jget (this).preResourceImageUtil)) image)) :: OpenGLESImage.OpenGLESImage))
                else if (jio (OpenGLCapabilities.isTextureSizeValid openGLCapabilities 512)) then do
                    fONT_ATLAS_512 <- jpure ("/font_512.png")
                    image <- (Image.createImageFromInputStream (jio (ResourceUtil.getResourceAsStream ((jio (ResourceUtil.getInstance))) fONT_ATLAS_512)))
                    Control.Monad.void (Image.setName image (jget (canvasStrings).fONT_ATLAS))
                    jset (this).fontImage ((javaCast (jio (PreResourceImageUtil.encapsulate ((jget (this).preResourceImageUtil)) image)) :: OpenGLESImage.OpenGLESImage))
                else do
                    fONT_ATLAS_512 <- jpure ("/font_512.png")
                    image <- (Image.createImageFromInputStream (jio (ResourceUtil.getResourceAsStream ((jio (ResourceUtil.getInstance))) fONT_ATLAS_512)))
                    Control.Monad.void (Image.setName image (jget (canvasStrings).fONT_ATLAS))
                    jset (this).fontImage ((javaCast (jio (PreResourceImageUtil.encapsulate ((jget (this).preResourceImageUtil)) image)) :: OpenGLESImage.OpenGLESImage))
                javaReturn ((javaCast (jget (this).fontImage) :: Image.Image))
            else do
                javaReturn ((javaCast (jget (this).fontImage) :: Image.Image))


saveFontAtlasAsFile :: (JavaObjectClass this_) => this_ -> IO (())
saveFontAtlasAsFile object_ = jmethod object_ "saveFontAtlasAsFile" (\() -> (saveFontAtlasAsFile_impl (javaCast object_ :: TrueTypeFontUtil))) ()

saveFontAtlasAsFile_super :: (JavaObjectClass this_) => this_ -> IO (())
saveFontAtlasAsFile_super object_ = (saveFontAtlasAsFile_impl (javaCast object_ :: TrueTypeFontUtil))

saveFontAtlasAsFile_impl :: TrueTypeFontUtil -> IO (())
saveFontAtlasAsFile_impl this = do
        image <- (TrueTypeFontUtil.getFontBitmap this javaNull (jget (JavaFieldOf.jfieldOf @"cellSize" this)) (jget ((jio (BasicColorFactory.getInstance))).wHITE))
        imageLoader <- (ImageLoader.new_)
        width <- (Image.getWidth image)
        height <- (Image.getHeight image)
        pixels <- jpure ((jnewArray ((width * height)) 0 :: JavaArray (Int)))
        Control.Monad.void (Image.getRGB image pixels 0 width 0 0 width height)
        imageData <- (ImageData.new_4 width height 32 (jio (PaletteData.new_3 0xFF0000 0xFF00 0xFF)))
        forM_ [0 .. (jlength pixels) - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex pixels (index) (((jindex pixels (index)) Data.Bits..&. 0xFFFFFF))
        forM_ [0 .. height - 1] $ \row -> javaIteration (pure ()) $ do
            Control.Monad.void (ImageData.setPixels imageData 0 row width pixels (row * width))
        assignedValue <- (ImageData.getPixel imageData 0 0)
        jset (imageData).transparentPixel (assignedValue)
        jset (imageLoader).data_ ((jarrayFromList [imageData]))
        Control.Monad.void (ImageLoader.save imageLoader ((jget ((jio (CommonSeps.getInstance))).pERIOD) ++ (jget ((jio (CanvasStrings.getInstance))).fONT_ATLAS)) (SWT.iMAGE_PNG))
        pure ()


getFontBitmap :: (JavaObjectClass this_) => this_ -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmap object_ a1 a2 a3 = jmethod object_ "getFontBitmap" (\() -> (getFontBitmap_impl (javaCast object_ :: TrueTypeFontUtil))) () a1 a2 a3

getFontBitmap_super :: (JavaObjectClass this_) => this_ -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmap_super object_ a1 a2 a3 = (getFontBitmap_impl (javaCast object_ :: TrueTypeFontUtil)) a1 a2 a3

getFontBitmap_impl :: TrueTypeFontUtil -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmap_impl this filename cellSize basicColor = do
        cellsPerRow2 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 2))
        cellsPerRow3 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 3))
        cellsPerRow4 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 4))
        cellsPerRow5 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 5))
        cellsPerRow6 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 6))
        cellsPerRow7 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 7))
        image <- (Image.createImage_j2 (jget (JavaFieldOf.jfieldOf @"textureSize" this)) (jget (JavaFieldOf.jfieldOf @"textureSize" this)))
        graphics <- (Image.getGraphics image)
        Control.Monad.void (Graphics.setColor_j1 graphics (jio (BasicColor.intValue basicColor)))
        biggestHeight <- newIORef =<< jpure (0 :: Int)
        bounds <- (Rectangle.new_3 (jio (PointFactory.createXY ((jio (PointFactory.getInstance))) 0 0)) cellSize cellSize)
        x <- newIORef =<< jpure (0 :: Int)
        y <- newIORef =<< jpure (0 :: Int)
        forM_ [0 .. (jget (JavaFieldOf.jfieldOf @"size" this)) - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0) (((jget (JavaFieldOf.jfieldOf @"pattern" this)) Prelude.!! index))
            assignedValue <- (Rectangle.getMaxX bounds)
            jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (assignedValue)
            when (((jio (Rectangle.getMaxY bounds)) - (jio (GPoint.getX ((jio (Rectangle.getPoint bounds)))))) > (jget biggestHeight)) $ do
                jset biggestHeight (((jio (Rectangle.getMaxY bounds)) - (jio (GPoint.getX ((jio (Rectangle.getPoint bounds)))))))
            jset x ((((index `rem` (jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))))) * cellSize))
            jset x (((jget x) + ((cellSize `Data.Bits.shiftR` 1))))
            jset x (((jget x) - (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) `Data.Bits.shiftR` 1))))
            jset y ((Prelude.negate ((cellSize `Data.Bits.shiftR` 1))))
            when (index >= (jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this)))) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow2) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow3) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow4) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow5) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow6) $ do
                jset y (((jget y) + cellSize))
            when (index >= cellsPerRow7) $ do
                jset y (((jget y) + cellSize))
            jset y (((jget y) + cellSize))
            jset y (((jget y) - ((cellSize `Data.Bits.shiftR` 2))))
            Control.Monad.void (Graphics.drawChar graphics (jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) (jget x) (jget y) 0)
        jpure (image)


getFontWidths :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (JavaArray (Int))
getFontWidths object_ a1 a2 = jmethod object_ "getFontWidths" (\() -> (getFontWidths_impl (javaCast object_ :: TrueTypeFontUtil))) () a1 a2

getFontWidths_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (JavaArray (Int))
getFontWidths_super object_ a1 a2 = (getFontWidths_impl (javaCast object_ :: TrueTypeFontUtil)) a1 a2

getFontWidths_impl :: TrueTypeFontUtil -> String -> Int -> IO (JavaArray (Int))
getFontWidths_impl this filename fontSize = do
        commonStrings <- (CommonStrings.getInstance)
        forM_ [0 .. (jget (JavaFieldOf.jfieldOf @"size" this)) - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0) (((jget (JavaFieldOf.jfieldOf @"pattern" this)) Prelude.!! index))
            if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == ' ') then do
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((fontSize `quot` 4)))
            else do
                shortPatternIndex <- jpure ((jstringIndexOf (jget (JavaFieldOf.jfieldOf @"shortPattern" (this))) (jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) 0))
                w <- jpure (((Prelude.truncate (((jindex ((jget (this).widthFloatArray)) (shortPatternIndex)) / 75.0))) + 19))
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (w)
                when (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '.') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '1')) $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) + 4))
                when (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) >= 'a') && ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) < 'k')) $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) - 2))
                when (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) >= 'k') && ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) < 'v')) $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) - 4))
                when (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) >= 'v') && ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) < 'z')) $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) - 8))
                when ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'D') $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) - 4))
                when (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) >= 'A') && ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) <= 'Z')) $ do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index)) - 2))
            jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index) ((Prelude.truncate (((Prelude.fromIntegral (jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this))) (index))) * (jget (this).widthScale)))))
        jpure ((jget (JavaFieldOf.jfieldOf @"_characterWidth" this)))



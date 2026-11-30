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

import TrueTypeFontUtilBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, saveFontAtlasAsFile, saveFontAtlasAsFile_super, saveFontAtlasAsFile_impl, getFontBitmapGL, getFontBitmapGL_super, getFontBitmapGL_impl, getFontWidths, getFontWidths_super, getFontWidths_impl, logUtil, instance_, preResourceImageUtil, realFontSize, fontImage)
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
import qualified Context -- same package or java.lang
import qualified File -- java.io.File
import qualified FileOutputStream -- java.io.FileOutputStream
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified Image -- javax.microedition.lcdui.Image
import qualified Bitmap -- android.graphics.Bitmap
import qualified Canvas -- android.graphics.Canvas
import qualified Paint -- android.graphics.Paint
import qualified Rect -- android.graphics.Rect
import qualified Typeface -- android.graphics.Typeface
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified CanvasStrings -- org.allbinary.graphics.displayable.CanvasStrings
import qualified PreResourceImageUtil -- org.allbinary.image.PreResourceImageUtil
import qualified OpenGLESImage -- org.allbinary.image.opengles.OpenGLESImage
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified AndroidImageInterface -- org.microemu.android.device.AndroidImageInterface
import qualified AndroidImmutableImage -- org.microemu.android.device.AndroidImmutableImage
import qualified TrueTypeFontUtilBase

default (Int, Int64, Double)

data TrueTypeFontUtil = TrueTypeFontUtil
    { header_ :: JavaHeader
    , base :: TrueTypeFontUtilBase.TrueTypeFontUtilBase
    , logUtil :: IORef (LogUtil.LogUtil)
    , preResourceImageUtil :: IORef (PreResourceImageUtil.PreResourceImageUtil)
    , realFontSize :: IORef (Int)
    , fontImage :: IORef (OpenGLESImage.OpenGLESImage)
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

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TrueTypeFontUtil a where
    jfieldOf object = object.logUtil

instance (a ~ (PreResourceImageUtil.PreResourceImageUtil)) => JavaFieldOf.JFieldOf "preResourceImageUtil" TrueTypeFontUtil a where
    jfieldOf object = object.preResourceImageUtil

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "realFontSize" TrueTypeFontUtil a where
    jfieldOf object = object.realFontSize

instance (a ~ (OpenGLESImage.OpenGLESImage)) => JavaFieldOf.JFieldOf "fontImage" TrueTypeFontUtil a where
    jfieldOf object = object.fontImage

instance_ :: TrueTypeFontUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO TrueTypeFontUtil
newRecord_ = do
    base <- TrueTypeFontUtilBase.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    preResourceImageUtil <- newIORef javaNull
    realFontSize <- newIORef 0
    fontImage <- newIORef javaNull
    let this = TrueTypeFontUtil header_ base logUtil preResourceImageUtil realFontSize fontImage
    jregisterLevel header_ this
    jregisterMethod header_ "saveFontAtlasAsFile" (\() -> saveFontAtlasAsFile_impl this)
    jregisterMethod header_ "getFontBitmapGL" (\() -> getFontBitmapGL_impl this)
    jregisterMethod header_ "getFontWidths" (\() -> getFontWidths_impl this)
    pure this

initFields_ :: TrueTypeFontUtil -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.preResourceImageUtil =<< (PreResourceImageUtil.getInstance)
    jset this.realFontSize (18)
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
        TrueTypeFontUtilBase.init_1 this.base (1)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


saveFontAtlasAsFile :: (JavaObjectClass this_) => this_ -> IO (())
saveFontAtlasAsFile object_ = jmethod object_ "saveFontAtlasAsFile" (\() -> (saveFontAtlasAsFile_impl (javaCast object_ :: TrueTypeFontUtil))) ()

saveFontAtlasAsFile_super :: (JavaObjectClass this_) => this_ -> IO (())
saveFontAtlasAsFile_super object_ = (saveFontAtlasAsFile_impl (javaCast object_ :: TrueTypeFontUtil))

saveFontAtlasAsFile_impl :: TrueTypeFontUtil -> IO (())
saveFontAtlasAsFile_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (PreLogUtil.putOE (jget (commonStrings).eXCEPTION) this (jget (commonStrings).eXCEPTION) e)
            ) $ do
            commonStrings <- (CommonStrings.getInstance)
            file <- (Context.getFilesDir ((jio (ResourceUtil.getContext ((jio (ResourceUtil.getInstance)))))))
            path <- jpure (((jio (File.getAbsolutePath file)) ++ (jget ((jio (CanvasStrings.getInstance))).fONT_ATLAS)))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) path this (jget (commonStrings).cONSTRUCTOR))
            fos <- (FileOutputStream.new_1 path)
            bitmap <- (AndroidImageInterface.getBitmap (((javaCast (jio (PlatformBitmapBase.getImage ((jget ((jget (this).fontImage)).openGLBitmap)))) :: AndroidImageInterface.AndroidImageInterface))))
            Control.Monad.void (Bitmap.compress bitmap (jget (Bitmap.compressFormat).pNG) 100 fos)
        pure ()


getFontBitmapGL :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL object_ a1 a2 a3 a4 = jmethod object_ "getFontBitmapGL" (\() -> (getFontBitmapGL_impl (javaCast object_ :: TrueTypeFontUtil))) () a1 a2 a3 a4

getFontBitmapGL_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL_super object_ a1 a2 a3 a4 = (getFontBitmapGL_impl (javaCast object_ :: TrueTypeFontUtil)) a1 a2 a3 a4

getFontBitmapGL_impl :: TrueTypeFontUtil -> GL10.GL10 -> String -> Int -> BasicColor.BasicColor -> IO (Image.Image)
getFontBitmapGL_impl this gl filename cellSize basicColor = do
    javaCatchReturn $ do
        if ((jget (this).fontImage) == OpenGLESImage.nULL_OPENGL_IMAGE) then do
            cellsPerRow2 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 2))
            cellsPerRow3 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 3))
            cellsPerRow4 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 4))
            cellsPerRow5 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 5))
            cellsPerRow6 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 6))
            cellsPerRow7 <- jpure (((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * 7))
            typeface <- jpure (Typeface.dEFAULT)
            textureSize <- (TrueTypeFontUtilBase.getAsTextureSize this ((jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))) * cellSize))
            bitmap <- (Bitmap.createBitmap textureSize textureSize (jget (Bitmap.config).aRGB_8888))
            canvas <- (Canvas.new_1 bitmap)
            paint <- (Paint.new_)
            Control.Monad.void (Paint.setTypeface paint typeface)
            Control.Monad.void (Paint.setTextSize paint (Prelude.fromIntegral (jget (this).realFontSize)))
            Control.Monad.void (Paint.setAlpha paint (Prelude.fromIntegral (jget (basicColor).alpha) :: Int))
            Control.Monad.void (Paint.setColor paint (jio (BasicColor.intValue basicColor)))
            biggestHeight <- newIORef =<< jpure (0 :: Int)
            bounds <- (Rect.new_)
            x <- newIORef =<< jpure (0 :: Int)
            y <- newIORef =<< jpure (0 :: Int)
            forM_ [0 .. (jget (JavaFieldOf.jfieldOf @"size" (this))) - 1] $ \index -> javaIteration (pure ()) $ do
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0) (((jget (JavaFieldOf.jfieldOf @"pattern" (this))) Prelude.!! index))
                Control.Monad.void (Paint.getTextBounds paint (jget (JavaFieldOf.jfieldOf @"characterArray" (this))) 0 1 bounds)
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) ((jget (bounds).right))
                when (((jget (bounds).bottom) - (jget (bounds).top)) > (jget biggestHeight)) $ do
                    jset biggestHeight (((jget (bounds).bottom) - (jget (bounds).top)))
                jset x ((((index `rem` (jget (JavaFieldOf.jfieldOf @"cELLS_PER_ROW" (this))))) * cellSize))
                jset x (((jget x) + ((cellSize `Data.Bits.shiftR` 1))))
                jset x (((jget x) - (((jindex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index)) `Data.Bits.shiftR` 1))))
                jset y (0)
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
                Control.Monad.void (Canvas.drawText canvas (jget (JavaFieldOf.jfieldOf @"characterArray" (this))) 0 1 ((Prelude.fromIntegral (jget x)) - 3.0) ((Prelude.fromIntegral (jget y)) - 6.0) paint)
            Control.Monad.void (Canvas.save canvas)
            image <- (AndroidImmutableImage.create bitmap)
            jset (this).fontImage ((javaCast (jio (PreResourceImageUtil.encapsulate ((jget (this).preResourceImageUtil)) image)) :: OpenGLESImage.OpenGLESImage))
            javaReturn ((javaCast (jget (this).fontImage) :: Image.Image))
        else do
            javaReturn ((javaCast (jget (this).fontImage) :: Image.Image))


getFontWidths :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (JavaArray (Int))
getFontWidths object_ a1 a2 = jmethod object_ "getFontWidths" (\() -> (getFontWidths_impl (javaCast object_ :: TrueTypeFontUtil))) () a1 a2

getFontWidths_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (JavaArray (Int))
getFontWidths_super object_ a1 a2 = (getFontWidths_impl (javaCast object_ :: TrueTypeFontUtil)) a1 a2

getFontWidths_impl :: TrueTypeFontUtil -> String -> Int -> IO (JavaArray (Int))
getFontWidths_impl this filename fontSize = do
        typeface <- jpure (Typeface.dEFAULT)
        paint <- (Paint.new_)
        Control.Monad.void (Paint.setTypeface paint typeface)
        Control.Monad.void (Paint.setTextSize paint (Prelude.fromIntegral fontSize))
        Control.Monad.void (Paint.setARGB paint 255 255 255 255)
        bounds <- (Rect.new_)
        forM_ [0 .. (jget (JavaFieldOf.jfieldOf @"size" (this))) - 1] $ \index -> javaIteration (pure ()) $ do
            jsetIndex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0) (((jget (JavaFieldOf.jfieldOf @"pattern" (this))) Prelude.!! index))
            Control.Monad.void (Paint.getTextBounds paint (jget (JavaFieldOf.jfieldOf @"characterArray" (this))) 0 1 bounds)
            if (index < (jget (JavaFieldOf.jfieldOf @"lastCapIndex" (this)))) then do
                if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '1') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 3))
                else if ((((((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'J') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'V')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '2')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '9')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'I')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'N')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'U')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 1))
                else if (((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '4') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'C')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'E')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'O')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 2))
                else if (((((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'B') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'D')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'G')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'H')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'T')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'W')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 3))
                else if ((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'A') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'Q')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'R')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 5))
                else if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'M') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 6))
                else if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'm') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 8))
                else do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) ((jget (bounds).right))
            else do
                if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == ' ') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 10))
                else if (((((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'l') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'i')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'j')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '.')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '!')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == '|')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 6))
                else if (((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'f') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 't')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'u')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'v')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 1))
                else if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'r') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) + 2))
                else if (((((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'a') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'b')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'g')) || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'u')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 1))
                else if (((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'o') || ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'e')) then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 2))
                else if ((jindex ((jget (JavaFieldOf.jfieldOf @"characterArray" (this)))) (0)) == 'm') then do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) (((jget (bounds).right) - 7))
                else do
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (index) ((jget (bounds).right))
        jsetIndex ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this)))) (0) ((((fontSize `Data.Bits.shiftR` 1)) - 2))
        jpure ((jget (JavaFieldOf.jfieldOf @"_characterWidth" (this))))



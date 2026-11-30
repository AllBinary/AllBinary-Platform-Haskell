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
module ImageCompleteUtil where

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
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified PlaynImage -- org.microemu.device.playn.PlaynImage
import qualified CoreImage -- playn.core.CoreImage

default (Int, Int64, Double)

data ImageCompleteUtil = ImageCompleteUtil
    { header_ :: JavaHeader
    , iSREADY :: IORef (String)
    , cOMPLETE :: IORef (String)
    }

instance JavaNull ImageCompleteUtil where
    javaNull = javaNullRecord "ImageCompleteUtil"

instance JavaEquals ImageCompleteUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageCompleteUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageCompleteUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageCompleteUtil"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iSREADY" ImageCompleteUtil a where
    jfieldOf object = object.iSREADY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOMPLETE" ImageCompleteUtil a where
    jfieldOf object = object.cOMPLETE

instance_ :: ImageCompleteUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageCompleteUtil
newRecord_ = do
    header_ <- newJavaHeader
    iSREADY <- newIORef ""
    cOMPLETE <- newIORef ""
    let this = ImageCompleteUtil header_ iSREADY cOMPLETE
    jregisterLevel header_ this
    jregisterMethod header_ "waitForImage" (\() -> waitForImage_impl this)
    jregisterMethod header_ "isReady" (\() -> isReady_impl this)
    jregisterMethod header_ "handleTimeout" (\() -> handleTimeout_impl this)
    jregisterMethod header_ "waitForAll" (\() -> waitForAll_impl this)
    pure this

initFields_ :: ImageCompleteUtil -> IO ()
initFields_ this = do
    jset this.iSREADY ("isReady")
    jset this.cOMPLETE ("Image loading complete for: ")
    pure ()

new_ :: IO ImageCompleteUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageCompleteUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ImageCompleteUtil)
getInstance = do
        jpure (ImageCompleteUtil.instance_)


-- throws Exception
waitForImage :: (JavaObjectClass this_) => this_ -> Image.Image -> String -> IO (())
waitForImage object_ a1 a2 = jmethod object_ "waitForImage" (\() -> (waitForImage_impl (javaCast object_ :: ImageCompleteUtil))) () a1 a2

waitForImage_super :: (JavaObjectClass this_) => this_ -> Image.Image -> String -> IO (())
waitForImage_super object_ a1 a2 = (waitForImage_impl (javaCast object_ :: ImageCompleteUtil)) a1 a2

waitForImage_impl :: ImageCompleteUtil -> Image.Image -> String -> IO (())
waitForImage_impl this image name = do
        pure ()


-- throws Exception
isReady :: (JavaObjectClass this_) => this_ -> Image.Image -> String -> TimeDelayHelper.TimeDelayHelper -> IO (Bool)
isReady object_ a1 a2 a3 = jmethod object_ "isReady" (\() -> (isReady_impl (javaCast object_ :: ImageCompleteUtil))) () a1 a2 a3

isReady_super :: (JavaObjectClass this_) => this_ -> Image.Image -> String -> TimeDelayHelper.TimeDelayHelper -> IO (Bool)
isReady_super object_ a1 a2 a3 = (isReady_impl (javaCast object_ :: ImageCompleteUtil)) a1 a2 a3

isReady_impl :: ImageCompleteUtil -> Image.Image -> String -> TimeDelayHelper.TimeDelayHelper -> IO (Bool)
isReady_impl this image name timeDelayHelper = do
    javaCatchReturn $ do
        playnImage <- jpure ((javaCast image :: PlaynImage.PlaynImage))
        playnCoreImage <- jpure ((javaCast (jio (PlaynImage.getImage playnImage)) :: CoreImage.CoreImage))
        when ((Prelude.not (jio (CoreImage.isReady playnCoreImage))) || (((jio (CoreImage.width playnCoreImage)) + (jio (CoreImage.height playnCoreImage))) <= 0)) $ do
            Control.Monad.void (ImageCompleteUtil.handleTimeout this name)
            javaReturn (False :: Bool)
        when (Prelude.not (jio (Image.isReady image))) $ do
            Control.Monad.void (Image.init image (jio (Image.getImage image)))
            when (Prelude.not (jio (Image.isReady image))) $ do
                Control.Monad.void (PreLogUtil.put ("Waiting for Not Ready Image: " ++ (jio (Image.getName image))) this (jget (this).iSREADY))
        commonStrings <- (CommonStrings.getInstance)
        Control.Monad.void (PreLogUtil.put ((jget (this).cOMPLETE) ++ (jio (Image.getName image))) this (jget (commonStrings).sUCCESS))
        jpure (True)


-- throws Exception
handleTimeout :: (JavaObjectClass this_) => this_ -> String -> IO (())
handleTimeout object_ a1 = jmethod object_ "handleTimeout" (\() -> (handleTimeout_impl (javaCast object_ :: ImageCompleteUtil))) () a1

handleTimeout_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
handleTimeout_super object_ a1 = (handleTimeout_impl (javaCast object_ :: ImageCompleteUtil)) a1

handleTimeout_impl :: ImageCompleteUtil -> String -> IO (())
handleTimeout_impl this name = do
        pure ()


-- throws Exception
waitForAll :: (JavaObjectClass this_) => this_ -> IO (())
waitForAll object_ = jmethod object_ "waitForAll" (\() -> (waitForAll_impl (javaCast object_ :: ImageCompleteUtil))) ()

waitForAll_super :: (JavaObjectClass this_) => this_ -> IO (())
waitForAll_super object_ = (waitForAll_impl (javaCast object_ :: ImageCompleteUtil))

waitForAll_impl :: ImageCompleteUtil -> IO (())
waitForAll_impl this = do
        pure ()



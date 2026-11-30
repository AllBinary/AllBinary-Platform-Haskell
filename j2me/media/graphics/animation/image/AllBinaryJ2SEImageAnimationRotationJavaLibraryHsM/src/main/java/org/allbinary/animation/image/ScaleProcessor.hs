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
-- package org.allbinary.animation.image
module ScaleProcessor (module ScaleProcessor, module ScaleBaseProcessor) where

import ScaleBaseProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, update, update_super, update_impl, logUtil, instanceC, commonStrings, imageScaleUtil)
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
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ImageScaleUtil -- org.allbinary.media.image.ImageScaleUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified ScaleBaseProcessor

default (Int, Int64, Double)

data ScaleProcessor = ScaleProcessor
    { header_ :: JavaHeader
    , base :: ScaleBaseProcessor.ScaleBaseProcessor
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , imageScaleUtil :: IORef (ImageScaleUtil.ImageScaleUtil)
    }

instance JavaNull ScaleProcessor where
    javaNull = javaNullRecord "ScaleProcessor"

instance JavaEquals ScaleProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ScaleProcessor where
    (==) = jrecordEquals

instance JavaObjectClass ScaleProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.ScaleProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ScaleBaseProcessor.ScaleBaseProcessor) a => JavaFieldOf.JFieldOf n ScaleProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ScaleProcessor a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ScaleProcessor a where
    jfieldOf object = object.commonStrings

instance (a ~ (ImageScaleUtil.ImageScaleUtil)) => JavaFieldOf.JFieldOf "imageScaleUtil" ScaleProcessor a where
    jfieldOf object = object.imageScaleUtil

instanceC :: ScaleProcessor
{-# NOINLINE instanceC #-}
instanceC = unsafePerformIO ((new_))

newRecord_ :: IO ScaleProcessor
newRecord_ = do
    base <- ScaleBaseProcessor.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    imageScaleUtil <- newIORef javaNull
    let this = ScaleProcessor header_ base logUtil commonStrings imageScaleUtil
    jregisterLevel header_ this
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: ScaleProcessor -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.imageScaleUtil =<< (ImageScaleUtil.getInstance)
    pure ()

new_ :: IO ScaleProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ScaleProcessor -> IO ()
init_ this = do
    ScaleBaseProcessor.init_ this.base
    initFields_ this


getInstance :: IO (ScaleBaseProcessor.ScaleBaseProcessor)
getInstance = do
        jpure ((javaCast ScaleProcessor.instanceC :: ScaleBaseProcessor.ScaleBaseProcessor))


update :: (JavaObjectClass this_) => this_ -> Image.Image -> JavaArray (Image.Image) -> JavaArray (Image.Image) -> Int -> Float -> Float -> Float -> Float -> IO (())
update object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: ScaleProcessor))) () a1 a2 a3 a4 a5 a6 a7 a8

update_super :: (JavaObjectClass this_) => this_ -> Image.Image -> JavaArray (Image.Image) -> JavaArray (Image.Image) -> Int -> Float -> Float -> Float -> Float -> IO (())
update_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (update_impl (javaCast object_ :: ScaleProcessor)) a1 a2 a3 a4 a5 a6 a7 a8

update_impl :: ScaleProcessor -> Image.Image -> JavaArray (Image.Image) -> JavaArray (Image.Image) -> Int -> Float -> Float -> Float -> Float -> IO (())
update_impl this originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).uPDATE) e)
            ) $ do
            Control.Monad.void (ImageScaleUtil.scale2 ((jget (this).imageScaleUtil)) originalImage originalImageArray ximageToShowArray unused (scaleX) (scaleY) (maxScaleX) (maxScaleY))
        pure ()



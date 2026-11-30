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
-- package org.allbinary.image
module HTMLEndProcessor (module HTMLEndProcessor, module Processor) where

import Processor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, process, process_super, process_impl, jouter)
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
import qualified ImageCache -- same package or java.lang
import qualified NotHTMLEndProcessor -- same package or java.lang
import qualified InputStream -- java.io.InputStream
import qualified Image -- javax.microedition.lcdui.Image
import qualified NullImage -- javax.microedition.lcdui.NullImage
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified TsUtil -- org.allbinary.TsUtil
import qualified LazyImageRotationAnimation -- org.allbinary.animation.image.LazyImageRotationAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified Processor -- org.allbinary.canvas.Processor
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified ABToGBUtil -- org.allbinary.game.canvas.ABToGBUtil
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GDLazyResources -- org.allbinary.game.gd.resource.GDLazyResources
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified ProgressCanvas -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified Memory -- org.allbinary.system.Memory
import qualified BaseImageLoadingProcessor -- org.allbinary.thread.BaseImageLoadingProcessor
import qualified ConcurrentImageLoadingProcessor -- org.allbinary.thread.ConcurrentImageLoadingProcessor
import qualified SynchObject -- org.allbinary.thread.SynchObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified ABSystemWrapper -- org.allbinary.logic.ABSystemWrapper

default (Int, Int64, Double)

data HTMLEndProcessor = HTMLEndProcessor
    { header_ :: JavaHeader
    , base :: Processor.Processor
    , jouter :: IORef (ImageCache.ImageCache)
    }

instance JavaNull HTMLEndProcessor where
    javaNull = javaNullRecord "HTMLEndProcessor"

instance JavaEquals HTMLEndProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HTMLEndProcessor where
    (==) = jrecordEquals

instance JavaObjectClass HTMLEndProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.HTMLEndProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Processor.Processor) a => JavaFieldOf.JFieldOf n HTMLEndProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (ImageCache.ImageCache)) => JavaFieldOf.JFieldOf "jouter" HTMLEndProcessor a where
    jfieldOf object = object.jouter

newRecord_ :: IO HTMLEndProcessor
newRecord_ = do
    base <- Processor.newRecord_
    let header_ = base.header_
    jouter <- newIORef javaNull
    let this = HTMLEndProcessor header_ base jouter
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: HTMLEndProcessor -> IO ()
initFields_ this = do
    pure ()


process :: (JavaObjectClass this_) => this_ -> IO (())
process object_ = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: HTMLEndProcessor))) ()

process_super :: (JavaObjectClass this_) => this_ -> IO (())
process_super object_ = (process_impl (javaCast object_ :: HTMLEndProcessor))

process_impl :: HTMLEndProcessor -> IO (())
process_impl this = do
        size <- jpure ((jget ((javaCast (jget ((jget (this).jouter)).gdResources) :: GDResources.GDResources)).currentLayoutRequiredTotal))
        if (size == 0) then do
            progressCanvas <- (ProgressCanvasFactory.getInstance)
            Control.Monad.void (ProgressCanvas.endIfPaintedSinceStart progressCanvas)
        else when ((jget ((jget (this).jouter)).totalLoaded) > (size `quot` 12)) $ do
            progressCanvas <- (ProgressCanvasFactory.getInstance)
            Control.Monad.void (ProgressCanvas.endIfPaintedSinceStart progressCanvas)
            jset ((jget (this).jouter)).endProcessor ((javaCast (jio (NotHTMLEndProcessor.new_1 (jget (this).jouter))) :: Processor.Processor))
        pure ()

new_1 :: ImageCache.ImageCache -> IO HTMLEndProcessor
new_1 jouter = do
    this <- newRecord_
    init_1 this jouter
    pure this

init_1 :: HTMLEndProcessor -> ImageCache.ImageCache -> IO ()
init_1 this jouter = do
        Processor.init_ this.base
        initFields_ this
        jset (this).jouter (jouter)
        pure ()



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
module ImageProcessorInputCompositeInterface where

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
import qualified ImageProcessorInput -- same package or java.lang

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data ImageProcessorInputCompositeInterface = ImageProcessorInputCompositeInterface
    { header_ :: JavaHeader
    }

instance JavaNull ImageProcessorInputCompositeInterface where
    javaNull = javaNullRecord "ImageProcessorInputCompositeInterface"

instance JavaEquals ImageProcessorInputCompositeInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageProcessorInputCompositeInterface where
    (==) = jrecordEquals

instance JavaObjectClass ImageProcessorInputCompositeInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageProcessorInputCompositeInterface"

fromHeader_ :: JavaHeader -> ImageProcessorInputCompositeInterface
fromHeader_ header = ImageProcessorInputCompositeInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (ImageProcessorInputCompositeInterface header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


getImageProcessorInput :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput object_ = jmethod object_ "getImageProcessorInput" (\() -> (getImageProcessorInput_impl (javaCast object_ :: ImageProcessorInputCompositeInterface))) ()

getImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_super object_ = (getImageProcessorInput_impl (javaCast object_ :: ImageProcessorInputCompositeInterface))

getImageProcessorInput_impl :: ImageProcessorInputCompositeInterface -> IO (ImageProcessorInput.ImageProcessorInput)
getImageProcessorInput_impl this = javaAbstractMethod "getImageProcessorInput"


setImageProcessorInput :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput object_ a1 = jmethod object_ "setImageProcessorInput" (\() -> (setImageProcessorInput_impl (javaCast object_ :: ImageProcessorInputCompositeInterface))) () a1

setImageProcessorInput_super :: (JavaObjectClass this_) => this_ -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_super object_ a1 = (setImageProcessorInput_impl (javaCast object_ :: ImageProcessorInputCompositeInterface)) a1

setImageProcessorInput_impl :: ImageProcessorInputCompositeInterface -> ImageProcessorInput.ImageProcessorInput -> IO (())
setImageProcessorInput_impl this imageProcessorInput = javaAbstractMethod "setImageProcessorInput"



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
-- package org.allbinary.media.image
module ImageJ2SEUtil where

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
import qualified Color -- java.awt.Color

default (Int, Int64, Double)

data ImageJ2SEUtil = ImageJ2SEUtil
    { header_ :: JavaHeader
    , tRANSPARENT_COLOR :: IORef (Color.Color)
    }

instance JavaNull ImageJ2SEUtil where
    javaNull = javaNullRecord "ImageJ2SEUtil"

instance JavaEquals ImageJ2SEUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageJ2SEUtil where
    (==) = jrecordEquals

instance JavaObjectClass ImageJ2SEUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.image.ImageJ2SEUtil"

instance (a ~ (Color.Color)) => JavaFieldOf.JFieldOf "tRANSPARENT_COLOR" ImageJ2SEUtil a where
    jfieldOf object = object.tRANSPARENT_COLOR

instance_ :: ImageJ2SEUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ImageJ2SEUtil
newRecord_ = do
    header_ <- newJavaHeader
    tRANSPARENT_COLOR <- newIORef javaNull
    let this = ImageJ2SEUtil header_ tRANSPARENT_COLOR
    jregisterLevel header_ this
    pure this

initFields_ :: ImageJ2SEUtil -> IO ()
initFields_ this = do
    jset this.tRANSPARENT_COLOR =<< (Color.new_4 0 0 0 0)
    pure ()

new_ :: IO ImageJ2SEUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageJ2SEUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ImageJ2SEUtil)
getInstance = do
        jpure (ImageJ2SEUtil.instance_)



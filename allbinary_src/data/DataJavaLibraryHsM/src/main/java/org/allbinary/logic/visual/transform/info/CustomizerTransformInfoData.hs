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
-- package org.allbinary.logic.visual.transform.info
module CustomizerTransformInfoData where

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

default (Int, Int64, Double)

data CustomizerTransformInfoData = CustomizerTransformInfoData
    { header_ :: JavaHeader
    }

instance JavaNull CustomizerTransformInfoData where
    javaNull = javaNullRecord "CustomizerTransformInfoData"

instance JavaEquals CustomizerTransformInfoData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CustomizerTransformInfoData where
    (==) = jrecordEquals

instance JavaObjectClass CustomizerTransformInfoData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData"

nAME :: String
nAME = "CUSTOMIZER_TRANSFORM_INFO_NAME"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CustomizerTransformInfoData
newRecord_ = do
    header_ <- newJavaHeader
    let this = CustomizerTransformInfoData header_
    jregisterLevel header_ this
    pure this

initFields_ :: CustomizerTransformInfoData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO CustomizerTransformInfoData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CustomizerTransformInfoData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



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
-- package org.allbinary.audio
module AudioContentTypeData where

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

data AudioContentTypeData = AudioContentTypeData
    { header_ :: JavaHeader
    , name :: IORef (String)
    }

instance JavaNull AudioContentTypeData where
    javaNull = javaNullRecord "AudioContentTypeData"

instance JavaEquals AudioContentTypeData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AudioContentTypeData where
    (==) = jrecordEquals

instance JavaObjectClass AudioContentTypeData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.audio.AudioContentTypeData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" AudioContentTypeData a where
    jfieldOf object = object.name

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AudioContentTypeData
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    let this = AudioContentTypeData header_ name
    jregisterLevel header_ this
    jregisterMethod header_ "getName" (\() -> getName_impl this)
    pure this

initFields_ :: AudioContentTypeData -> IO ()
initFields_ this = do
    pure ()

new_1 :: String -> IO AudioContentTypeData
new_1 name = do
    this <- newRecord_
    init_1 this name
    pure this

init_1 :: AudioContentTypeData -> String -> IO ()
init_1 this name = do
        initFields_ this
        jset (this).name (name)
        pure ()


getName :: (JavaObjectClass this_) => this_ -> IO (String)
getName object_ = jmethod object_ "getName" (\() -> (getName_impl (javaCast object_ :: AudioContentTypeData))) ()

getName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getName_super object_ = (getName_impl (javaCast object_ :: AudioContentTypeData))

getName_impl :: AudioContentTypeData -> IO (String)
getName_impl this = do
        jpure ((jget (this).name))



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
-- package org.allbinary.logic.io.file
module AbFileNativeUtil where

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
import qualified AbFile -- same package or java.lang
import qualified File -- java.io.File

default (Int, Int64, Double)

data AbFileNativeUtil = AbFileNativeUtil
    { header_ :: JavaHeader
    }

instance JavaNull AbFileNativeUtil where
    javaNull = javaNullRecord "AbFileNativeUtil"

instance JavaEquals AbFileNativeUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbFileNativeUtil where
    (==) = jrecordEquals

instance JavaObjectClass AbFileNativeUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.AbFileNativeUtil"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AbFileNativeUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = AbFileNativeUtil header_
    jregisterLevel header_ this
    pure this

initFields_ :: AbFileNativeUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AbFileNativeUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AbFileNativeUtil -> IO ()
init_ this = do
    initFields_ this


get :: AbFile.AbFile -> IO (File.File)
get file = do
        (AbFile.getFile file)



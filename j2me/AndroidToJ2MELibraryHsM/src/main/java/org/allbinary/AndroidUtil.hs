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
-- package org.allbinary
module AndroidUtil where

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
import qualified Activity -- android.app.Activity
import qualified Build -- android.os.Build

default (Int, Int64, Double)

data AndroidUtil = AndroidUtil
    { header_ :: JavaHeader
    }

instance JavaNull AndroidUtil where
    javaNull = javaNullRecord "AndroidUtil"

instance JavaEquals AndroidUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AndroidUtil where
    (==) = jrecordEquals

instance JavaObjectClass AndroidUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.AndroidUtil"

nULL_ACTIVITY :: Activity.Activity
{-# NOINLINE nULL_ACTIVITY #-}
nULL_ACTIVITY = unsafePerformIO ((Activity.new_))

version :: Int
{-# NOINLINE version #-}
version = unsafePerformIO ((jparseInt (jget (Build.vERSION).sDK)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AndroidUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = AndroidUtil header_
    jregisterLevel header_ this
    pure this

initFields_ :: AndroidUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AndroidUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AndroidUtil -> IO ()
init_ this = do
    initFields_ this


isMemoryRestrictive :: IO (Bool)
isMemoryRestrictive = do
    javaCatchReturn $ do
        when (AndroidUtil.version < 30) $ do
            javaReturn (True :: Bool)
        jpure (False)


isAndroid :: IO (Bool)
isAndroid = do
        jpure (True)



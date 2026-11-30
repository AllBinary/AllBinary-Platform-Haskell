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
-- package org.allbinary.graphics.color
module ColorCacheableFactory where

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
import qualified ColorCacheable -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified CacheableInterface -- org.allbinary.logic.util.cache.CacheableInterface
import qualified CacheableInterfaceFactoryInterface -- org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface

default (Int, Int64, Double)

-- implements CacheableInterfaceFactoryInterface
data ColorCacheableFactory = ColorCacheableFactory
    { header_ :: JavaHeader
    }

instance JavaNull ColorCacheableFactory where
    javaNull = javaNullRecord "ColorCacheableFactory"

instance JavaEquals ColorCacheableFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ColorCacheableFactory where
    (==) = jrecordEquals

instance JavaObjectClass ColorCacheableFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.color.ColorCacheableFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ColorCacheableFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = ColorCacheableFactory header_
    jregisterLevel header_ this
    CacheableInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    pure this

initFields_ :: ColorCacheableFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ColorCacheableFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ColorCacheableFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getInstance :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (CacheableInterface.CacheableInterface)
getInstance object_ a1 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: ColorCacheableFactory))) () (jtoObject a1)

getInstance_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (CacheableInterface.CacheableInterface)
getInstance_super object_ a1 = (getInstance_impl (javaCast object_ :: ColorCacheableFactory)) (jtoObject a1)

getInstance_impl :: ColorCacheableFactory -> JavaObject -> IO (CacheableInterface.CacheableInterface)
getInstance_impl this keyObject_ = do
        let key = jtoObject keyObject_
        (fmap (\value_ -> javaCast value_ :: CacheableInterface.CacheableInterface) (ColorCacheable.new_1 key))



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
-- package org.allbinary.image.opengles
module OpenGLImageCacheFactory where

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
import qualified ImageCache -- org.allbinary.image.ImageCache

default (Int, Int64, Double)

data OpenGLImageCacheFactory = OpenGLImageCacheFactory
    { header_ :: JavaHeader
    }

instance JavaNull OpenGLImageCacheFactory where
    javaNull = javaNullRecord "OpenGLImageCacheFactory"

instance JavaEquals OpenGLImageCacheFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLImageCacheFactory where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLImageCacheFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.opengles.OpenGLImageCacheFactory"

iMAGE_CACHE :: IORef (ImageCache.ImageCache)
{-# NOINLINE iMAGE_CACHE #-}
iMAGE_CACHE = unsafePerformIO (newIORef (ImageCache.nULL_IMAGE_CACHE))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO OpenGLImageCacheFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = OpenGLImageCacheFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: OpenGLImageCacheFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO OpenGLImageCacheFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OpenGLImageCacheFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ImageCache.ImageCache)
getInstance = do
        jpure ((jget OpenGLImageCacheFactory.iMAGE_CACHE))


init :: IO (())
init = do
        when ((jget OpenGLImageCacheFactory.iMAGE_CACHE) == javaNull) $ do
            pure ()
        pure ()



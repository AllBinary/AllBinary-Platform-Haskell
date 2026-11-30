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
-- package org.allbinary.logic.system.loader
module WebappClassLoaderInfo where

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
import qualified Any -- same package or java.lang
import qualified ClassLoader -- same package or java.lang
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data WebappClassLoaderInfo = WebappClassLoaderInfo
    { header_ :: JavaHeader
    }

instance JavaNull WebappClassLoaderInfo where
    javaNull = javaNullRecord "WebappClassLoaderInfo"

instance JavaEquals WebappClassLoaderInfo where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq WebappClassLoaderInfo where
    (==) = jrecordEquals

instance JavaObjectClass WebappClassLoaderInfo where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.loader.WebappClassLoaderInfo"

{-# NOINLINE classLoader #-}
classLoader = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO WebappClassLoaderInfo
newRecord_ = do
    header_ <- newJavaHeader
    let this = WebappClassLoaderInfo header_
    jregisterLevel header_ this
    pure this

initFields_ :: WebappClassLoaderInfo -> IO ()
initFields_ this = do
    pure ()

new_ :: IO WebappClassLoaderInfo
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: WebappClassLoaderInfo -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


setLoader :: ClassLoader.ClassLoader -> IO (())
setLoader classLoader = do
        jset WebappClassLoaderInfo.classLoader ((jtoObject classLoader))
        pure ()


getLoader :: IO (ClassLoader.ClassLoader)
getLoader = do
        jpure ((javaCast (jget WebappClassLoaderInfo.classLoader) :: ClassLoader.ClassLoader))



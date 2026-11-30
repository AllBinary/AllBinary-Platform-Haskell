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
-- package org.allbinary.logic.util.cache
module BasicArrayListCacheable (module BasicArrayListCacheable, module BasicArrayListD) where

import BasicArrayListD hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getKey, getKey_super, getKey_impl)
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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CacheableInterface

default (Int, Int64, Double)

-- implements CacheableInterface
data BasicArrayListCacheable = BasicArrayListCacheable
    { header_ :: JavaHeader
    , base :: BasicArrayListD.BasicArrayListD
    }

instance JavaNull BasicArrayListCacheable where
    javaNull = javaNullRecord "BasicArrayListCacheable"

instance JavaEquals BasicArrayListCacheable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicArrayListCacheable where
    (==) = jrecordEquals

instance JavaObjectClass BasicArrayListCacheable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.util.cache.BasicArrayListCacheable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicArrayListD.BasicArrayListD) a => JavaFieldOf.JFieldOf n BasicArrayListCacheable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO BasicArrayListCacheable
newRecord_ = do
    base <- BasicArrayListD.newRecord_
    let header_ = base.header_
    let this = BasicArrayListCacheable header_ base
    jregisterLevel header_ this
    CacheableInterface.registerInterface_ header_
    jregisterMethod header_ "getKey" (\() -> getKey_impl this)
    pure this

initFields_ :: BasicArrayListCacheable -> IO ()
initFields_ this = do
    pure ()

new_ :: IO BasicArrayListCacheable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicArrayListCacheable -> IO ()
init_ this = do
    BasicArrayListD.init_ this.base
    initFields_ this


getKey :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey object_ = jmethod object_ "getKey" (\() -> (getKey_impl (javaCast object_ :: BasicArrayListCacheable))) ()

getKey_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey_super object_ = (getKey_impl (javaCast object_ :: BasicArrayListCacheable))

getKey_impl :: BasicArrayListCacheable -> IO (Any.Any)
getKey_impl this = do
        jpure ((jtoObject (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)))



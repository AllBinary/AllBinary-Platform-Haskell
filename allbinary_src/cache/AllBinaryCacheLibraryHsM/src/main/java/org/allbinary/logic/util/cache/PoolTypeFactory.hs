{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.logic.util.cache
module PoolTypeFactory where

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
import qualified PoolType -- same package or java.lang
import qualified CacheTypeFactory -- same package or java.lang

default (Int, Int64, Double)

data PoolTypeFactory = PoolTypeFactory
    { header_ :: JavaHeader
    , vECTOR_POOL :: IORef (PoolType.PoolType)
    }

instance JavaNull PoolTypeFactory where
    javaNull = javaNullRecord "PoolTypeFactory"

instance JavaEquals PoolTypeFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PoolTypeFactory where
    (==) = jrecordEquals

instance JavaObjectClass PoolTypeFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.util.cache.PoolTypeFactory"

instance (a ~ (PoolType.PoolType)) => JavaFieldOf.JFieldOf "vECTOR_POOL" PoolTypeFactory a where
    jfieldOf object = object.vECTOR_POOL

instance_ :: PoolTypeFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PoolTypeFactory
newRecord_ = do
    header_ <- newJavaHeader
    vECTOR_POOL <- newIORef javaNull
    let this = PoolTypeFactory header_ vECTOR_POOL
    jregisterLevel header_ this
    pure this

initFields_ :: PoolTypeFactory -> IO ()
initFields_ this = do
    jset this.vECTOR_POOL =<< (PoolType.new_1 (jget ((jio (CacheTypeFactory.getInstance))).nO_CACHE))
    pure ()

new_ :: IO PoolTypeFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PoolTypeFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (PoolTypeFactory)
getInstance = do
        jpure (PoolTypeFactory.instance_)



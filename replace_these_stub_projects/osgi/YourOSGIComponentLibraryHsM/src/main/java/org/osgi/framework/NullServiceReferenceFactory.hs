{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.osgi.framework
module NullServiceReferenceFactory where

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
import qualified NullServiceReference -- same package or java.lang

default (Int, Int64, Double)

data NullServiceReferenceFactory = NullServiceReferenceFactory
    { header_ :: JavaHeader
    , nULL_SERVICE_REFERENCE :: IORef (NullServiceReference.NullServiceReference)
    }

instance JavaNull NullServiceReferenceFactory where
    javaNull = javaNullRecord "NullServiceReferenceFactory"

instance JavaEquals NullServiceReferenceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullServiceReferenceFactory where
    (==) = jrecordEquals

instance JavaObjectClass NullServiceReferenceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.osgi.framework.NullServiceReferenceFactory"

instance (a ~ (NullServiceReference.NullServiceReference)) => JavaFieldOf.JFieldOf "nULL_SERVICE_REFERENCE" NullServiceReferenceFactory a where
    jfieldOf object = object.nULL_SERVICE_REFERENCE

instance_ :: NullServiceReferenceFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NullServiceReferenceFactory
newRecord_ = do
    header_ <- newJavaHeader
    nULL_SERVICE_REFERENCE <- newIORef javaNull
    let this = NullServiceReferenceFactory header_ nULL_SERVICE_REFERENCE
    jregisterLevel header_ this
    pure this

initFields_ :: NullServiceReferenceFactory -> IO ()
initFields_ this = do
    jset this.nULL_SERVICE_REFERENCE =<< (NullServiceReference.new_)
    pure ()

new_ :: IO NullServiceReferenceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullServiceReferenceFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (NullServiceReferenceFactory)
getInstance = do
        jpure (NullServiceReferenceFactory.instance_)



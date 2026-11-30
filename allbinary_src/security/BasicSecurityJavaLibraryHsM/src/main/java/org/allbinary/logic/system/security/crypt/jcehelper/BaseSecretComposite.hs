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
-- package org.allbinary.logic.system.security.crypt.jcehelper
module BaseSecretComposite where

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
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data BaseSecretComposite = BaseSecretComposite
    { header_ :: JavaHeader
    }

instance JavaNull BaseSecretComposite where
    javaNull = javaNullRecord "BaseSecretComposite"

instance JavaEquals BaseSecretComposite where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BaseSecretComposite where
    (==) = jrecordEquals

instance JavaObjectClass BaseSecretComposite where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite"

nULL_SECRET_COMPOSITE :: BaseSecretComposite
{-# NOINLINE nULL_SECRET_COMPOSITE #-}
nULL_SECRET_COMPOSITE = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BaseSecretComposite
newRecord_ = do
    header_ <- newJavaHeader
    let this = BaseSecretComposite header_
    jregisterLevel header_ this
    jregisterMethod header_ "encrypt" (\() -> encrypt_impl this)
    jregisterMethod header_ "decrypt" (\() -> decrypt_impl this)
    pure this

initFields_ :: BaseSecretComposite -> IO ()
initFields_ this = do
    pure ()

new_ :: IO BaseSecretComposite
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BaseSecretComposite -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
encrypt :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (JavaArray (Int8))
encrypt object_ a1 = jmethod object_ "encrypt" (\() -> (encrypt_impl (javaCast object_ :: BaseSecretComposite))) () a1

encrypt_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (JavaArray (Int8))
encrypt_super object_ a1 = (encrypt_impl (javaCast object_ :: BaseSecretComposite)) a1

encrypt_impl :: BaseSecretComposite -> JavaArray (Int8) -> IO (JavaArray (Int8))
encrypt_impl this array = do
        jpure ((jget ((jio (NullUtil.getInstance))).nULL_BYTE_ARRAY))


-- throws Exception
decrypt :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (JavaArray (Int8))
decrypt object_ a1 = jmethod object_ "decrypt" (\() -> (decrypt_impl (javaCast object_ :: BaseSecretComposite))) () a1

decrypt_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (JavaArray (Int8))
decrypt_super object_ a1 = (decrypt_impl (javaCast object_ :: BaseSecretComposite)) a1

decrypt_impl :: BaseSecretComposite -> JavaArray (Int8) -> IO (JavaArray (Int8))
decrypt_impl this array = do
        jpure ((jget ((jio (NullUtil.getInstance))).nULL_BYTE_ARRAY))



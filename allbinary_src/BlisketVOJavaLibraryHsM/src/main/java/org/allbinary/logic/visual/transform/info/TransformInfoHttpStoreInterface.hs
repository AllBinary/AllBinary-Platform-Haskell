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
-- package org.allbinary.logic.visual.transform.info
module TransformInfoHttpStoreInterface (module TransformInfoHttpStoreInterface, module TransformInfoHttpInterface) where

import TransformInfoHttpInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setStoreName, setStoreName_super, setStoreName_impl, getStoreName, getStoreName_super, getStoreName_impl, toString)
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
import qualified TransformInfoHttpInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface
    { header_ :: JavaHeader
    }

instance JavaNull TransformInfoHttpStoreInterface where
    javaNull = javaNullRecord "TransformInfoHttpStoreInterface"

instance JavaEquals TransformInfoHttpStoreInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoHttpStoreInterface where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoHttpStoreInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface"

fromHeader_ :: JavaHeader -> TransformInfoHttpStoreInterface
fromHeader_ header = TransformInfoHttpStoreInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (TransformInfoHttpStoreInterface header)
    TransformInfoHttpInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


setStoreName :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName object_ a1 = jmethod object_ "setStoreName" (\() -> (setStoreName_impl (javaCast object_ :: TransformInfoHttpStoreInterface))) () a1

setStoreName_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setStoreName_super object_ a1 = (setStoreName_impl (javaCast object_ :: TransformInfoHttpStoreInterface)) a1

setStoreName_impl :: TransformInfoHttpStoreInterface -> String -> IO (())
setStoreName_impl this value = javaAbstractMethod "setStoreName"


getStoreName :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName object_ = jmethod object_ "getStoreName" (\() -> (getStoreName_impl (javaCast object_ :: TransformInfoHttpStoreInterface))) ()

getStoreName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getStoreName_super object_ = (getStoreName_impl (javaCast object_ :: TransformInfoHttpStoreInterface))

getStoreName_impl :: TransformInfoHttpStoreInterface -> IO (String)
getStoreName_impl this = javaAbstractMethod "getStoreName"



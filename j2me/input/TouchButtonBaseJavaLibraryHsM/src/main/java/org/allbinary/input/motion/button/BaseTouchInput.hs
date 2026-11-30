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
-- package org.allbinary.input.motion.button
module BaseTouchInput where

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
import qualified Class -- same package or java.lang
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil

default (Int, Int64, Double)

data BaseTouchInput = BaseTouchInput
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , basicArrayListUtil :: IORef (BasicArrayListUtil.BasicArrayListUtil)
    }

instance JavaNull BaseTouchInput where
    javaNull = javaNullRecord "BaseTouchInput"

instance JavaEquals BaseTouchInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BaseTouchInput where
    (==) = jrecordEquals

instance JavaObjectClass BaseTouchInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.BaseTouchInput"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" BaseTouchInput a where
    jfieldOf object = object.commonStrings

instance (a ~ (BasicArrayListUtil.BasicArrayListUtil)) => JavaFieldOf.JFieldOf "basicArrayListUtil" BaseTouchInput a where
    jfieldOf object = object.basicArrayListUtil

newRecord_ :: IO BaseTouchInput
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    basicArrayListUtil <- newIORef javaNull
    let this = BaseTouchInput header_ commonStrings basicArrayListUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getList" (\() -> getList_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: BaseTouchInput -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.basicArrayListUtil =<< (BasicArrayListUtil.getInstance)
    pure ()

new_ :: IO BaseTouchInput
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BaseTouchInput -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList object_ = jmethod object_ "getList" (\() -> (getList_impl (javaCast object_ :: BaseTouchInput))) ()

getList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getList_super object_ = (getList_impl (javaCast object_ :: BaseTouchInput))

getList_impl :: BaseTouchInput -> IO (BasicArrayList.BasicArrayList)
getList_impl this = do
        (BasicArrayListUtil.getImmutableInstance ((jget (this).basicArrayListUtil)))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: BaseTouchInput))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: BaseTouchInput))

toString_impl :: BaseTouchInput -> IO (String)
toString_impl this = do
        (Class.getName ((jio (jobjectGetClass this))))



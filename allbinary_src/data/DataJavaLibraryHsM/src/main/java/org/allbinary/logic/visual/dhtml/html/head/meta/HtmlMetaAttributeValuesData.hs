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
-- package org.allbinary.logic.visual.dhtml.html.head.meta
module HtmlMetaAttributeValuesData where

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

default (Int, Int64, Double)

data HtmlMetaAttributeValuesData = HtmlMetaAttributeValuesData
    { header_ :: JavaHeader
    , aBSTRACT :: IORef (String)
    , dESCRIPTION :: IORef (String)
    , kEYWORDS :: IORef (String)
    }

instance JavaNull HtmlMetaAttributeValuesData where
    javaNull = javaNullRecord "HtmlMetaAttributeValuesData"

instance JavaEquals HtmlMetaAttributeValuesData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HtmlMetaAttributeValuesData where
    (==) = jrecordEquals

instance JavaObjectClass HtmlMetaAttributeValuesData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aBSTRACT" HtmlMetaAttributeValuesData a where
    jfieldOf object = object.aBSTRACT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dESCRIPTION" HtmlMetaAttributeValuesData a where
    jfieldOf object = object.dESCRIPTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kEYWORDS" HtmlMetaAttributeValuesData a where
    jfieldOf object = object.kEYWORDS

instance_ :: HtmlMetaAttributeValuesData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO HtmlMetaAttributeValuesData
newRecord_ = do
    header_ <- newJavaHeader
    aBSTRACT <- newIORef ""
    dESCRIPTION <- newIORef ""
    kEYWORDS <- newIORef ""
    let this = HtmlMetaAttributeValuesData header_ aBSTRACT dESCRIPTION kEYWORDS
    jregisterLevel header_ this
    pure this

initFields_ :: HtmlMetaAttributeValuesData -> IO ()
initFields_ this = do
    jset this.aBSTRACT ("abstract")
    jset this.dESCRIPTION ("description")
    jset this.kEYWORDS ("keywords")
    pure ()


getInstance :: IO (HtmlMetaAttributeValuesData)
getInstance = do
        jpure (HtmlMetaAttributeValuesData.instance_)

new_ :: IO HtmlMetaAttributeValuesData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: HtmlMetaAttributeValuesData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



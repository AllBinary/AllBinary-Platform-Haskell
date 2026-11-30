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
-- package org.allbinary.graphics
module ItemColorFactory where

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

data ItemColorFactory = ItemColorFactory
    { header_ :: JavaHeader
    , iNVERT_PAINT :: IORef (Int)
    , pAINT :: IORef (Int)
    , tEXT_FIELD_NO_FOCUS :: IORef (Int)
    }

instance JavaNull ItemColorFactory where
    javaNull = javaNullRecord "ItemColorFactory"

instance JavaEquals ItemColorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ItemColorFactory where
    (==) = jrecordEquals

instance JavaObjectClass ItemColorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.ItemColorFactory"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "iNVERT_PAINT" ItemColorFactory a where
    jfieldOf object = object.iNVERT_PAINT

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "pAINT" ItemColorFactory a where
    jfieldOf object = object.pAINT

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "tEXT_FIELD_NO_FOCUS" ItemColorFactory a where
    jfieldOf object = object.tEXT_FIELD_NO_FOCUS

instance_ :: ItemColorFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ItemColorFactory
newRecord_ = do
    header_ <- newJavaHeader
    iNVERT_PAINT <- newIORef 0
    pAINT <- newIORef 0
    tEXT_FIELD_NO_FOCUS <- newIORef 0
    let this = ItemColorFactory header_ iNVERT_PAINT pAINT tEXT_FIELD_NO_FOCUS
    jregisterLevel header_ this
    pure this

initFields_ :: ItemColorFactory -> IO ()
initFields_ this = do
    jset this.iNVERT_PAINT (0xFF000000)
    jset this.pAINT (0xFFe07718)
    jset this.tEXT_FIELD_NO_FOCUS (0x7F7F7F)
    pure ()

new_ :: IO ItemColorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ItemColorFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ItemColorFactory)
getInstance = do
        jpure (ItemColorFactory.instance_)



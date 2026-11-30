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
-- package org.allbinary.math
module Angle where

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
import qualified JsType -- jsinterop.annotations.JsType
import qualified JsMethod -- jsinterop.annotations.JsMethod
import qualified JsConstructor -- jsinterop.annotations.JsConstructor

default (Int, Int64, Double)

data Angle = Angle
    { header_ :: JavaHeader
    , value :: IORef (Int16)
    }

instance JavaNull Angle where
    javaNull = javaNullRecord "Angle"

instance JavaEquals Angle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Angle where
    (==) = jrecordEquals

instance JavaObjectClass Angle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.math.Angle"

instance (a ~ (Int16)) => JavaFieldOf.JFieldOf "value" Angle a where
    jfieldOf object = object.value

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Angle
newRecord_ = do
    header_ <- newJavaHeader
    value <- newIORef 0
    let this = Angle header_ value
    jregisterLevel header_ this
    jregisterMethod header_ "getValue" (\() -> getValue_impl this)
    pure this

initFields_ :: Angle -> IO ()
initFields_ this = do
    pure ()

new_1 :: Int16 -> IO Angle
new_1 angle = do
    this <- newRecord_
    init_1 this angle
    pure this

init_1 :: Angle -> Int16 -> IO ()
init_1 this angle = do
        initFields_ this
        jset (this).value (angle)
        pure ()


getValue :: (JavaObjectClass this_) => this_ -> IO (Int16)
getValue object_ = jmethod object_ "getValue" (\() -> (getValue_impl (javaCast object_ :: Angle))) ()

getValue_super :: (JavaObjectClass this_) => this_ -> IO (Int16)
getValue_super object_ = (getValue_impl (javaCast object_ :: Angle))

getValue_impl :: Angle -> IO (Int16)
getValue_impl this = do
        jpure ((jget (this).value))



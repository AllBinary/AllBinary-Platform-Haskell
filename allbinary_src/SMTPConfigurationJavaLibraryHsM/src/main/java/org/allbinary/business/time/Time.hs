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
-- package org.allbinary.business.time
module Time where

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

data Time = Time
    { header_ :: JavaHeader
    , timeLong :: IORef (Int64)
    }

instance JavaNull Time where
    javaNull = javaNullRecord "Time"

instance JavaEquals Time where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Time where
    (==) = jrecordEquals

instance JavaObjectClass Time where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.time.Time"

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "timeLong" Time a where
    jfieldOf object = object.timeLong

newRecord_ :: IO Time
newRecord_ = do
    header_ <- newJavaHeader
    timeLong <- newIORef javaNull
    let this = Time header_ timeLong
    jregisterLevel header_ this
    jregisterMethod header_ "getLong" (\() -> getLong_impl this)
    jregisterMethod header_ "getlong" (\() -> getlong_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: Time -> IO ()
initFields_ this = do
    pure ()

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO Time
new_1 a1
    | jisInstanceOf a1 (javaNull :: String) = new_1_overload1 (javaCast a1 :: String)
    | jisInstanceOf a1 (javaNull :: Int64) = new_1_overload2 (javaCast a1 :: Int64)
    | otherwise = new_1_overload2 (javaCast a1 :: Int64)

init_1 :: (JavaObjectClass o1) => Time -> o1 -> IO ()
init_1 this a1
    | jisInstanceOf a1 (javaNull :: String) = init_1_overload1 this (javaCast a1 :: String)
    | jisInstanceOf a1 (javaNull :: Int64) = init_1_overload2 this (javaCast a1 :: Int64)
    | otherwise = init_1_overload2 this (javaCast a1 :: Int64)


new_1_overload1 :: String -> IO Time
new_1_overload1 time = do
    this <- newRecord_
    init_1_overload1 this time
    pure this

init_1_overload1 :: Time -> String -> IO ()
init_1_overload1 this time = do
        initFields_ this
        assignedValue <- (jparseLong time)
        jset (this).timeLong (assignedValue)
        pure ()

new_1_overload2 :: Int64 -> IO Time
new_1_overload2 time = do
    this <- newRecord_
    init_1_overload2 this time
    pure this

init_1_overload2 :: Time -> Int64 -> IO ()
init_1_overload2 this time = do
        initFields_ this
        jset (this).timeLong ((Prelude.fromIntegral (time) :: Int64))
        pure ()


getLong :: (JavaObjectClass this_) => this_ -> IO (Int64)
getLong object_ = jmethod object_ "getLong" (\() -> (getLong_impl (javaCast object_ :: Time))) ()

getLong_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
getLong_super object_ = (getLong_impl (javaCast object_ :: Time))

getLong_impl :: Time -> IO (Int64)
getLong_impl this = do
        jpure ((jget (this).timeLong))


getlong :: (JavaObjectClass this_) => this_ -> IO (Int64)
getlong object_ = jmethod object_ "getlong" (\() -> (getlong_impl (javaCast object_ :: Time))) ()

getlong_super :: (JavaObjectClass this_) => this_ -> IO (Int64)
getlong_super object_ = (getlong_impl (javaCast object_ :: Time))

getlong_impl :: Time -> IO (Int64)
getlong_impl this = do
        jpure ((jget (this).timeLong))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: Time))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: Time))

toString_impl :: Time -> IO (String)
toString_impl this = do
        jpure ((javaToString (jio (Time.getLong this))))



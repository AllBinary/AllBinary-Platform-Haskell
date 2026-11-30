{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.time
module TestableTimeTypeUtil (module TestableTimeTypeUtil, module TimeTypeUtil) where

import TimeTypeUtil hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getHourOfDay, getHourOfDay_super, getHourOfDay_impl, hour)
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
import qualified Calendar -- java.util.Calendar
import qualified Assertions -- org.junit.jupiter.api.Assertions
import qualified DisplayName -- org.junit.jupiter.api.DisplayName
import qualified Test -- org.junit.jupiter.api.Test
import qualified TimeTypeUtil

default (Int, Int64, Double)

data TestableTimeTypeUtil = TestableTimeTypeUtil
    { header_ :: JavaHeader
    , base :: TimeTypeUtil.TimeTypeUtil
    , hour :: IORef (Int)
    }

instance JavaNull TestableTimeTypeUtil where
    javaNull = javaNullRecord "TestableTimeTypeUtil"

instance JavaEquals TestableTimeTypeUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TestableTimeTypeUtil where
    (==) = jrecordEquals

instance JavaObjectClass TestableTimeTypeUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.time.TestableTimeTypeUtil"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TimeTypeUtil.TimeTypeUtil) a => JavaFieldOf.JFieldOf n TestableTimeTypeUtil a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "hour" TestableTimeTypeUtil a where
    jfieldOf object = object.hour

newRecord_ :: IO TestableTimeTypeUtil
newRecord_ = do
    base <- TimeTypeUtil.newRecord_
    let header_ = base.header_
    hour <- newIORef 0
    let this = TestableTimeTypeUtil header_ base hour
    jregisterLevel header_ this
    jregisterMethod header_ "getHourOfDay" (\() -> getHourOfDay_impl this)
    pure this

initFields_ :: TestableTimeTypeUtil -> IO ()
initFields_ this = do
    pure ()

new_1 :: Int -> IO TestableTimeTypeUtil
new_1 hour = do
    this <- newRecord_
    init_1 this hour
    pure this

init_1 :: TestableTimeTypeUtil -> Int -> IO ()
init_1 this hour = do
        TimeTypeUtil.init_ this.base
        initFields_ this
        jset (this).hour (hour)
        pure ()


getHourOfDay :: (JavaObjectClass this_) => this_ -> IO (Int)
getHourOfDay object_ = jmethod object_ "getHourOfDay" (\() -> (getHourOfDay_impl (javaCast object_ :: TestableTimeTypeUtil))) ()

getHourOfDay_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getHourOfDay_super object_ = (getHourOfDay_impl (javaCast object_ :: TestableTimeTypeUtil))

getHourOfDay_impl :: TestableTimeTypeUtil -> IO (Int)
getHourOfDay_impl this = do
        jpure ((jget (this).hour))



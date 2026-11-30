{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.time
module TimeTypeUtil where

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
import qualified TimeZone -- java.util.TimeZone

default (Int, Int64, Double)

data TimeTypeUtil = TimeTypeUtil
    { header_ :: JavaHeader
    , nIGHT :: IORef (String)
    , dAY :: IORef (String)
    }

instance JavaNull TimeTypeUtil where
    javaNull = javaNullRecord "TimeTypeUtil"

instance JavaEquals TimeTypeUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TimeTypeUtil where
    (==) = jrecordEquals

instance JavaObjectClass TimeTypeUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.time.TimeTypeUtil"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nIGHT" TimeTypeUtil a where
    jfieldOf object = object.nIGHT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dAY" TimeTypeUtil a where
    jfieldOf object = object.dAY

instance_ :: TimeTypeUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TimeTypeUtil
newRecord_ = do
    header_ <- newJavaHeader
    nIGHT <- newIORef ""
    dAY <- newIORef ""
    let this = TimeTypeUtil header_ nIGHT dAY
    jregisterLevel header_ this
    jregisterMethod header_ "isNight" (\() -> isNight_j0_impl this)
    jregisterMethod header_ "getHourOfDay" (\() -> getHourOfDay_j0_impl this)
    jregisterMethod header_ "getNightOrDay" (\() -> getNightOrDay_j0_impl this)
    jregisterMethod header_ "getHourOfDay_1" (\() -> getHourOfDay_j1_impl this)
    jregisterMethod header_ "isNight_1" (\() -> isNight_j1_impl this)
    jregisterMethod header_ "getNightOrDay_1" (\() -> getNightOrDay_j1_impl this)
    pure this

initFields_ :: TimeTypeUtil -> IO ()
initFields_ this = do
    jset this.nIGHT ("Night")
    jset this.dAY ("Day")
    pure ()

new_ :: IO TimeTypeUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TimeTypeUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (TimeTypeUtil)
getInstance = do
        jpure (TimeTypeUtil.instance_)


isNight_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
isNight_j0 object_ = jmethod object_ "isNight" (\() -> (isNight_j0_impl (javaCast object_ :: TimeTypeUtil))) ()

isNight_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isNight_j0_super object_ = (isNight_j0_impl (javaCast object_ :: TimeTypeUtil))

isNight_j0_impl :: TimeTypeUtil -> IO (Bool)
isNight_j0_impl this = do
        hoursOfDay <- (TimeTypeUtil.getHourOfDay_j0 this)
        jpure (((hoursOfDay < 6) || (hoursOfDay > 18)))


getHourOfDay_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
getHourOfDay_j0 object_ = jmethod object_ "getHourOfDay" (\() -> (getHourOfDay_j0_impl (javaCast object_ :: TimeTypeUtil))) ()

getHourOfDay_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getHourOfDay_j0_super object_ = (getHourOfDay_j0_impl (javaCast object_ :: TimeTypeUtil))

getHourOfDay_j0_impl :: TimeTypeUtil -> IO (Int)
getHourOfDay_j0_impl this = do
        calendar <- (Calendar.getInstance)
        (Calendar.get calendar (Calendar.hOUR_OF_DAY))


getNightOrDay_j0 :: (JavaObjectClass this_) => this_ -> IO (String)
getNightOrDay_j0 object_ = jmethod object_ "getNightOrDay" (\() -> (getNightOrDay_j0_impl (javaCast object_ :: TimeTypeUtil))) ()

getNightOrDay_j0_super :: (JavaObjectClass this_) => this_ -> IO (String)
getNightOrDay_j0_super object_ = (getNightOrDay_j0_impl (javaCast object_ :: TimeTypeUtil))

getNightOrDay_j0_impl :: TimeTypeUtil -> IO (String)
getNightOrDay_j0_impl this = do
        jpure ((if (jio (TimeTypeUtil.isNight_j0 this)) then (jget (this).nIGHT) else (jget (this).dAY)))


getHourOfDay_j1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int)
getHourOfDay_j1 object_ a1 = jmethod object_ "getHourOfDay_1" (\() -> (getHourOfDay_j1_impl (javaCast object_ :: TimeTypeUtil))) () a1

getHourOfDay_j1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int)
getHourOfDay_j1_super object_ a1 = (getHourOfDay_j1_impl (javaCast object_ :: TimeTypeUtil)) a1

getHourOfDay_j1_impl :: TimeTypeUtil -> Int64 -> IO (Int)
getHourOfDay_j1_impl this timeInMillis = do
        calendar <- (Calendar.getInstance)
        Control.Monad.void (Calendar.setTimeInMillis calendar timeInMillis)
        (Calendar.get calendar (Calendar.hOUR_OF_DAY))

-- The Java overloads of getHourOfDay by their parameter count
class JArity_TimeTypeUtil_getHourOfDay f_ where
    getHourOfDay :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_TimeTypeUtil_getHourOfDay (this_ -> IO r_) where
    getHourOfDay = getHourOfDay_j0
instance (JavaObjectClass this_, a1 ~ (Int64), r_ ~ (Int)) => JArity_TimeTypeUtil_getHourOfDay (this_ -> a1 -> IO r_) where
    getHourOfDay = getHourOfDay_j1


isNight_j1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
isNight_j1 object_ a1 = jmethod object_ "isNight_1" (\() -> (isNight_j1_impl (javaCast object_ :: TimeTypeUtil))) () a1

isNight_j1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
isNight_j1_super object_ a1 = (isNight_j1_impl (javaCast object_ :: TimeTypeUtil)) a1

isNight_j1_impl :: TimeTypeUtil -> Int64 -> IO (Bool)
isNight_j1_impl this timeInMillis = do
        hoursOfDay <- (TimeTypeUtil.getHourOfDay_j1 this (timeInMillis))
        jpure (((hoursOfDay < 6) || (hoursOfDay > 18)))

-- The Java overloads of isNight by their parameter count
class JArity_TimeTypeUtil_isNight f_ where
    isNight :: f_
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_TimeTypeUtil_isNight (this_ -> IO r_) where
    isNight = isNight_j0
instance (JavaObjectClass this_, a1 ~ (Int64), r_ ~ (Bool)) => JArity_TimeTypeUtil_isNight (this_ -> a1 -> IO r_) where
    isNight = isNight_j1


getNightOrDay_j1 :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
getNightOrDay_j1 object_ a1 = jmethod object_ "getNightOrDay_1" (\() -> (getNightOrDay_j1_impl (javaCast object_ :: TimeTypeUtil))) () a1

getNightOrDay_j1_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (String)
getNightOrDay_j1_super object_ a1 = (getNightOrDay_j1_impl (javaCast object_ :: TimeTypeUtil)) a1

getNightOrDay_j1_impl :: TimeTypeUtil -> Int64 -> IO (String)
getNightOrDay_j1_impl this timeInMillis = do
        jpure ((if (jio (TimeTypeUtil.isNight_j1 this (timeInMillis))) then (jget (this).nIGHT) else (jget (this).dAY)))

-- The Java overloads of getNightOrDay by their parameter count
class JArity_TimeTypeUtil_getNightOrDay f_ where
    getNightOrDay :: f_
instance (JavaObjectClass this_, r_ ~ (String)) => JArity_TimeTypeUtil_getNightOrDay (this_ -> IO r_) where
    getNightOrDay = getNightOrDay_j0
instance (JavaObjectClass this_, a1 ~ (Int64), r_ ~ (String)) => JArity_TimeTypeUtil_getNightOrDay (this_ -> a1 -> IO r_) where
    getNightOrDay = getNightOrDay_j1



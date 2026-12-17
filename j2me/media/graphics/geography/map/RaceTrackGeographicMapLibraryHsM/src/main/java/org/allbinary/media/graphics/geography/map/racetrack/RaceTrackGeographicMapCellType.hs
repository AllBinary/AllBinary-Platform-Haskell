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
-- package org.allbinary.media.graphics.geography.map.racetrack
module RaceTrackGeographicMapCellType (module RaceTrackGeographicMapCellType, module GeographicMapCellType) where

import GeographicMapCellType hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getTravelCost, getTravelCost_super, getTravelCost_impl, name, travelCost)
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
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified GeographicMapCellType -- org.allbinary.media.graphics.geography.map.GeographicMapCellType

default (Int, Int64, Double)

data RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType
    { header_ :: JavaHeader
    , base :: GeographicMapCellType.GeographicMapCellType
    , name :: IORef (String)
    , travelCost :: IORef (Int)
    }

instance JavaNull RaceTrackGeographicMapCellType where
    javaNull = javaNullRecord "RaceTrackGeographicMapCellType"

instance JavaEquals RaceTrackGeographicMapCellType where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq RaceTrackGeographicMapCellType where
    (==) = jrecordEquals

instance JavaObjectClass RaceTrackGeographicMapCellType where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GeographicMapCellType.GeographicMapCellType) a => JavaFieldOf.JFieldOf n RaceTrackGeographicMapCellType a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" RaceTrackGeographicMapCellType a where
    jfieldOf object = object.name

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "travelCost" RaceTrackGeographicMapCellType a where
    jfieldOf object = object.travelCost

newRecord_ :: IO RaceTrackGeographicMapCellType
newRecord_ = do
    base <- GeographicMapCellType.newRecord_
    let header_ = base.header_
    name <- newIORef ""
    travelCost <- newIORef 0
    let this = RaceTrackGeographicMapCellType header_ base name travelCost
    jregisterLevel header_ this
    jregisterMethod header_ "getTravelCost" (\() -> getTravelCost_impl this)
    pure this

initFields_ :: RaceTrackGeographicMapCellType -> IO ()
initFields_ this = do
    pure ()

new_4 :: String -> Int -> Int -> Int -> IO RaceTrackGeographicMapCellType
new_4 name type_ travelCost reset = do
    this <- newRecord_
    init_4 this name type_ travelCost reset
    pure this

init_4 :: RaceTrackGeographicMapCellType -> String -> Int -> Int -> Int -> IO ()
init_4 this name type_ travelCost reset = do
        GeographicMapCellType.init_2 this.base (type_) (reset)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).name (name)
        jset (this).travelCost (travelCost)
        pure ()


getTravelCost :: (JavaObjectClass this_) => this_ -> IO (Int)
getTravelCost object_ = jmethod object_ "getTravelCost" (\() -> (getTravelCost_impl (javaCast object_ :: RaceTrackGeographicMapCellType))) ()

getTravelCost_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getTravelCost_super object_ = (getTravelCost_impl (javaCast object_ :: RaceTrackGeographicMapCellType))

getTravelCost_impl :: RaceTrackGeographicMapCellType -> IO (Int)
getTravelCost_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).travelCost)) :: Int32) :: Int))



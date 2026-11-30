{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
module CustomMapGeneratorBaseFactory where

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
import qualified CustomMapGeneratorBase -- same package or java.lang
import qualified RaceTrackGeographicMap -- same package or java.lang

default (Int, Int64, Double)

data CustomMapGeneratorBaseFactory = CustomMapGeneratorBaseFactory
    { header_ :: JavaHeader
    }

instance JavaNull CustomMapGeneratorBaseFactory where
    javaNull = javaNullRecord "CustomMapGeneratorBaseFactory"

instance JavaEquals CustomMapGeneratorBaseFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CustomMapGeneratorBaseFactory where
    (==) = jrecordEquals

instance JavaObjectClass CustomMapGeneratorBaseFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory"

instance_ :: CustomMapGeneratorBaseFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CustomMapGeneratorBaseFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = CustomMapGeneratorBaseFactory header_
    jregisterLevel header_ this
    jregisterMethod header_ "create" (\() -> create_impl this)
    pure this

initFields_ :: CustomMapGeneratorBaseFactory -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (CustomMapGeneratorBaseFactory)
getInstance = do
        jpure (CustomMapGeneratorBaseFactory.instance_)

new_ :: IO CustomMapGeneratorBaseFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CustomMapGeneratorBaseFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> RaceTrackGeographicMap.RaceTrackGeographicMap -> IO (CustomMapGeneratorBase.CustomMapGeneratorBase)
create object_ a1 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: CustomMapGeneratorBaseFactory))) () a1

create_super :: (JavaObjectClass this_) => this_ -> RaceTrackGeographicMap.RaceTrackGeographicMap -> IO (CustomMapGeneratorBase.CustomMapGeneratorBase)
create_super object_ a1 = (create_impl (javaCast object_ :: CustomMapGeneratorBaseFactory)) a1

create_impl :: CustomMapGeneratorBaseFactory -> RaceTrackGeographicMap.RaceTrackGeographicMap -> IO (CustomMapGeneratorBase.CustomMapGeneratorBase)
create_impl this raceTrackGeographicMap = do
        (CustomMapGeneratorBase.new_)



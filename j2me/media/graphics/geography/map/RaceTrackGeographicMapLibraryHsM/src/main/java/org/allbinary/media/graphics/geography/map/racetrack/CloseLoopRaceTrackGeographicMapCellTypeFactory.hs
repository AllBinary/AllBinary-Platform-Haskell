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
module CloseLoopRaceTrackGeographicMapCellTypeFactory (module CloseLoopRaceTrackGeographicMapCellTypeFactory, module RaceTrackGeographicMapCellTypeFactory) where

import RaceTrackGeographicMapCellTypeFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instanceC)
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
import qualified EmptyRaceRaceTrackGeographicMapCellTypeFactory -- same package or java.lang
import qualified GeographicMapCellType -- same package or java.lang
import qualified RaceTrackGeographicMapCellType -- same package or java.lang
import qualified RaceTrackGeographicMapCellTypeFactory -- same package or java.lang
import qualified RaceTrackGeographicMapCellTypeFactory

default (Int, Int64, Double)

data CloseLoopRaceTrackGeographicMapCellTypeFactory = CloseLoopRaceTrackGeographicMapCellTypeFactory
    { header_ :: JavaHeader
    , base :: RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory
    }

instance JavaNull CloseLoopRaceTrackGeographicMapCellTypeFactory where
    javaNull = javaNullRecord "CloseLoopRaceTrackGeographicMapCellTypeFactory"

instance JavaEquals CloseLoopRaceTrackGeographicMapCellTypeFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CloseLoopRaceTrackGeographicMapCellTypeFactory where
    (==) = jrecordEquals

instance JavaObjectClass CloseLoopRaceTrackGeographicMapCellTypeFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.map.racetrack.CloseLoopRaceTrackGeographicMapCellTypeFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory) a => JavaFieldOf.JFieldOf n CloseLoopRaceTrackGeographicMapCellTypeFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instanceC :: CloseLoopRaceTrackGeographicMapCellTypeFactory
{-# NOINLINE instanceC #-}
instanceC = unsafePerformIO ((new_))

newRecord_ :: IO CloseLoopRaceTrackGeographicMapCellTypeFactory
newRecord_ = do
    base <- RaceTrackGeographicMapCellTypeFactory.newRecord_
    let header_ = base.header_
    let this = CloseLoopRaceTrackGeographicMapCellTypeFactory header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: CloseLoopRaceTrackGeographicMapCellTypeFactory -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (CloseLoopRaceTrackGeographicMapCellTypeFactory)
getInstance = do
        jpure (CloseLoopRaceTrackGeographicMapCellTypeFactory.instanceC)

new_ :: IO CloseLoopRaceTrackGeographicMapCellTypeFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CloseLoopRaceTrackGeographicMapCellTypeFactory -> IO ()
init_ this = do
        RaceTrackGeographicMapCellTypeFactory.init_ this.base
        initFields_ this
        jset (this).base.eMPTY_CELL_TYPE ((jget (javaCast ((jio (EmptyRaceRaceTrackGeographicMapCellTypeFactory.getInstance))) :: RaceTrackGeographicMapCellTypeFactory.RaceTrackGeographicMapCellTypeFactory).eMPTY_CELL_TYPE))
        jset (this).base.eASY_CELL_TYPE ((jget (this).base.eMPTY_CELL_TYPE))
        jset (this).base.fINISH_LINE_ROAD_CELL_TYPE ((javaCast (jget (this).base.sTART_LINE_ROAD_CELL_TYPE) :: GeographicMapCellType.GeographicMapCellType))
        pure ()



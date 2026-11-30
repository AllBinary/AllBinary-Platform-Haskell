{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer
module SensorActionFactory where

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
import qualified SensorAction -- same package or java.lang

default (Int, Int64, Double)

data SensorActionFactory = SensorActionFactory
    { header_ :: JavaHeader
    , aTTACK :: IORef (SensorAction.SensorAction)
    , eVADE :: IORef (SensorAction.SensorAction)
    }

instance JavaNull SensorActionFactory where
    javaNull = javaNullRecord "SensorActionFactory"

instance JavaEquals SensorActionFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SensorActionFactory where
    (==) = jrecordEquals

instance JavaObjectClass SensorActionFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.SensorActionFactory"

instance (a ~ (SensorAction.SensorAction)) => JavaFieldOf.JFieldOf "aTTACK" SensorActionFactory a where
    jfieldOf object = object.aTTACK

instance (a ~ (SensorAction.SensorAction)) => JavaFieldOf.JFieldOf "eVADE" SensorActionFactory a where
    jfieldOf object = object.eVADE

instance_ :: SensorActionFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO SensorActionFactory
newRecord_ = do
    header_ <- newJavaHeader
    aTTACK <- newIORef javaNull
    eVADE <- newIORef javaNull
    let this = SensorActionFactory header_ aTTACK eVADE
    jregisterLevel header_ this
    pure this

initFields_ :: SensorActionFactory -> IO ()
initFields_ this = do
    jset this.aTTACK =<< (SensorAction.new_1 "Attack")
    jset this.eVADE =<< (SensorAction.new_1 "Evade")
    pure ()


getInstance :: IO (SensorActionFactory)
getInstance = do
        jpure (SensorActionFactory.instance_)

new_ :: IO SensorActionFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: SensorActionFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



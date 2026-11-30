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
-- package org.allbinary.ag.game.vector
module HealthVectorData where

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

data HealthVectorData = HealthVectorData
    { header_ :: JavaHeader
    }

instance JavaNull HealthVectorData where
    javaNull = javaNullRecord "HealthVectorData"

instance JavaEquals HealthVectorData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HealthVectorData where
    (==) = jrecordEquals

instance JavaObjectClass HealthVectorData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.ag.game.vector.HealthVectorData"

points :: IORef (JavaArray (JavaArray (JavaArray (Int))))
{-# NOINLINE points #-}
points = unsafePerformIO (newIORef ((jarrayFromList [(jarrayFromList [(jarrayFromList [2, 1] :: JavaArray Int), (jarrayFromList [3, 2] :: JavaArray Int), (jarrayFromList [3, 2] :: JavaArray Int), (jarrayFromList [4, 1] :: JavaArray Int), (jarrayFromList [4, 1] :: JavaArray Int), (jarrayFromList [5, 1] :: JavaArray Int), (jarrayFromList [5, 1] :: JavaArray Int), (jarrayFromList [6, 2] :: JavaArray Int), (jarrayFromList [6, 2] :: JavaArray Int), (jarrayFromList [6, 3] :: JavaArray Int), (jarrayFromList [6, 3] :: JavaArray Int), (jarrayFromList [3, 6] :: JavaArray Int), (jarrayFromList [3, 6] :: JavaArray Int), (jarrayFromList [0, 3] :: JavaArray Int), (jarrayFromList [0, 3] :: JavaArray Int), (jarrayFromList [0, 2] :: JavaArray Int), (jarrayFromList [0, 2] :: JavaArray Int), (jarrayFromList [1, 1] :: JavaArray Int), (jarrayFromList [1, 1] :: JavaArray Int), (jarrayFromList [2, 1] :: JavaArray Int), (jarrayFromList [1000, 1000] :: JavaArray Int)] :: JavaArray (JavaArray Int))] :: JavaArray (JavaArray (JavaArray Int)))))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO HealthVectorData
newRecord_ = do
    header_ <- newJavaHeader
    let this = HealthVectorData header_
    jregisterLevel header_ this
    pure this

initFields_ :: HealthVectorData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO HealthVectorData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: HealthVectorData -> IO ()
init_ this = do
    initFields_ this



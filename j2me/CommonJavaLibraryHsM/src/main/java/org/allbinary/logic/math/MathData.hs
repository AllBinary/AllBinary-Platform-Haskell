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
-- package org.allbinary.logic.math
module MathData where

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
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified CommonSeps -- org.allbinary.string.CommonSeps

default (Int, Int64, Double)

data MathData = MathData
    { header_ :: JavaHeader
    , eQUALS :: IORef (String)
    , pLUS :: IORef (String)
    , gREATER_THAN :: IORef (String)
    , mINUS :: IORef (String)
    , dIVIDE :: IORef (String)
    , mULTIPLY :: IORef (String)
    }

instance JavaNull MathData where
    javaNull = javaNullRecord "MathData"

instance JavaEquals MathData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MathData where
    (==) = jrecordEquals

instance JavaObjectClass MathData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.math.MathData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eQUALS" MathData a where
    jfieldOf object = object.eQUALS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLUS" MathData a where
    jfieldOf object = object.pLUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gREATER_THAN" MathData a where
    jfieldOf object = object.gREATER_THAN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mINUS" MathData a where
    jfieldOf object = object.mINUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dIVIDE" MathData a where
    jfieldOf object = object.dIVIDE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mULTIPLY" MathData a where
    jfieldOf object = object.mULTIPLY

instance_ :: MathData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MathData
newRecord_ = do
    header_ <- newJavaHeader
    eQUALS <- newIORef ""
    pLUS <- newIORef ""
    gREATER_THAN <- newIORef ""
    mINUS <- newIORef ""
    dIVIDE <- newIORef ""
    mULTIPLY <- newIORef ""
    let this = MathData header_ eQUALS pLUS gREATER_THAN mINUS dIVIDE mULTIPLY
    jregisterLevel header_ this
    pure this

initFields_ :: MathData -> IO ()
initFields_ this = do
    jset this.pLUS ("+")
    jset this.gREATER_THAN (">")
    pure ()


getInstance :: IO (MathData)
getInstance = do
        jpure (MathData.instance_)

new_ :: IO MathData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MathData -> IO ()
init_ this = do
        initFields_ this
        commonSeps <- (CommonSeps.getInstance)
        jset (this).eQUALS ((jget (commonSeps).eQUALS))
        jset (this).mINUS ((jget (commonSeps).dASH))
        jset (this).dIVIDE ((jget (commonSeps).fORWARD_SLASH))
        jset (this).mULTIPLY ((jget ((jio (CommonPhoneStrings.getInstance))).sTAR))
        pure ()



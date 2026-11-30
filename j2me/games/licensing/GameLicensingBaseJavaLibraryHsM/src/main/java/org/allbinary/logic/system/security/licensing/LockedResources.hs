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
-- package org.allbinary.logic.system.security.licensing
module LockedResources where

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

data LockedResources = LockedResources
    { header_ :: JavaHeader
    , lOCKED_DEMO_GAME_FEATURE_RESOURCE :: IORef (String)
    }

instance JavaNull LockedResources where
    javaNull = javaNullRecord "LockedResources"

instance JavaEquals LockedResources where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LockedResources where
    (==) = jrecordEquals

instance JavaObjectClass LockedResources where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.security.licensing.LockedResources"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOCKED_DEMO_GAME_FEATURE_RESOURCE" LockedResources a where
    jfieldOf object = object.lOCKED_DEMO_GAME_FEATURE_RESOURCE

instance_ :: LockedResources
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO LockedResources
newRecord_ = do
    header_ <- newJavaHeader
    lOCKED_DEMO_GAME_FEATURE_RESOURCE <- newIORef ""
    let this = LockedResources header_ lOCKED_DEMO_GAME_FEATURE_RESOURCE
    jregisterLevel header_ this
    pure this

initFields_ :: LockedResources -> IO ()
initFields_ this = do
    jset this.lOCKED_DEMO_GAME_FEATURE_RESOURCE ("/locked_demo_game_feature_64_by_64.png")
    pure ()

new_ :: IO LockedResources
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LockedResources -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (LockedResources)
getInstance = do
        jpure (LockedResources.instance_)



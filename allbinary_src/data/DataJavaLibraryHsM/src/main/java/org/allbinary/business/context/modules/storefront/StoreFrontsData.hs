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
-- package org.allbinary.business.context.modules.storefront
module StoreFrontsData where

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

data StoreFrontsData = StoreFrontsData
    { header_ :: JavaHeader
    , tYPE :: IORef (String)
    , rETAIL :: IORef (String)
    , sUBSCRIPTION :: IORef (String)
    , aUCTION :: IORef (String)
    , nEWS :: IORef (String)
    , bLOG :: IORef (String)
    , fORUM :: IORef (String)
    }

instance JavaNull StoreFrontsData where
    javaNull = javaNullRecord "StoreFrontsData"

instance JavaEquals StoreFrontsData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreFrontsData where
    (==) = jrecordEquals

instance JavaObjectClass StoreFrontsData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.context.modules.storefront.StoreFrontsData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tYPE" StoreFrontsData a where
    jfieldOf object = object.tYPE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rETAIL" StoreFrontsData a where
    jfieldOf object = object.rETAIL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sUBSCRIPTION" StoreFrontsData a where
    jfieldOf object = object.sUBSCRIPTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aUCTION" StoreFrontsData a where
    jfieldOf object = object.aUCTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nEWS" StoreFrontsData a where
    jfieldOf object = object.nEWS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bLOG" StoreFrontsData a where
    jfieldOf object = object.bLOG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fORUM" StoreFrontsData a where
    jfieldOf object = object.fORUM

instance_ :: StoreFrontsData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO StoreFrontsData
newRecord_ = do
    header_ <- newJavaHeader
    tYPE <- newIORef ""
    rETAIL <- newIORef ""
    sUBSCRIPTION <- newIORef ""
    aUCTION <- newIORef ""
    nEWS <- newIORef ""
    bLOG <- newIORef ""
    fORUM <- newIORef ""
    let this = StoreFrontsData header_ tYPE rETAIL sUBSCRIPTION aUCTION nEWS bLOG fORUM
    jregisterLevel header_ this
    pure this

initFields_ :: StoreFrontsData -> IO ()
initFields_ this = do
    jset this.tYPE ("STOREFRONTS_TYPE")
    jset this.rETAIL ("STOREFRONTS_RETAIL")
    jset this.sUBSCRIPTION ("STOREFRONTS_SUBSCRIPTION")
    jset this.aUCTION ("STOREFRONTS_AUCTION")
    jset this.nEWS ("STOREFRONTS_NEWS")
    jset this.bLOG ("STOREFRONTS_BLOG")
    jset this.fORUM ("STOREFRONTS_FORUM")
    pure ()

new_ :: IO StoreFrontsData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StoreFrontsData -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (StoreFrontsData)
getInstance = do
        jpure (StoreFrontsData.instance_)



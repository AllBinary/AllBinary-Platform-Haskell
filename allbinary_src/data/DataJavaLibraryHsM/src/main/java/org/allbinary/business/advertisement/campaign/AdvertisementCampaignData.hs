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
-- package org.allbinary.business.advertisement.campaign
module AdvertisementCampaignData where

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

data AdvertisementCampaignData = AdvertisementCampaignData
    { header_ :: JavaHeader
    , nAME :: IORef (String)
    , dESCRIPTION :: IORef (String)
    , cONFIG :: IORef (String)
    }

instance JavaNull AdvertisementCampaignData where
    javaNull = javaNullRecord "AdvertisementCampaignData"

instance JavaEquals AdvertisementCampaignData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdvertisementCampaignData where
    (==) = jrecordEquals

instance JavaObjectClass AdvertisementCampaignData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" AdvertisementCampaignData a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dESCRIPTION" AdvertisementCampaignData a where
    jfieldOf object = object.dESCRIPTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cONFIG" AdvertisementCampaignData a where
    jfieldOf object = object.cONFIG

instance_ :: AdvertisementCampaignData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AdvertisementCampaignData
newRecord_ = do
    header_ <- newJavaHeader
    nAME <- newIORef ""
    dESCRIPTION <- newIORef ""
    cONFIG <- newIORef ""
    let this = AdvertisementCampaignData header_ nAME dESCRIPTION cONFIG
    jregisterLevel header_ this
    pure this

initFields_ :: AdvertisementCampaignData -> IO ()
initFields_ this = do
    jset this.nAME ("ADVERTISEMENTCAMPAIGN_NAME")
    jset this.dESCRIPTION ("ADVERTISEMENTCAMPAIGN_DESCRIPTION")
    jset this.cONFIG ("ADVERTISEMENTCAMPAIGN_CONFIG")
    pure ()


getInstance :: IO (AdvertisementCampaignData)
getInstance = do
        jpure (AdvertisementCampaignData.instance_)

new_ :: IO AdvertisementCampaignData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdvertisementCampaignData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



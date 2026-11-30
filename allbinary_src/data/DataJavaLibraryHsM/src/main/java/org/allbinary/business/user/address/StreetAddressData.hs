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
-- package org.allbinary.business.user.address
module StreetAddressData where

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

data StreetAddressData = StreetAddressData
    { header_ :: JavaHeader
    }

instance JavaNull StreetAddressData where
    javaNull = javaNullRecord "StreetAddressData"

instance JavaEquals StreetAddressData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StreetAddressData where
    (==) = jrecordEquals

instance JavaObjectClass StreetAddressData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.address.StreetAddressData"

mAX :: Int
mAX = 255

mIN :: Int
mIN = 0

fORM :: String
fORM = "FORM"

sTATES :: String
sTATES = "STATES"

nUMBEROFADDRESSES :: String
nUMBEROFADDRESSES = "STREETADDRESS_NUMBEROFADDRESSES"

iD :: String
iD = "STREETADDRESS_ID"

dEFAULT :: String
dEFAULT = "STREETADDRESS_DEFAULT_ADDRESS"

aDDRESS :: String
aDDRESS = "STREETADDRESS_ADDRESS"

nAME :: String
nAME = "STREETADDRESS_NAME"

sTREET :: String
sTREET = "STREETADDRESS_STREET"

cITY :: String
cITY = "STREETADDRESS_CITY"

sTATE :: String
sTATE = "STREETADDRESS_STATE"

cODE :: String
cODE = "STREETADDRESS_CODE"

cOUNTRY :: String
cOUNTRY = "STREETADDRESS_COUNTRY"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO StreetAddressData
newRecord_ = do
    header_ <- newJavaHeader
    let this = StreetAddressData header_
    jregisterLevel header_ this
    pure this

initFields_ :: StreetAddressData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO StreetAddressData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StreetAddressData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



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
-- package org.allbinary.logic.communication.ftp.configuration
module FtpConfigurationData where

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

data FtpConfigurationData = FtpConfigurationData
    { header_ :: JavaHeader
    }

instance JavaNull FtpConfigurationData where
    javaNull = javaNullRecord "FtpConfigurationData"

instance JavaEquals FtpConfigurationData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FtpConfigurationData where
    (==) = jrecordEquals

instance JavaObjectClass FtpConfigurationData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData"

nAME :: String
nAME = "FTP_NAME"

sERVER :: String
sERVER = "FTP_SERVER"

pATH :: String
pATH = "FTP_PATH"

uSERNAME :: String
uSERNAME = "FTP_USERNAME"

pASSWORD :: String
pASSWORD = "FTP_PASSWORD"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO FtpConfigurationData
newRecord_ = do
    header_ <- newJavaHeader
    let this = FtpConfigurationData header_
    jregisterLevel header_ this
    pure this

initFields_ :: FtpConfigurationData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO FtpConfigurationData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: FtpConfigurationData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



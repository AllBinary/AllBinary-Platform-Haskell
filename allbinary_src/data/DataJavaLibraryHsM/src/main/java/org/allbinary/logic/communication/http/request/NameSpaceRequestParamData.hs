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
-- package org.allbinary.logic.communication.http.request
module NameSpaceRequestParamData where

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

data NameSpaceRequestParamData = NameSpaceRequestParamData
    { header_ :: JavaHeader
    }

instance JavaNull NameSpaceRequestParamData where
    javaNull = javaNullRecord "NameSpaceRequestParamData"

instance JavaEquals NameSpaceRequestParamData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NameSpaceRequestParamData where
    (==) = jrecordEquals

instance JavaObjectClass NameSpaceRequestParamData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData"

nAME :: String
nAME = "NAMESPACE_REQUESTDATA_NAME"

vALUE :: String
vALUE = "INPUT_VALUE"

pROPERTIES :: String
pROPERTIES = "_PROPERTIES_"

sEP :: String
sEP = "_DOT_"

pROPERTIESSEPARATOR :: String
pROPERTIESSEPARATOR = "_PROPDOT_"

dOCUMENT :: String
dOCUMENT = "NAMESPACE_REQUESTDATA_DOCUMENT"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NameSpaceRequestParamData
newRecord_ = do
    header_ <- newJavaHeader
    let this = NameSpaceRequestParamData header_
    jregisterLevel header_ this
    pure this

initFields_ :: NameSpaceRequestParamData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NameSpaceRequestParamData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NameSpaceRequestParamData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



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
-- package org.allbinary.business.user.commerce.inventory.item.permission
module PermissionItemData where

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

data PermissionItemData = PermissionItemData
    { header_ :: JavaHeader
    }

instance JavaNull PermissionItemData where
    javaNull = javaNullRecord "PermissionItemData"

instance JavaEquals PermissionItemData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PermissionItemData where
    (==) = jrecordEquals

instance JavaObjectClass PermissionItemData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData"

wHO :: String
wHO = "PERMISSIONSITEM_WHO"

wHAT :: String
wHAT = "PERMISSIONSITEM_WHAT"

tYPE :: String
tYPE = "PERMISSIONSITEM_TYPE"

sTART_TIME :: String
sTART_TIME = "PERMISSIONSITEM_START_TIME"

eND_TIME :: String
eND_TIME = "PERMISSIONSITEM_END_TIME"

rEMOTE_ADDR :: String
rEMOTE_ADDR = "PERMISSIONSITEM_REMOTE_ADDR"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PermissionItemData
newRecord_ = do
    header_ <- newJavaHeader
    let this = PermissionItemData header_
    jregisterLevel header_ this
    pure this

initFields_ :: PermissionItemData -> IO ()
initFields_ this = do
    pure ()

new_ :: IO PermissionItemData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PermissionItemData -> IO ()
init_ this = do
    initFields_ this



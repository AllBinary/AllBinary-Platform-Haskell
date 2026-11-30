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
-- package org.allbinary.business.user.commerce.shipping.modules
module UpsShippingModule where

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
import qualified OrderInterface -- org.allbinary.business.user.commerce.inventory.order.OrderInterface
import qualified Money -- org.allbinary.business.user.commerce.money.Money
import qualified ShippingInterface

default (Int, Int64, Double)

-- implements ShippingInterface
data UpsShippingModule = UpsShippingModule
    { header_ :: JavaHeader
    , name :: IORef (String)
    , description :: IORef (String)
    }

instance JavaNull UpsShippingModule where
    javaNull = javaNullRecord "UpsShippingModule"

instance JavaEquals UpsShippingModule where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UpsShippingModule where
    (==) = jrecordEquals

instance JavaObjectClass UpsShippingModule where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.shipping.modules.UpsShippingModule"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" UpsShippingModule a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "description" UpsShippingModule a where
    jfieldOf object = object.description

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO UpsShippingModule
newRecord_ = do
    header_ <- newJavaHeader
    name <- newIORef ""
    description <- newIORef ""
    let this = UpsShippingModule header_ name description
    jregisterLevel header_ this
    ShippingInterface.registerInterface_ header_
    jregisterMethod header_ "getCost" (\() -> getCost_impl this)
    jregisterMethod header_ "getDescription" (\() -> getDescription_impl this)
    jregisterMethod header_ "getName" (\() -> getName_impl this)
    pure this

initFields_ :: UpsShippingModule -> IO ()
initFields_ this = do
    jset this.name ("UPS")
    jset this.description ("Brown Mail")
    pure ()

new_ :: IO UpsShippingModule
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: UpsShippingModule -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getCost :: (JavaObjectClass this_) => this_ -> OrderInterface.OrderInterface -> IO (Money.Money)
getCost object_ a1 = jmethod object_ "getCost" (\() -> (getCost_impl (javaCast object_ :: UpsShippingModule))) () a1

getCost_super :: (JavaObjectClass this_) => this_ -> OrderInterface.OrderInterface -> IO (Money.Money)
getCost_super object_ a1 = (getCost_impl (javaCast object_ :: UpsShippingModule)) a1

getCost_impl :: UpsShippingModule -> OrderInterface.OrderInterface -> IO (Money.Money)
getCost_impl this order = do
        (Money.new_)


getDescription :: (JavaObjectClass this_) => this_ -> IO (String)
getDescription object_ = jmethod object_ "getDescription" (\() -> (getDescription_impl (javaCast object_ :: UpsShippingModule))) ()

getDescription_super :: (JavaObjectClass this_) => this_ -> IO (String)
getDescription_super object_ = (getDescription_impl (javaCast object_ :: UpsShippingModule))

getDescription_impl :: UpsShippingModule -> IO (String)
getDescription_impl this = do
        jpure ((jget (this).description))


getName :: (JavaObjectClass this_) => this_ -> IO (String)
getName object_ = jmethod object_ "getName" (\() -> (getName_impl (javaCast object_ :: UpsShippingModule))) ()

getName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getName_super object_ = (getName_impl (javaCast object_ :: UpsShippingModule))

getName_impl :: UpsShippingModule -> IO (String)
getName_impl this = do
        jpure ((jget (this).name))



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
-- package org.allbinary.business.user.commerce.money.payment.gateway
module PaymentGatewayPageData where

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
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data PaymentGatewayPageData = PaymentGatewayPageData
    { header_ :: JavaHeader
    , mAKEPAYMENT :: IORef (String)
    , cHECKOUT :: IORef (String)
    , sHIPPING :: IORef (String)
    , sHIPPINGADDRESS :: IORef (String)
    , sHIPPINGADDRESSACTION :: IORef (String)
    , bILLINGADDRESS :: IORef (String)
    , pAYMENT :: IORef (String)
    , aUTHORIZE :: IORef (String)
    , fINISH :: IORef (String)
    }

instance JavaNull PaymentGatewayPageData where
    javaNull = javaNullRecord "PaymentGatewayPageData"

instance JavaEquals PaymentGatewayPageData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PaymentGatewayPageData where
    (==) = jrecordEquals

instance JavaObjectClass PaymentGatewayPageData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mAKEPAYMENT" PaymentGatewayPageData a where
    jfieldOf object = object.mAKEPAYMENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cHECKOUT" PaymentGatewayPageData a where
    jfieldOf object = object.cHECKOUT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sHIPPING" PaymentGatewayPageData a where
    jfieldOf object = object.sHIPPING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sHIPPINGADDRESS" PaymentGatewayPageData a where
    jfieldOf object = object.sHIPPINGADDRESS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sHIPPINGADDRESSACTION" PaymentGatewayPageData a where
    jfieldOf object = object.sHIPPINGADDRESSACTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bILLINGADDRESS" PaymentGatewayPageData a where
    jfieldOf object = object.bILLINGADDRESS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAYMENT" PaymentGatewayPageData a where
    jfieldOf object = object.pAYMENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aUTHORIZE" PaymentGatewayPageData a where
    jfieldOf object = object.aUTHORIZE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fINISH" PaymentGatewayPageData a where
    jfieldOf object = object.fINISH

eXTENSION :: String
eXTENSION = ".jsp"

nAME :: String
nAME = (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)

fORWARDMAKEPAYMENT :: String
fORWARDMAKEPAYMENT = "MakePayment.jsp"

pAYMENTOPTIONS :: String
pAYMENTOPTIONS = ("PaymentOptions" ++ PaymentGatewayPageData.eXTENSION)

sTARTCHECKOUT :: String
sTARTCHECKOUT = ("StartCheckout" ++ PaymentGatewayPageData.eXTENSION)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PaymentGatewayPageData
newRecord_ = do
    header_ <- newJavaHeader
    mAKEPAYMENT <- newIORef ""
    cHECKOUT <- newIORef ""
    sHIPPING <- newIORef ""
    sHIPPINGADDRESS <- newIORef ""
    sHIPPINGADDRESSACTION <- newIORef ""
    bILLINGADDRESS <- newIORef ""
    pAYMENT <- newIORef ""
    aUTHORIZE <- newIORef ""
    fINISH <- newIORef ""
    let this = PaymentGatewayPageData header_ mAKEPAYMENT cHECKOUT sHIPPING sHIPPINGADDRESS sHIPPINGADDRESSACTION bILLINGADDRESS pAYMENT aUTHORIZE fINISH
    jregisterLevel header_ this
    pure this

initFields_ :: PaymentGatewayPageData -> IO ()
initFields_ this = do
    pure ()

new_2 :: String -> String -> IO PaymentGatewayPageData
new_2 location paymentMethod = do
    this <- newRecord_
    init_2 this location paymentMethod
    pure this

init_2 :: PaymentGatewayPageData -> String -> String -> IO ()
init_2 this location paymentMethod = do
        initFields_ this
        paymentMethodString <- jpure ((PaymentGatewayPageData.nAME ++ paymentMethod))
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer location)
        Control.Monad.void (StringMaker.append stringBuffer "MakePayment")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.mAKEPAYMENT (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "Checkout")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.cHECKOUT (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "Shipping")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.sHIPPING (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "ShippingAddress")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.sHIPPINGADDRESS (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "ShippingAddressAction")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.sHIPPINGADDRESSACTION (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "BillingAddress")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.bILLINGADDRESS (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "Payment")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.pAYMENT (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "Authorize")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.aUTHORIZE (assignedValue)
        Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
        Control.Monad.void (StringMaker.append stringBuffer paymentMethodString)
        Control.Monad.void (StringMaker.append stringBuffer "PaymentFinish")
        Control.Monad.void (StringMaker.append stringBuffer (PaymentGatewayPageData.eXTENSION))
        assignedValue <- (StringMaker.toString stringBuffer)
        jset this.fINISH (assignedValue)
        pure ()



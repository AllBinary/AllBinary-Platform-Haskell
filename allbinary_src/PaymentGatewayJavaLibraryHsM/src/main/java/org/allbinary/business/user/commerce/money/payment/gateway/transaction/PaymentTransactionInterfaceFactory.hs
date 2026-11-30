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
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
module PaymentTransactionInterfaceFactory where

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
import qualified PaymentTransactionInterfaceFactoryInterface -- same package or java.lang
import qualified PaymentTransactionInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified OrderHistory -- org.allbinary.business.user.commerce.inventory.order.OrderHistory
import qualified PaymentType -- org.allbinary.business.user.commerce.money.payment.types.PaymentType
import qualified PaymentTypeUtil -- org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data PaymentTransactionInterfaceFactory = PaymentTransactionInterfaceFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull PaymentTransactionInterfaceFactory where
    javaNull = javaNullRecord "PaymentTransactionInterfaceFactory"

instance JavaEquals PaymentTransactionInterfaceFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PaymentTransactionInterfaceFactory where
    (==) = jrecordEquals

instance JavaObjectClass PaymentTransactionInterfaceFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PaymentTransactionInterfaceFactory a where
    jfieldOf object = object.logUtil

instance_ :: PaymentTransactionInterfaceFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PaymentTransactionInterfaceFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = PaymentTransactionInterfaceFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: PaymentTransactionInterfaceFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (PaymentTransactionInterfaceFactory)
getInstance_j0 = do
        jpure (PaymentTransactionInterfaceFactory.instance_)

new_ :: IO PaymentTransactionInterfaceFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PaymentTransactionInterfaceFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j1 :: (JavaObjectClass this_) => this_ -> OrderHistory.OrderHistory -> IO (PaymentTransactionInterface.PaymentTransactionInterface)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: PaymentTransactionInterfaceFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> OrderHistory.OrderHistory -> IO (PaymentTransactionInterface.PaymentTransactionInterface)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: PaymentTransactionInterfaceFactory)) a1

getInstance_j1_impl :: PaymentTransactionInterfaceFactory -> OrderHistory.OrderHistory -> IO (PaymentTransactionInterface.PaymentTransactionInterface)
getInstance_j1_impl this orderReview = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).pAYMENTERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to generate test data" this (jget (commonStrings).gET_INSTANCE) e)
            javaThrow (e)
            ) $ do
            gatewayName <- (OrderHistory.getPaymentMethod orderReview)
            when (gatewayName /= javaNull) $ do
                paymentType <- (fmap (\value_ -> javaCast value_ :: PaymentType.PaymentType) (PaymentTypeUtil.get ((jio (PaymentTypeUtil.getInstance))) gatewayName))
                paymentTransactionInterfaceFactoryInterface <- (PaymentType.getPaymentTransactionInterfaceFactoryInterface paymentType)
                paymentTransactionInterface <- (PaymentTransactionInterfaceFactoryInterface.getInstance paymentTransactionInterfaceFactoryInterface orderReview)
                javaReturn (paymentTransactionInterface)
            javaThrow ((JavaException "Exception" (("Failed to create PaymentTransactionInterface: " ++ "GatewayName is: ") ++ gatewayName)))

-- The Java overloads of getInstance by their parameter count
class JArity_PaymentTransactionInterfaceFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (PaymentTransactionInterfaceFactory)) => JArity_PaymentTransactionInterfaceFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (OrderHistory.OrderHistory), r_ ~ (PaymentTransactionInterface.PaymentTransactionInterface)) => JArity_PaymentTransactionInterfaceFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1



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
module PaymentGatewayView where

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
import qualified PaymentGatewayInterface -- same package or java.lang
import qualified PaymentGatewayMapping -- same package or java.lang
import qualified PaymentGatewayData -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified ModDomHelper -- org.allbinary.data.tree.dom.ModDomHelper
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements DomNodeInterface
data PaymentGatewayView = PaymentGatewayView
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , paymentGatewayInterface :: IORef (PaymentGatewayInterface.PaymentGatewayInterface)
    }

instance JavaNull PaymentGatewayView where
    javaNull = javaNullRecord "PaymentGatewayView"

instance JavaEquals PaymentGatewayView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PaymentGatewayView where
    (==) = jrecordEquals

instance JavaObjectClass PaymentGatewayView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PaymentGatewayView a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" PaymentGatewayView a where
    jfieldOf object = object.commonStrings

instance (a ~ (PaymentGatewayInterface.PaymentGatewayInterface)) => JavaFieldOf.JFieldOf "paymentGatewayInterface" PaymentGatewayView a where
    jfieldOf object = object.paymentGatewayInterface

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PaymentGatewayView
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    paymentGatewayInterface <- newIORef javaNull
    let this = PaymentGatewayView header_ logUtil commonStrings paymentGatewayInterface
    jregisterLevel header_ this
    DomNodeInterface.registerInterface_ header_
    jregisterMethod header_ "getPaymentGatewayInterface" (\() -> getPaymentGatewayInterface_impl this)
    jregisterMethod header_ "toHashMap" (\() -> toHashMap_impl this)
    jregisterMethod header_ "toXmlNode" (\() -> toXmlNode_impl this)
    pure this

initFields_ :: PaymentGatewayView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: PaymentGatewayInterface.PaymentGatewayInterface -> IO PaymentGatewayView
new_1 paymentGatewayInterface = do
    this <- newRecord_
    init_1 this paymentGatewayInterface
    pure this

init_1 :: PaymentGatewayView -> PaymentGatewayInterface.PaymentGatewayInterface -> IO ()
init_1 this paymentGatewayInterface = do
        initFields_ this
        jset (this).paymentGatewayInterface (paymentGatewayInterface)
        pure ()


getPaymentGatewayInterface :: (JavaObjectClass this_) => this_ -> IO (PaymentGatewayInterface.PaymentGatewayInterface)
getPaymentGatewayInterface object_ = jmethod object_ "getPaymentGatewayInterface" (\() -> (getPaymentGatewayInterface_impl (javaCast object_ :: PaymentGatewayView))) ()

getPaymentGatewayInterface_super :: (JavaObjectClass this_) => this_ -> IO (PaymentGatewayInterface.PaymentGatewayInterface)
getPaymentGatewayInterface_super object_ = (getPaymentGatewayInterface_impl (javaCast object_ :: PaymentGatewayView))

getPaymentGatewayInterface_impl :: PaymentGatewayView -> IO (PaymentGatewayInterface.PaymentGatewayInterface)
getPaymentGatewayInterface_impl this = do
        jpure ((jget (this).paymentGatewayInterface))


-- throws Exception
toHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap object_ = jmethod object_ "toHashMap" (\() -> (toHashMap_impl (javaCast object_ :: PaymentGatewayView))) ()

toHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap_super object_ = (toHashMap_impl (javaCast object_ :: PaymentGatewayView))

toHashMap_impl :: PaymentGatewayView -> IO (HashMap.HashMap)
toHashMap_impl this = do
        hashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        jpure (hashMap)


-- throws Exception
toXmlNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode object_ a1 = jmethod object_ "toXmlNode" (\() -> (toXmlNode_impl (javaCast object_ :: PaymentGatewayView))) () a1

toXmlNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode_super object_ a1 = (toXmlNode_impl (javaCast object_ :: PaymentGatewayView)) a1

toXmlNode_impl :: PaymentGatewayView -> Document.Document -> IO (Node.Node)
toXmlNode_impl this document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).xSLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "toXmlNode" e)
            javaThrow (e)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "toXmlNode")
            hashMap <- (PaymentGatewayMapping.toHashMap ((jio (PaymentGatewayMapping.new_1 (jget (this).paymentGatewayInterface)))))
            Control.Monad.void (HashMap.putAll hashMap (jio (PaymentGatewayView.toHashMap this)))
            paymentGatewayNode <- (fmap (\value_ -> javaCast value_ :: Node.Node) (ModDomHelper.createNodeWithValueNodes document (jio (PaymentGatewayData.toString PaymentGatewayData.nAME)) hashMap))
            javaReturn (paymentGatewayNode)



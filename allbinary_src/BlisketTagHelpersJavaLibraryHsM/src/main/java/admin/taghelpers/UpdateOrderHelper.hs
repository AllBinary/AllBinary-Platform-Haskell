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
-- package admin.taghelpers
module UpdateOrderHelper (module UpdateOrderHelper, module TagHelper) where

import TagHelper hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, update, update_super, update_impl, logUtil, request, entryId, orderId, userName, storeName, shipDate, orderDate, transDate, cancelDate, status, paymentMethod, name, type_, expiration, number, encryption, billingName, billingStreet, billingCity, billingState, billingCode, billingCountry, shippingName, shippingStreet, shippingCity, shippingState, shippingCode, shippingCountry, shippingMethodName, subTotal, shippingCost, tax, total, special, userComment, userCancelComment, storeComment, storeCancelComment)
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
import qualified BasicArrayList -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified OrderHistoryEntity -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified UserData -- org.allbinary.business.user.UserData
import qualified BillingAddressData -- org.allbinary.business.user.address.BillingAddressData
import qualified ShippingAddressData -- org.allbinary.business.user.address.ShippingAddressData
import qualified OrderData -- org.allbinary.business.user.commerce.inventory.order.OrderData
import qualified OrderHistoryData -- org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
import qualified PaymentData -- org.allbinary.business.user.commerce.money.payment.PaymentData
import qualified ShippingMethodData -- org.allbinary.business.user.commerce.shipping.ShippingMethodData
import qualified OrderHistoryEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TagHelper

default (Int, Int64, Double)

data UpdateOrderHelper = UpdateOrderHelper
    { header_ :: JavaHeader
    , base :: TagHelper.TagHelper
    , logUtil :: IORef (LogUtil.LogUtil)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , entryId :: IORef (String)
    , orderId :: IORef (String)
    , userName :: IORef (String)
    , storeName :: IORef (String)
    , shipDate :: IORef (String)
    , orderDate :: IORef (String)
    , transDate :: IORef (String)
    , cancelDate :: IORef (String)
    , status :: IORef (String)
    , paymentMethod :: IORef (String)
    , name :: IORef (String)
    , type_ :: IORef (String)
    , expiration :: IORef (String)
    , number :: IORef (String)
    , encryption :: IORef (String)
    , billingName :: IORef (String)
    , billingStreet :: IORef (String)
    , billingCity :: IORef (String)
    , billingState :: IORef (String)
    , billingCode :: IORef (String)
    , billingCountry :: IORef (String)
    , shippingName :: IORef (String)
    , shippingStreet :: IORef (String)
    , shippingCity :: IORef (String)
    , shippingState :: IORef (String)
    , shippingCode :: IORef (String)
    , shippingCountry :: IORef (String)
    , shippingMethodName :: IORef (String)
    , subTotal :: IORef (String)
    , shippingCost :: IORef (String)
    , tax :: IORef (String)
    , total :: IORef (String)
    , special :: IORef (String)
    , userComment :: IORef (String)
    , userCancelComment :: IORef (String)
    , storeComment :: IORef (String)
    , storeCancelComment :: IORef (String)
    }

instance JavaNull UpdateOrderHelper where
    javaNull = javaNullRecord "UpdateOrderHelper"

instance JavaEquals UpdateOrderHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UpdateOrderHelper where
    (==) = jrecordEquals

instance JavaObjectClass UpdateOrderHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.UpdateOrderHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TagHelper.TagHelper) a => JavaFieldOf.JFieldOf n UpdateOrderHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" UpdateOrderHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" UpdateOrderHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "entryId" UpdateOrderHelper a where
    jfieldOf object = object.entryId

instance (a ~ (String)) => JavaFieldOf.JFieldOf "orderId" UpdateOrderHelper a where
    jfieldOf object = object.orderId

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userName" UpdateOrderHelper a where
    jfieldOf object = object.userName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storeName" UpdateOrderHelper a where
    jfieldOf object = object.storeName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shipDate" UpdateOrderHelper a where
    jfieldOf object = object.shipDate

instance (a ~ (String)) => JavaFieldOf.JFieldOf "orderDate" UpdateOrderHelper a where
    jfieldOf object = object.orderDate

instance (a ~ (String)) => JavaFieldOf.JFieldOf "transDate" UpdateOrderHelper a where
    jfieldOf object = object.transDate

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cancelDate" UpdateOrderHelper a where
    jfieldOf object = object.cancelDate

instance (a ~ (String)) => JavaFieldOf.JFieldOf "status" UpdateOrderHelper a where
    jfieldOf object = object.status

instance (a ~ (String)) => JavaFieldOf.JFieldOf "paymentMethod" UpdateOrderHelper a where
    jfieldOf object = object.paymentMethod

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" UpdateOrderHelper a where
    jfieldOf object = object.name

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" UpdateOrderHelper a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "expiration" UpdateOrderHelper a where
    jfieldOf object = object.expiration

instance (a ~ (String)) => JavaFieldOf.JFieldOf "number" UpdateOrderHelper a where
    jfieldOf object = object.number

instance (a ~ (String)) => JavaFieldOf.JFieldOf "encryption" UpdateOrderHelper a where
    jfieldOf object = object.encryption

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingName" UpdateOrderHelper a where
    jfieldOf object = object.billingName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingStreet" UpdateOrderHelper a where
    jfieldOf object = object.billingStreet

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingCity" UpdateOrderHelper a where
    jfieldOf object = object.billingCity

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingState" UpdateOrderHelper a where
    jfieldOf object = object.billingState

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingCode" UpdateOrderHelper a where
    jfieldOf object = object.billingCode

instance (a ~ (String)) => JavaFieldOf.JFieldOf "billingCountry" UpdateOrderHelper a where
    jfieldOf object = object.billingCountry

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingName" UpdateOrderHelper a where
    jfieldOf object = object.shippingName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingStreet" UpdateOrderHelper a where
    jfieldOf object = object.shippingStreet

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingCity" UpdateOrderHelper a where
    jfieldOf object = object.shippingCity

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingState" UpdateOrderHelper a where
    jfieldOf object = object.shippingState

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingCode" UpdateOrderHelper a where
    jfieldOf object = object.shippingCode

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingCountry" UpdateOrderHelper a where
    jfieldOf object = object.shippingCountry

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingMethodName" UpdateOrderHelper a where
    jfieldOf object = object.shippingMethodName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "subTotal" UpdateOrderHelper a where
    jfieldOf object = object.subTotal

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shippingCost" UpdateOrderHelper a where
    jfieldOf object = object.shippingCost

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tax" UpdateOrderHelper a where
    jfieldOf object = object.tax

instance (a ~ (String)) => JavaFieldOf.JFieldOf "total" UpdateOrderHelper a where
    jfieldOf object = object.total

instance (a ~ (String)) => JavaFieldOf.JFieldOf "special" UpdateOrderHelper a where
    jfieldOf object = object.special

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userComment" UpdateOrderHelper a where
    jfieldOf object = object.userComment

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userCancelComment" UpdateOrderHelper a where
    jfieldOf object = object.userCancelComment

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storeComment" UpdateOrderHelper a where
    jfieldOf object = object.storeComment

instance (a ~ (String)) => JavaFieldOf.JFieldOf "storeCancelComment" UpdateOrderHelper a where
    jfieldOf object = object.storeCancelComment

newRecord_ :: IO UpdateOrderHelper
newRecord_ = do
    base <- TagHelper.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    request <- newIORef javaNull
    entryId <- newIORef ""
    orderId <- newIORef ""
    userName <- newIORef ""
    storeName <- newIORef ""
    shipDate <- newIORef ""
    orderDate <- newIORef ""
    transDate <- newIORef ""
    cancelDate <- newIORef ""
    status <- newIORef ""
    paymentMethod <- newIORef ""
    name <- newIORef ""
    type_ <- newIORef ""
    expiration <- newIORef ""
    number <- newIORef ""
    encryption <- newIORef ""
    billingName <- newIORef ""
    billingStreet <- newIORef ""
    billingCity <- newIORef ""
    billingState <- newIORef ""
    billingCode <- newIORef ""
    billingCountry <- newIORef ""
    shippingName <- newIORef ""
    shippingStreet <- newIORef ""
    shippingCity <- newIORef ""
    shippingState <- newIORef ""
    shippingCode <- newIORef ""
    shippingCountry <- newIORef ""
    shippingMethodName <- newIORef ""
    subTotal <- newIORef ""
    shippingCost <- newIORef ""
    tax <- newIORef ""
    total <- newIORef ""
    special <- newIORef ""
    userComment <- newIORef ""
    userCancelComment <- newIORef ""
    storeComment <- newIORef ""
    storeCancelComment <- newIORef ""
    let this = UpdateOrderHelper header_ base logUtil request entryId orderId userName storeName shipDate orderDate transDate cancelDate status paymentMethod name type_ expiration number encryption billingName billingStreet billingCity billingState billingCode billingCountry shippingName shippingStreet shippingCity shippingState shippingCode shippingCountry shippingMethodName subTotal shippingCost tax total special userComment userCancelComment storeComment storeCancelComment
    jregisterLevel header_ this
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: UpdateOrderHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO UpdateOrderHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: UpdateOrderHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        TagHelper.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        Control.Monad.void (UpdateOrderHelper.getFormData this)
        pure ()


getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: UpdateOrderHelper))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: UpdateOrderHelper))

getFormData_impl :: UpdateOrderHelper -> IO (())
getFormData_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).iD))
        jset (this).entryId (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.iD))
        jset (this).orderId (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (UserData.uSERNAME))
        jset (this).userName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (StoreFrontData.getInstance))).nAME))
        jset (this).storeName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sHIPPEDDATE))
        jset (this).shipDate (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.oRDERDATE))
        jset (this).orderDate (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.tRANSDATE))
        jset (this).transDate (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.cANCELDATE))
        jset (this).cancelDate (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sTATUS))
        jset (this).status (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PaymentData.mETHOD))
        jset (this).paymentMethod (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PaymentData.nAME))
        jset (this).name (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PaymentData.tYPE))
        jset (this).type_ (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PaymentData.eXPIRATION))
        jset (this).expiration (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PaymentData.nUMBER))
        jset (this).number (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).eNCRYPTION))
        jset (this).encryption (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.nAME))
        jset (this).billingName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.sTREET))
        jset (this).billingStreet (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.cITY))
        jset (this).billingCity (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.sTATE))
        jset (this).billingState (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.cODE))
        jset (this).billingCode (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BillingAddressData.cOUNTRY))
        jset (this).billingCountry (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.nAME))
        jset (this).shippingName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.sTREET))
        jset (this).shippingStreet (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.cITY))
        jset (this).shippingCity (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.sTATE))
        jset (this).shippingState (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.cODE))
        jset (this).shippingCode (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingAddressData.cOUNTRY))
        jset (this).shippingCountry (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingMethodData.nAME))
        jset (this).shippingMethodName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sUBTOTAL))
        jset (this).subTotal (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sHIPPINGCOST))
        jset (this).shippingCost (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.tAX))
        jset (this).tax (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.tOTAL))
        jset (this).total (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).sPECIAL))
        jset (this).special (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.cUSTOMERCOMMENT))
        jset (this).userComment (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.cUSTOMERCANCELCOMMENT))
        jset (this).userCancelComment (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.sTORECOMMENT))
        jset (this).storeComment (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.sTORECANCELCOMMENT))
        jset (this).storeCancelComment (assignedValue)
        pure ()


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: UpdateOrderHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: UpdateOrderHelper))

update_impl :: UpdateOrderHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to update order table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successful update")
            orderHashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            whereHashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put orderHashMap (jget ((jio (EntryData.getInstance))).iD) (jget (this).entryId))
            Control.Monad.void (HashMap.put orderHashMap (OrderData.iD) (jget (this).orderId))
            Control.Monad.void (HashMap.put orderHashMap (UserData.uSERNAME) (jget this.userName))
            Control.Monad.void (HashMap.put orderHashMap (jget ((jio (StoreFrontData.getInstance))).nAME) (jget (this).storeName))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.sHIPPEDDATE) (jget this.shipDate))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.oRDERDATE) (jget this.orderDate))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.tRANSDATE) (jget this.transDate))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.cANCELDATE) (jget this.cancelDate))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.sTATUS) (jget this.status))
            Control.Monad.void (HashMap.put orderHashMap (PaymentData.mETHOD) (jget this.paymentMethod))
            Control.Monad.void (HashMap.put orderHashMap (PaymentData.nAME) (jget this.name))
            Control.Monad.void (HashMap.put orderHashMap (PaymentData.tYPE) (jget this.type_))
            Control.Monad.void (HashMap.put orderHashMap (PaymentData.eXPIRATION) (jget this.expiration))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.nAME) (jget this.billingName))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.sTREET) (jget this.billingStreet))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.cITY) (jget this.billingCity))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.sTATE) (jget this.billingState))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.cODE) (jget this.billingCode))
            Control.Monad.void (HashMap.put orderHashMap (BillingAddressData.cOUNTRY) (jget this.billingCountry))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.nAME) (jget this.shippingName))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.sTREET) (jget this.shippingStreet))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.cITY) (jget this.shippingCity))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.sTATE) (jget this.shippingState))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.cODE) (jget this.shippingCode))
            Control.Monad.void (HashMap.put orderHashMap (ShippingAddressData.cOUNTRY) (jget this.shippingCountry))
            Control.Monad.void (HashMap.put orderHashMap (ShippingMethodData.nAME) (jget (this).shippingMethodName))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.sUBTOTAL) (jget (this).subTotal))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.sHIPPINGCOST) (jget (this).shippingCost))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.tAX) (jget (this).tax))
            Control.Monad.void (HashMap.put orderHashMap (OrderHistoryData.tOTAL) (jget (this).total))
            Control.Monad.void (HashMap.put orderHashMap (jget ((jio (EntryData.getInstance))).sPECIAL) (jget (this).special))
            Control.Monad.void (HashMap.put orderHashMap (OrderData.cUSTOMERCOMMENT) (jget (this).userComment))
            Control.Monad.void (HashMap.put orderHashMap (OrderData.cUSTOMERCANCELCOMMENT) (jget (this).userCancelComment))
            Control.Monad.void (HashMap.put orderHashMap (OrderData.sTORECOMMENT) (jget (this).storeComment))
            Control.Monad.void (HashMap.put orderHashMap (OrderData.sTORECANCELCOMMENT) (jget (this).storeCancelComment))
            Control.Monad.void (HashMap.put whereHashMap (OrderData.iD) (jget this.orderId))
            Control.Monad.void (OrderHistoryEntity.update ((jio (OrderHistoryEntityFactory.getInstance))) whereHashMap orderHashMap)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "update()")
            javaReturn (success)



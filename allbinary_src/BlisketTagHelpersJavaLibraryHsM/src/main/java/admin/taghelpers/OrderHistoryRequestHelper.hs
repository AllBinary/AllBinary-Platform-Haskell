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
module OrderHistoryRequestHelper (module OrderHistoryRequestHelper, module TagHelper) where

import TagHelper hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, setOrderStatus_j0, setOrderStatus_j0_super, setOrderStatus_j0_impl, setOrderStatus, setOrderStatus_j1, setOrderStatus_j1_super, setOrderStatus_j1_impl, setOrderStatus, logUtil, abeClientInformation, request, id, groupId, status)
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
import qualified OrderItemsEntity -- same package or java.lang
import qualified OrderHistoryEntity -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified OrderData -- org.allbinary.business.user.commerce.inventory.order.OrderData
import qualified OrderHistory -- org.allbinary.business.user.commerce.inventory.order.OrderHistory
import qualified OrderHistoryData -- org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
import qualified OrderStatusEmail -- org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail
import qualified ShippingMethodData -- org.allbinary.business.user.commerce.shipping.ShippingMethodData
import qualified OrderHistoryEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory
import qualified OrderItemsEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified ServiceClientInformationInterfaceFactory -- org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TagHelper

default (Int, Int64, Double)

data OrderHistoryRequestHelper = OrderHistoryRequestHelper
    { header_ :: JavaHeader
    , base :: TagHelper.TagHelper
    , logUtil :: IORef (LogUtil.LogUtil)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , id :: IORef (String)
    , groupId :: IORef (String)
    , status :: IORef (String)
    }

instance JavaNull OrderHistoryRequestHelper where
    javaNull = javaNullRecord "OrderHistoryRequestHelper"

instance JavaEquals OrderHistoryRequestHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OrderHistoryRequestHelper where
    (==) = jrecordEquals

instance JavaObjectClass OrderHistoryRequestHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.OrderHistoryRequestHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TagHelper.TagHelper) a => JavaFieldOf.JFieldOf n OrderHistoryRequestHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" OrderHistoryRequestHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) => JavaFieldOf.JFieldOf "abeClientInformation" OrderHistoryRequestHelper a where
    jfieldOf object = object.abeClientInformation

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" OrderHistoryRequestHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" OrderHistoryRequestHelper a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "groupId" OrderHistoryRequestHelper a where
    jfieldOf object = object.groupId

instance (a ~ (String)) => JavaFieldOf.JFieldOf "status" OrderHistoryRequestHelper a where
    jfieldOf object = object.status

newRecord_ :: IO OrderHistoryRequestHelper
newRecord_ = do
    base <- TagHelper.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    abeClientInformation <- newIORef javaNull
    request <- newIORef javaNull
    id <- newIORef ""
    groupId <- newIORef ""
    status <- newIORef ""
    let this = OrderHistoryRequestHelper header_ base logUtil abeClientInformation request id groupId status
    jregisterLevel header_ this
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "setOrderStatus" (\() -> setOrderStatus_j0_impl this)
    jregisterMethod header_ "setOrderStatus_1" (\() -> setOrderStatus_j1_impl this)
    pure this

initFields_ :: OrderHistoryRequestHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.abeClientInformation =<< (ServiceClientInformationInterfaceFactory.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO OrderHistoryRequestHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: OrderHistoryRequestHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        TagHelper.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        Control.Monad.void (OrderHistoryRequestHelper.getFormData this)
        pure ()


getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: OrderHistoryRequestHelper))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: OrderHistoryRequestHelper))

getFormData_impl :: OrderHistoryRequestHelper -> IO (())
getFormData_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderData.iD))
        jset (this).id (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (ShippingMethodData.gROUP))
        jset (this).groupId (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sTATUS))
        jset (this).status (assignedValue)
        pure ()


setOrderStatus_j0 :: (JavaObjectClass this_) => this_ -> IO (String)
setOrderStatus_j0 object_ = jmethod object_ "setOrderStatus" (\() -> (setOrderStatus_j0_impl (javaCast object_ :: OrderHistoryRequestHelper))) ()

setOrderStatus_j0_super :: (JavaObjectClass this_) => this_ -> IO (String)
setOrderStatus_j0_super object_ = (setOrderStatus_j0_impl (javaCast object_ :: OrderHistoryRequestHelper))

setOrderStatus_j0_impl :: OrderHistoryRequestHelper -> IO (String)
setOrderStatus_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to set order status")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "setOrderStatus()" e)
            javaReturn (error)
            ) $ do
            when ((Prelude.fromEnum (Prelude.compare (jget (this).groupId) (jget ((jio (CommonPhoneStrings.getInstance))).zERO)) - 1) /= 0) $ do
                if (jio (OrderItemsEntity.isEverythingShipped ((jio (OrderItemsEntityFactory.getInstance))) (jget (this).id))) then do
                    jset (this).status (OrderHistoryData.sHIPPED)
                else do
                    jset (this).status (OrderHistoryData.pARTIALLYSHIPPED)
            success <- jpure (("Status successfully set to: " ++ (jget (this).status)))
            Control.Monad.void (OrderHistoryEntity.setStatus ((jio (OrderHistoryEntityFactory.getInstance))) (jget (this).id) (jget (this).status))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Success" this "setOrderStatus()")
            javaReturn (success)


setOrderStatus_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (String)
setOrderStatus_j1 object_ a1 = jmethod object_ "setOrderStatus_1" (\() -> (setOrderStatus_j1_impl (javaCast object_ :: OrderHistoryRequestHelper))) () a1

setOrderStatus_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
setOrderStatus_j1_super object_ a1 = (setOrderStatus_j1_impl (javaCast object_ :: OrderHistoryRequestHelper)) a1

setOrderStatus_j1_impl :: OrderHistoryRequestHelper -> String -> IO (String)
setOrderStatus_j1_impl this newStatus = do
    newStatus <- newIORef newStatus
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to view order table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "setOrderStatus(newStatus)" e)
            javaReturn (error)
            ) $ do
            when ((jget newStatus) == javaNull) $ do
                jset newStatus ((jget (this).status))
            success <- jpure (("Status successfully set to: " ++ (jget newStatus)))
            Control.Monad.void (OrderHistoryEntity.setStatus ((jio (OrderHistoryEntityFactory.getInstance))) (jget (this).id) (jget newStatus))
            orderHistory <- (OrderHistoryEntity.getOrder ((jio (OrderHistoryEntityFactory.getInstance))) (jget (this).id))
            Control.Monad.void (OrderStatusEmail.process ((jio (OrderStatusEmail.new_2 (jget (this).abeClientInformation) orderHistory))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Success" this "setOrderStatus()")
            javaReturn (success)

-- The Java overloads of setOrderStatus by their parameter count
class JArity_OrderHistoryRequestHelper_setOrderStatus f_ where
    setOrderStatus :: f_
instance (JavaObjectClass this_, r_ ~ (String)) => JArity_OrderHistoryRequestHelper_setOrderStatus (this_ -> IO r_) where
    setOrderStatus = setOrderStatus_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (String)) => JArity_OrderHistoryRequestHelper_setOrderStatus (this_ -> a1 -> IO r_) where
    setOrderStatus = setOrderStatus_j1



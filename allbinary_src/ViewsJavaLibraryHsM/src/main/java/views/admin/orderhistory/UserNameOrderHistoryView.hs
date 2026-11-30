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
-- package views.admin.orderhistory
module UserNameOrderHistoryView (module UserNameOrderHistoryView, module HttpStoreComponentView) where

import HttpStoreComponentView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addDomNodeInterfaces, addDomNodeInterfaces_super, addDomNodeInterfaces_impl, view, view_super, view_impl, toXmlNode, toXmlNode_super, toXmlNode_impl, isValid, isValid_super, isValid_impl, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, validationInfo, validationInfo_super, validationInfo_impl, getTransformInfoInterface, getTransformInfoInterface_super, getTransformInfoInterface_impl, logUtil, request, userName, shipped, partiallyShipped, processing, preprocessing, cancelled, oN)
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
import qualified CommonStrings -- same package or java.lang
import qualified PageContext -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified UserData -- org.allbinary.business.user.UserData
import qualified OrderData -- org.allbinary.business.user.commerce.inventory.order.OrderData
import qualified OrderHistory -- org.allbinary.business.user.commerce.inventory.order.OrderHistory
import qualified OrderHistoryData -- org.allbinary.business.user.commerce.inventory.order.OrderHistoryData
import qualified UserName -- org.allbinary.business.user.username.UserName
import qualified OrderHistoryEntity -- org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified ModDomHelper -- org.allbinary.data.tree.dom.ModDomHelper
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ValidationComponentInterface -- org.allbinary.logic.control.validate.ValidationComponentInterface
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified HttpStoreComponentView -- views.business.context.modules.storefront.HttpStoreComponentView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements ValidationComponentInterface
-- implements DomNodeInterface
data UserNameOrderHistoryView = UserNameOrderHistoryView
    { header_ :: JavaHeader
    , base :: HttpStoreComponentView.HttpStoreComponentView
    , logUtil :: IORef (LogUtil.LogUtil)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , userName :: IORef (String)
    , shipped :: IORef (String)
    , partiallyShipped :: IORef (String)
    , processing :: IORef (String)
    , preprocessing :: IORef (String)
    , cancelled :: IORef (String)
    , oN :: IORef (String)
    }

instance JavaNull UserNameOrderHistoryView where
    javaNull = javaNullRecord "UserNameOrderHistoryView"

instance JavaEquals UserNameOrderHistoryView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserNameOrderHistoryView where
    (==) = jrecordEquals

instance JavaObjectClass UserNameOrderHistoryView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.orderhistory.UserNameOrderHistoryView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpStoreComponentView.HttpStoreComponentView) a => JavaFieldOf.JFieldOf n UserNameOrderHistoryView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" UserNameOrderHistoryView a where
    jfieldOf object = object.logUtil

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" UserNameOrderHistoryView a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userName" UserNameOrderHistoryView a where
    jfieldOf object = object.userName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "shipped" UserNameOrderHistoryView a where
    jfieldOf object = object.shipped

instance (a ~ (String)) => JavaFieldOf.JFieldOf "partiallyShipped" UserNameOrderHistoryView a where
    jfieldOf object = object.partiallyShipped

instance (a ~ (String)) => JavaFieldOf.JFieldOf "processing" UserNameOrderHistoryView a where
    jfieldOf object = object.processing

instance (a ~ (String)) => JavaFieldOf.JFieldOf "preprocessing" UserNameOrderHistoryView a where
    jfieldOf object = object.preprocessing

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cancelled" UserNameOrderHistoryView a where
    jfieldOf object = object.cancelled

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oN" UserNameOrderHistoryView a where
    jfieldOf object = object.oN

newRecord_ :: IO UserNameOrderHistoryView
newRecord_ = do
    base <- HttpStoreComponentView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    request <- newIORef javaNull
    userName <- newIORef ""
    shipped <- newIORef ""
    partiallyShipped <- newIORef ""
    processing <- newIORef ""
    preprocessing <- newIORef ""
    cancelled <- newIORef ""
    oN <- newIORef ""
    let this = UserNameOrderHistoryView header_ base logUtil request userName shipped partiallyShipped processing preprocessing cancelled oN
    jregisterLevel header_ this
    ValidationComponentInterface.registerInterface_ header_
    DomNodeInterface.registerInterface_ header_
    jregisterMethod header_ "addDomNodeInterfaces" (\() -> addDomNodeInterfaces_impl this)
    jregisterMethod header_ "view" (\() -> view_impl this)
    jregisterMethod header_ "toXmlNode" (\() -> toXmlNode_impl this)
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_impl this)
    jregisterMethod header_ "getTransformInfoInterface" (\() -> getTransformInfoInterface_impl this)
    pure this

initFields_ :: UserNameOrderHistoryView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.oN ("on")
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO UserNameOrderHistoryView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: UserNameOrderHistoryView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpStoreComponentView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).request ((javaCast (jio (PageContext.getRequest ((jio (HttpStoreComponentView.getPageContext this))))) :: HttpServletRequest.HttpServletRequest))
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (UserData.uSERNAME))
        jset (this).userName (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.pREPROCESSINGNAME))
        jset (this).preprocessing (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.sHIPPEDNAME))
        jset (this).shipped (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.pARTIALLYSHIPPEDNAME))
        jset (this).partiallyShipped (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.pROCESSINGNAME))
        jset (this).processing (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (OrderHistoryData.cANCELLEDNAME))
        jset (this).cancelled (assignedValue)
        pure ()


addDomNodeInterfaces :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces object_ = jmethod object_ "addDomNodeInterfaces" (\() -> (addDomNodeInterfaces_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

addDomNodeInterfaces_super :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces_super object_ = (addDomNodeInterfaces_impl (javaCast object_ :: UserNameOrderHistoryView))

addDomNodeInterfaces_impl :: UserNameOrderHistoryView -> IO (())
addDomNodeInterfaces_impl this = do
        Control.Monad.void (HttpStoreComponentView.addDomNodeInterface this (javaCast this :: DomNodeInterface.DomNodeInterface))
        pure ()


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: UserNameOrderHistoryView))

view_impl :: UserNameOrderHistoryView -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            Control.Monad.void (UserNameOrderHistoryView.addDomNodeInterfaces this)
            javaReturn =<< (HttpStoreComponentView.view_super this.base)


toXmlNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode object_ a1 = jmethod object_ "toXmlNode" (\() -> (toXmlNode_impl (javaCast object_ :: UserNameOrderHistoryView))) () a1

toXmlNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode_super object_ a1 = (toXmlNode_impl (javaCast object_ :: UserNameOrderHistoryView)) a1

toXmlNode_impl :: UserNameOrderHistoryView -> Document.Document -> IO (Node.Node)
toXmlNode_impl this document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).xSLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this "toXmlNode" e)
            javaReturn ((javaNull :: Node.Node))
            ) $ do
            node <- (Document.createElement document (OrderData.oRDERS))
            orderHistoryEntity <- (OrderHistoryEntity.new_)
            orderReviewVector <- (OrderHistoryEntity.getOrders_j1 orderHistoryEntity (jget (this).userName))
            size <- (BasicArrayList.size orderReviewVector)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                orderHistory <- jpure ((javaCast (jio (BasicArrayList.get orderReviewVector index)) :: OrderHistory.OrderHistory))
                orderHistoryNode <- (OrderHistory.toXmlNode orderHistory document)
                orderNode <- (Document.createElement document (jio (OrderHistory.getPaymentMethod orderHistory)))
                Control.Monad.void (Node.appendChild node (jio (OrderHistory.toXmlNode orderHistory document)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Attempt to View a users order history" this "view")
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (OrderHistoryData.pREPROCESSINGNAME) (OrderHistoryData.pREPROCESSING))))
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (OrderHistoryData.pROCESSINGNAME) (OrderHistoryData.pROCESSING))))
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (OrderHistoryData.cANCELLEDNAME) (OrderHistoryData.cANCELLED))))
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (OrderHistoryData.pARTIALLYSHIPPEDNAME) (OrderHistoryData.pARTIALLYSHIPPED))))
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (OrderHistoryData.sHIPPEDNAME) (OrderHistoryData.sHIPPED))))
            Control.Monad.void (Node.appendChild node (jio (ModDomHelper.createNameValueNodes_j3 document (GLOBALS2.vIEWNAME) (GLOBALS2.vIEW))))
            javaReturn (node)


isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: UserNameOrderHistoryView))

isValid_impl :: UserNameOrderHistoryView -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Started" this (jget ((jget (this).base.commonStrings)).iS_VALID))
        when ((jio (UserName.isValid_j1 ((jio (UserName.getInstance))) (jget (this).userName))) == True) $ do
            javaReturn (True)
        jpure (False)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: UserNameOrderHistoryView))

toValidationInfoDoc_impl :: UserNameOrderHistoryView -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: UserNameOrderHistoryView))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: UserNameOrderHistoryView)) a1

toValidationInfoNode_impl :: UserNameOrderHistoryView -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


validationInfo :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

validationInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_super object_ = (validationInfo_impl (javaCast object_ :: UserNameOrderHistoryView))

validationInfo_impl :: UserNameOrderHistoryView -> IO (String)
validationInfo_impl this = do
    javaCatchReturn $ do
        when ((jget (this).userName) == javaNull) $ do
            javaReturn ("No User Name Specified<br />")
        when ((jio (UserName.isValid_j1 ((jio (UserName.getInstance))) (jget (this).userName))) == False) $ do
            javaReturn ("Invalid User Name<br />")
        jpure ("Unknown Error<br />")


-- throws Exception
getTransformInfoInterface :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface object_ = jmethod object_ "getTransformInfoInterface" (\() -> (getTransformInfoInterface_impl (javaCast object_ :: UserNameOrderHistoryView))) ()

getTransformInfoInterface_super :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_super object_ = (getTransformInfoInterface_impl (javaCast object_ :: UserNameOrderHistoryView))

getTransformInfoInterface_impl :: UserNameOrderHistoryView -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_impl this = do
        (HttpStoreComponentView.getTransformInfoInterface_super this.base)



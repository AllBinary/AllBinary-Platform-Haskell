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
module PermissionItemsRequestHelper (module PermissionItemsRequestHelper, module ModifyTable) where

import ModifyTable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, getHashMap, getHashMap_super, getHashMap_impl, insert, insert_super, insert_impl, delete, delete_super, delete_impl, update, update_super, update_impl, logUtil, basicItemData, request, id, enabled, number, who, what, type_, remoteAddr, startTime, endTime, price, timeEntered, lastModified)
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
import qualified PermissionItemsEntity -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified Calendar -- java.util.Calendar
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified PermissionItemData -- org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData
import qualified PermissionItemsEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ModifyTable

default (Int, Int64, Double)

data PermissionItemsRequestHelper = PermissionItemsRequestHelper
    { header_ :: JavaHeader
    , base :: ModifyTable.ModifyTable
    , logUtil :: IORef (LogUtil.LogUtil)
    , basicItemData :: IORef (BasicItemData.BasicItemData)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , id :: IORef (String)
    , enabled :: IORef (String)
    , number :: IORef (String)
    , who :: IORef (String)
    , what :: IORef (String)
    , type_ :: IORef (String)
    , remoteAddr :: IORef (String)
    , startTime :: IORef (String)
    , endTime :: IORef (String)
    , price :: IORef (String)
    , timeEntered :: IORef (String)
    , lastModified :: IORef (String)
    }

instance JavaNull PermissionItemsRequestHelper where
    javaNull = javaNullRecord "PermissionItemsRequestHelper"

instance JavaEquals PermissionItemsRequestHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PermissionItemsRequestHelper where
    (==) = jrecordEquals

instance JavaObjectClass PermissionItemsRequestHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.PermissionItemsRequestHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ModifyTable.ModifyTable) a => JavaFieldOf.JFieldOf n PermissionItemsRequestHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PermissionItemsRequestHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicItemData.BasicItemData)) => JavaFieldOf.JFieldOf "basicItemData" PermissionItemsRequestHelper a where
    jfieldOf object = object.basicItemData

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" PermissionItemsRequestHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" PermissionItemsRequestHelper a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "enabled" PermissionItemsRequestHelper a where
    jfieldOf object = object.enabled

instance (a ~ (String)) => JavaFieldOf.JFieldOf "number" PermissionItemsRequestHelper a where
    jfieldOf object = object.number

instance (a ~ (String)) => JavaFieldOf.JFieldOf "who" PermissionItemsRequestHelper a where
    jfieldOf object = object.who

instance (a ~ (String)) => JavaFieldOf.JFieldOf "what" PermissionItemsRequestHelper a where
    jfieldOf object = object.what

instance (a ~ (String)) => JavaFieldOf.JFieldOf "type_" PermissionItemsRequestHelper a where
    jfieldOf object = object.type_

instance (a ~ (String)) => JavaFieldOf.JFieldOf "remoteAddr" PermissionItemsRequestHelper a where
    jfieldOf object = object.remoteAddr

instance (a ~ (String)) => JavaFieldOf.JFieldOf "startTime" PermissionItemsRequestHelper a where
    jfieldOf object = object.startTime

instance (a ~ (String)) => JavaFieldOf.JFieldOf "endTime" PermissionItemsRequestHelper a where
    jfieldOf object = object.endTime

instance (a ~ (String)) => JavaFieldOf.JFieldOf "price" PermissionItemsRequestHelper a where
    jfieldOf object = object.price

instance (a ~ (String)) => JavaFieldOf.JFieldOf "timeEntered" PermissionItemsRequestHelper a where
    jfieldOf object = object.timeEntered

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lastModified" PermissionItemsRequestHelper a where
    jfieldOf object = object.lastModified

newRecord_ :: IO PermissionItemsRequestHelper
newRecord_ = do
    base <- ModifyTable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    basicItemData <- newIORef javaNull
    request <- newIORef javaNull
    id <- newIORef ""
    enabled <- newIORef ""
    number <- newIORef ""
    who <- newIORef ""
    what <- newIORef ""
    type_ <- newIORef ""
    remoteAddr <- newIORef ""
    startTime <- newIORef ""
    endTime <- newIORef ""
    price <- newIORef ""
    timeEntered <- newIORef ""
    lastModified <- newIORef ""
    let this = PermissionItemsRequestHelper header_ base logUtil basicItemData request id enabled number who what type_ remoteAddr startTime endTime price timeEntered lastModified
    jregisterLevel header_ this
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "getHashMap" (\() -> getHashMap_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: PermissionItemsRequestHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.basicItemData =<< (BasicItemData.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO PermissionItemsRequestHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: PermissionItemsRequestHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        ModifyTable.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        Control.Monad.void (PermissionItemsRequestHelper.getFormData this)
        pure ()


getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: PermissionItemsRequestHelper))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: PermissionItemsRequestHelper))

getFormData_impl :: PermissionItemsRequestHelper -> IO (())
getFormData_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jget this.basicItemData)).iD))
        jset (this).id (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jget this.basicItemData)).nUMBER))
        jset (this).number (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).eNABLE))
        jset (this).enabled (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.wHO))
        jset (this).who (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.wHAT))
        jset (this).what (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.tYPE))
        jset (this).type_ (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.rEMOTE_ADDR))
        jset (this).remoteAddr (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.sTART_TIME))
        jset (this).startTime (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (PermissionItemData.eND_TIME))
        jset (this).endTime (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jget this.basicItemData)).pRICE))
        jset (this).price (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).tIMECREATED))
        jset (this).timeEntered (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).lASTMODIFIED))
        jset (this).lastModified (assignedValue)
        pure ()


getHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
getHashMap object_ = jmethod object_ "getHashMap" (\() -> (getHashMap_impl (javaCast object_ :: PermissionItemsRequestHelper))) ()

getHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
getHashMap_super object_ = (getHashMap_impl (javaCast object_ :: PermissionItemsRequestHelper))

getHashMap_impl :: PermissionItemsRequestHelper -> IO (HashMap.HashMap)
getHashMap_impl this = do
        values <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put values (jget ((jget this.basicItemData)).iD) (jget (this).id))
        Control.Monad.void (HashMap.put values (jget ((jget this.basicItemData)).nUMBER) (jget (this).number))
        Control.Monad.void (HashMap.put values (jget ((jio (EntryData.getInstance))).eNABLE) (jget (this).enabled))
        Control.Monad.void (HashMap.put values (PermissionItemData.wHO) (jget (this).who))
        Control.Monad.void (HashMap.put values (PermissionItemData.wHAT) (jget (this).what))
        Control.Monad.void (HashMap.put values (PermissionItemData.tYPE) (jget (this).type_))
        Control.Monad.void (HashMap.put values (PermissionItemData.rEMOTE_ADDR) (jget (this).remoteAddr))
        Control.Monad.void (HashMap.put values (PermissionItemData.sTART_TIME) (jget (this).startTime))
        Control.Monad.void (HashMap.put values (PermissionItemData.eND_TIME) (jget (this).endTime))
        Control.Monad.void (HashMap.put values (jget ((jget this.basicItemData)).pRICE) (jget (this).price))
        calendar <- (Calendar.getInstance)
        time <- (jnewString (javaToString (Prelude.fromIntegral ((jio (Calendar.getTimeInMillis calendar))) :: Int64)))
        Control.Monad.void (HashMap.put values (jget ((jio (EntryData.getInstance))).lASTMODIFIED) time)
        jpure (values)


insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: PermissionItemsRequestHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: PermissionItemsRequestHelper))

insert_impl :: PermissionItemsRequestHelper -> IO (String)
insert_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ((("Failed to insert " ++ (jget (this).id)) ++ " into items table"))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "inserts()" e)
            javaReturn (error)
            ) $ do
            calendar <- (Calendar.getInstance)
            time <- (jnewString (javaToString (Prelude.fromIntegral ((jio (Calendar.getTimeInMillis calendar))) :: Int64)))
            values <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (BasicArrayList.add values (jget (this).id))
            Control.Monad.void (BasicArrayList.add values (jget (this).number))
            Control.Monad.void (BasicArrayList.add values (jget (this).enabled))
            Control.Monad.void (BasicArrayList.add values (jget (this).who))
            Control.Monad.void (BasicArrayList.add values (jget (this).what))
            Control.Monad.void (BasicArrayList.add values (jget (this).type_))
            Control.Monad.void (BasicArrayList.add values (jget (this).remoteAddr))
            Control.Monad.void (BasicArrayList.add values (jget (this).startTime))
            Control.Monad.void (BasicArrayList.add values (jget (this).endTime))
            Control.Monad.void (BasicArrayList.add values (jget (this).price))
            Control.Monad.void (BasicArrayList.add values time)
            Control.Monad.void (BasicArrayList.add values time)
            Control.Monad.void (PermissionItemsEntity.insert ((jio (PermissionItemsEntityFactory.getPermissionItemsEntityInstance ((jio (PermissionItemsEntityFactory.getInstance)))))) values)
            success <- jpure ((("Successfully inserted " ++ (jget (this).id)) ++ " into items table"))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "insert()")
            javaReturn (success)


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: PermissionItemsRequestHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: PermissionItemsRequestHelper))

delete_impl :: PermissionItemsRequestHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to delete")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "delete()" e)
            javaReturn (error)
            ) $ do
            Control.Monad.void (PermissionItemsEntity.delete ((jio (PermissionItemsEntityFactory.getPermissionItemsEntityInstance ((jio (PermissionItemsEntityFactory.getInstance)))))) (jget (this).id))
            success <- jpure ("Successfully deleted")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "delete()")
            javaReturn (success)


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: PermissionItemsRequestHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: PermissionItemsRequestHelper))

update_impl :: PermissionItemsRequestHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure (("Failed to update: " ++ (jget (this).id)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Update Pricing Successful")
            values <- (PermissionItemsRequestHelper.getHashMap this)
            Control.Monad.void (PermissionItemsEntity.update ((jio (PermissionItemsEntityFactory.getPermissionItemsEntityInstance ((jio (PermissionItemsEntityFactory.getInstance)))))) values)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget (this).id)))) (jget ((jio (CommonSeps.getInstance))).sPACE)))) success))))) this "update()")
            javaReturn (success)



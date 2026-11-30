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
module BasicGroupItemsRequestHelper (module BasicGroupItemsRequestHelper, module ModifyTable) where

import ModifyTable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, getHashMap, getHashMap_super, getHashMap_impl, insert, insert_super, insert_impl, delete, delete_super, delete_impl, update, update_super, update_impl, logUtil, basicItemData, request, id, itemOne, itemTwo, itemThree, itemFour, itemFive, itemSix, itemSeven, itemEight, itemNine, itemTen, timeEntered, lastModified)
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
import qualified BasicGroupItemsEntity -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified Calendar -- java.util.Calendar
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified BasicGroupItemData -- org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData
import qualified BasicGroupItemsEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ModifyTable

default (Int, Int64, Double)

data BasicGroupItemsRequestHelper = BasicGroupItemsRequestHelper
    { header_ :: JavaHeader
    , base :: ModifyTable.ModifyTable
    , logUtil :: IORef (LogUtil.LogUtil)
    , basicItemData :: IORef (BasicItemData.BasicItemData)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , id :: IORef (String)
    , itemOne :: IORef (String)
    , itemTwo :: IORef (String)
    , itemThree :: IORef (String)
    , itemFour :: IORef (String)
    , itemFive :: IORef (String)
    , itemSix :: IORef (String)
    , itemSeven :: IORef (String)
    , itemEight :: IORef (String)
    , itemNine :: IORef (String)
    , itemTen :: IORef (String)
    , timeEntered :: IORef (String)
    , lastModified :: IORef (String)
    }

instance JavaNull BasicGroupItemsRequestHelper where
    javaNull = javaNullRecord "BasicGroupItemsRequestHelper"

instance JavaEquals BasicGroupItemsRequestHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicGroupItemsRequestHelper where
    (==) = jrecordEquals

instance JavaObjectClass BasicGroupItemsRequestHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.BasicGroupItemsRequestHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ModifyTable.ModifyTable) a => JavaFieldOf.JFieldOf n BasicGroupItemsRequestHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicItemData.BasicItemData)) => JavaFieldOf.JFieldOf "basicItemData" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.basicItemData

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "id" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.id

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemOne" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemOne

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemTwo" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemTwo

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemThree" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemThree

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemFour" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemFour

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemFive" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemFive

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemSix" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemSix

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemSeven" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemSeven

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemEight" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemEight

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemNine" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemNine

instance (a ~ (String)) => JavaFieldOf.JFieldOf "itemTen" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.itemTen

instance (a ~ (String)) => JavaFieldOf.JFieldOf "timeEntered" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.timeEntered

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lastModified" BasicGroupItemsRequestHelper a where
    jfieldOf object = object.lastModified

newRecord_ :: IO BasicGroupItemsRequestHelper
newRecord_ = do
    base <- ModifyTable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    basicItemData <- newIORef javaNull
    request <- newIORef javaNull
    id <- newIORef ""
    itemOne <- newIORef ""
    itemTwo <- newIORef ""
    itemThree <- newIORef ""
    itemFour <- newIORef ""
    itemFive <- newIORef ""
    itemSix <- newIORef ""
    itemSeven <- newIORef ""
    itemEight <- newIORef ""
    itemNine <- newIORef ""
    itemTen <- newIORef ""
    timeEntered <- newIORef ""
    lastModified <- newIORef ""
    let this = BasicGroupItemsRequestHelper header_ base logUtil basicItemData request id itemOne itemTwo itemThree itemFour itemFive itemSix itemSeven itemEight itemNine itemTen timeEntered lastModified
    jregisterLevel header_ this
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "getHashMap" (\() -> getHashMap_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: BasicGroupItemsRequestHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.basicItemData =<< (BasicItemData.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO BasicGroupItemsRequestHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: BasicGroupItemsRequestHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        ModifyTable.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        Control.Monad.void (BasicGroupItemsRequestHelper.getFormData this)
        pure ()


getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: BasicGroupItemsRequestHelper))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: BasicGroupItemsRequestHelper))

getFormData_impl :: BasicGroupItemsRequestHelper -> IO (())
getFormData_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jget this.basicItemData)).iD))
        jset (this).id (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_ONE))
        jset (this).itemOne (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_TWO))
        jset (this).itemTwo (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_THREE))
        jset (this).itemThree (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_FOUR))
        jset (this).itemFour (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_FIVE))
        jset (this).itemFive (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_SIX))
        jset (this).itemSix (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_SEVEN))
        jset (this).itemSeven (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_EIGHT))
        jset (this).itemEight (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_NINE))
        jset (this).itemNine (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (BasicGroupItemData.iTEM_TEN))
        jset (this).itemTen (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).tIMECREATED))
        jset (this).timeEntered (assignedValue)
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (jget ((jio (EntryData.getInstance))).lASTMODIFIED))
        jset (this).lastModified (assignedValue)
        pure ()


getHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
getHashMap object_ = jmethod object_ "getHashMap" (\() -> (getHashMap_impl (javaCast object_ :: BasicGroupItemsRequestHelper))) ()

getHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
getHashMap_super object_ = (getHashMap_impl (javaCast object_ :: BasicGroupItemsRequestHelper))

getHashMap_impl :: BasicGroupItemsRequestHelper -> IO (HashMap.HashMap)
getHashMap_impl this = do
        values <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put values (jget ((jget this.basicItemData)).iD) (jget this.id))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_ONE) (jget (this).itemOne))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_TWO) (jget (this).itemTwo))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_THREE) (jget (this).itemThree))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_FOUR) (jget (this).itemFour))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_FIVE) (jget (this).itemFive))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_SIX) (jget (this).itemSix))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_SEVEN) (jget (this).itemSeven))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_EIGHT) (jget (this).itemEight))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_NINE) (jget (this).itemNine))
        Control.Monad.void (HashMap.put values (BasicGroupItemData.iTEM_TEN) (jget (this).itemTen))
        calendar <- (Calendar.getInstance)
        time <- (jnewString (javaToString (Prelude.fromIntegral ((jio (Calendar.getTimeInMillis calendar))) :: Int64)))
        Control.Monad.void (HashMap.put values (jget ((jio (EntryData.getInstance))).lASTMODIFIED) time)
        jpure (values)


insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: BasicGroupItemsRequestHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: BasicGroupItemsRequestHelper))

insert_impl :: BasicGroupItemsRequestHelper -> IO (String)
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
            Control.Monad.void (BasicArrayList.add values (jget (this).itemOne))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemTwo))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemThree))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemFour))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemFive))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemSix))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemSeven))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemEight))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemNine))
            Control.Monad.void (BasicArrayList.add values (jget (this).itemTen))
            Control.Monad.void (BasicArrayList.add values time)
            Control.Monad.void (BasicArrayList.add values time)
            Control.Monad.void (BasicGroupItemsEntity.insert ((jio (BasicGroupItemsEntityFactory.getBasicGroupItemsEntityInstance ((jio (BasicGroupItemsEntityFactory.getInstance)))))) values)
            success <- jpure ((("Successfully inserted " ++ (jget (this).id)) ++ " into items table"))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "insert()")
            javaReturn (success)


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: BasicGroupItemsRequestHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: BasicGroupItemsRequestHelper))

delete_impl :: BasicGroupItemsRequestHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to delete")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "delete()" e)
            javaReturn (error)
            ) $ do
            Control.Monad.void (BasicGroupItemsEntity.delete ((jio (BasicGroupItemsEntityFactory.getBasicGroupItemsEntityInstance ((jio (BasicGroupItemsEntityFactory.getInstance)))))) (jget (this).id))
            success <- jpure ("Successfully deleted")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "delete()")
            javaReturn (success)


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: BasicGroupItemsRequestHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: BasicGroupItemsRequestHelper))

update_impl :: BasicGroupItemsRequestHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure (("Failed to update: " ++ (jget (this).id)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Update Pricing Successful")
            values <- (BasicGroupItemsRequestHelper.getHashMap this)
            Control.Monad.void (BasicGroupItemsEntity.update ((jio (BasicGroupItemsEntityFactory.getBasicGroupItemsEntityInstance ((jio (BasicGroupItemsEntityFactory.getInstance)))))) values)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget (this).id)))) (jget ((jio (CommonSeps.getInstance))).sPACE)))) success))))) this "update()")
            javaReturn (success)



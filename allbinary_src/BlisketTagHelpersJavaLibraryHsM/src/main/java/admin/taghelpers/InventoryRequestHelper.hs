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
module InventoryRequestHelper (module InventoryRequestHelper, module ModifyTable) where

import ModifyTable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, insert, insert_super, insert_impl, delete, delete_super, delete_impl, update, update_super, update_impl, getItemInterface, getItemInterface_super, getItemInterface_impl, logUtil, basicItemData, itemInterface)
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
import qualified InventoryItemViewParentTagHelper -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified InventoryEntity -- same package or java.lang
import qualified TagStrings -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified HttpStoreComponentView -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified AbTagData -- admin.tags.AbTagData
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified ItemInterface -- org.allbinary.business.user.commerce.inventory.item.ItemInterface
import qualified TableMappingInterface -- org.allbinary.data.tables.TableMappingInterface
import qualified InventoryEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified HelperTag -- tags.HelperTag
import qualified InventoryItemView -- views.admin.inventory.InventoryItemView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ModifyTable

default (Int, Int64, Double)

data InventoryRequestHelper = InventoryRequestHelper
    { header_ :: JavaHeader
    , base :: ModifyTable.ModifyTable
    , logUtil :: IORef (LogUtil.LogUtil)
    , basicItemData :: IORef (BasicItemData.BasicItemData)
    , itemInterface :: IORef (ItemInterface.ItemInterface)
    }

instance JavaNull InventoryRequestHelper where
    javaNull = javaNullRecord "InventoryRequestHelper"

instance JavaEquals InventoryRequestHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InventoryRequestHelper where
    (==) = jrecordEquals

instance JavaObjectClass InventoryRequestHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.InventoryRequestHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ModifyTable.ModifyTable) a => JavaFieldOf.JFieldOf n InventoryRequestHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" InventoryRequestHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicItemData.BasicItemData)) => JavaFieldOf.JFieldOf "basicItemData" InventoryRequestHelper a where
    jfieldOf object = object.basicItemData

instance (a ~ (ItemInterface.ItemInterface)) => JavaFieldOf.JFieldOf "itemInterface" InventoryRequestHelper a where
    jfieldOf object = object.itemInterface

newRecord_ :: IO InventoryRequestHelper
newRecord_ = do
    base <- ModifyTable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    basicItemData <- newIORef javaNull
    itemInterface <- newIORef javaNull
    let this = InventoryRequestHelper header_ base logUtil basicItemData itemInterface
    jregisterLevel header_ this
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "getItemInterface" (\() -> getItemInterface_impl this)
    pure this

initFields_ :: InventoryRequestHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.basicItemData =<< (BasicItemData.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO InventoryRequestHelper
new_2 propertiesHashMap pageContext = do
    this <- newRecord_
    init_2 this propertiesHashMap pageContext
    pure this

init_2 :: InventoryRequestHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this propertiesHashMap pageContext = do
        ModifyTable.init_ this.base
        initFields_ this
        inventoryTag <- jpure ((javaCast (jio (HashMap.get propertiesHashMap (AbTagData.pARENT))) :: HelperTag.HelperTag))
        itemView <- (InventoryItemViewParentTagHelper.getInventoryItemView ((jio (InventoryItemViewParentTagHelper.getInstance))) inventoryTag)
        assignedValue <- (InventoryItemView.getItemInterface itemView)
        jset (this).itemInterface (assignedValue)
        pure ()


-- throws Exception
insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: InventoryRequestHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: InventoryRequestHelper))

insert_impl :: InventoryRequestHelper -> IO (String)
insert_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to add item to Inventory")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "insert()" e)
            javaReturn (error)
            ) $ do
            dataMappingInterface <- jpure ((javaCast (jio (InventoryRequestHelper.getItemInterface this)) :: TableMappingInterface.TableMappingInterface))
            values <- (TableMappingInterface.toVector dataMappingInterface)
            Control.Monad.void (InventoryEntity.insert ((jio (InventoryEntityFactory.getInventoryEntityInstance ((jio (InventoryEntityFactory.getInstance)))))) values)
            success <- jpure ("Successfully Added Product")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "insert()")
            javaReturn (success)


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: InventoryRequestHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: InventoryRequestHelper))

delete_impl :: InventoryRequestHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to remove item with from Inventory")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"tagStrings" this))).dO_START_TAG) e)
            javaReturn (error)
            ) $ do
            dataMappingInterface <- jpure ((javaCast (jio (InventoryRequestHelper.getItemInterface this)) :: TableMappingInterface.TableMappingInterface))
            id <- jpure ((javaCast (jio (TableMappingInterface.getKey dataMappingInterface)) :: String))
            Control.Monad.void (InventoryEntity.deleteWhere ((jio (InventoryEntityFactory.getInventoryEntityInstance ((jio (InventoryEntityFactory.getInstance)))))) (jget ((jget this.basicItemData)).iD) id)
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer "Successfully Removed the item with ")
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget this.basicItemData)).iD))
            Control.Monad.void (StringMaker.append stringBuffer "=")
            Control.Monad.void (StringMaker.append stringBuffer id)
            Control.Monad.void (StringMaker.append stringBuffer " from to the Inventory table")
            success <- (StringMaker.toString stringBuffer)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this (jget ((jget (JavaFieldOf.jfieldOf @"tagStrings" this))).dO_START_TAG))
            javaReturn (success)


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: InventoryRequestHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: InventoryRequestHelper))

update_impl :: InventoryRequestHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed To Update Item")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            Control.Monad.void (InventoryRequestHelper.delete this)
            Control.Monad.void (InventoryRequestHelper.insert this)
            success <- jpure ("Item Successfully Updated")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "update()")
            javaReturn (success)


getItemInterface :: (JavaObjectClass this_) => this_ -> IO (ItemInterface.ItemInterface)
getItemInterface object_ = jmethod object_ "getItemInterface" (\() -> (getItemInterface_impl (javaCast object_ :: InventoryRequestHelper))) ()

getItemInterface_super :: (JavaObjectClass this_) => this_ -> IO (ItemInterface.ItemInterface)
getItemInterface_super object_ = (getItemInterface_impl (javaCast object_ :: InventoryRequestHelper))

getItemInterface_impl :: InventoryRequestHelper -> IO (ItemInterface.ItemInterface)
getItemInterface_impl this = do
        jpure ((jget (this).itemInterface))



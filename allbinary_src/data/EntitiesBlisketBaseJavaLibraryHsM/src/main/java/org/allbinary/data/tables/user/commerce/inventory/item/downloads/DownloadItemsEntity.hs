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
-- package org.allbinary.data.tables.user.commerce.inventory.item.downloads
module DownloadItemsEntity (module DownloadItemsEntity, module AbSqlBean) where

import AbSqlBean hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, insert, insert_super, insert_impl, delete, delete_super, delete_impl, update, update_super, update_impl, getForItem_j1, getForItem_j1_super, getForItem_j1_impl, getForItem, getForItem_j2, getForItem_j2_super, getForItem_j2_impl, getForItem, createTableStatement, createTableStatement_super, createTableStatement_impl, createTable, createTable_super, createTable_impl, dropTable, dropTable_super, dropTable_impl, logUtil, basicItemData, tableName)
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
import qualified SqlTypeStrings -- same package or java.lang
import qualified SqlStrings -- same package or java.lang
import qualified AbSqlRow -- same package or java.lang
import qualified AbSqlColumn -- same package or java.lang
import qualified AbSqlTable -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified InventoryDbInitInfo -- org.allbinary.business.init.db.InventoryDbInitInfo
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified DownloadItemData -- org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
import qualified DownloadableItem -- org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlBean -- org.allbinary.logic.communication.sql.AbSqlBean
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified DownloadItemsEntityInterface

default (Int, Int64, Double)

-- implements DownloadItemsEntityInterface
data DownloadItemsEntity = DownloadItemsEntity
    { header_ :: JavaHeader
    , base :: AbSqlBean.AbSqlBean
    , logUtil :: IORef (LogUtil.LogUtil)
    , basicItemData :: IORef (BasicItemData.BasicItemData)
    , tableName :: IORef (String)
    }

instance JavaNull DownloadItemsEntity where
    javaNull = javaNullRecord "DownloadItemsEntity"

instance JavaEquals DownloadItemsEntity where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DownloadItemsEntity where
    (==) = jrecordEquals

instance JavaObjectClass DownloadItemsEntity where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlBean.AbSqlBean) a => JavaFieldOf.JFieldOf n DownloadItemsEntity a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" DownloadItemsEntity a where
    jfieldOf object = object.logUtil

instance (a ~ (BasicItemData.BasicItemData)) => JavaFieldOf.JFieldOf "basicItemData" DownloadItemsEntity a where
    jfieldOf object = object.basicItemData

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tableName" DownloadItemsEntity a where
    jfieldOf object = object.tableName

newRecord_ :: IO DownloadItemsEntity
newRecord_ = do
    base <- AbSqlBean.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    basicItemData <- newIORef javaNull
    tableName <- newIORef ""
    let this = DownloadItemsEntity header_ base logUtil basicItemData tableName
    jregisterLevel header_ this
    DownloadItemsEntityInterface.registerInterface_ header_
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "getForItem" (\() -> getForItem_j1_impl this)
    jregisterMethod header_ "getForItem_2" (\() -> getForItem_j2_impl this)
    jregisterMethod header_ "createTableStatement" (\() -> createTableStatement_impl this)
    jregisterMethod header_ "createTable_0" (\() -> createTable_impl this)
    jregisterMethod header_ "dropTable" (\() -> dropTable_impl this)
    pure this

initFields_ :: DownloadItemsEntity -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.basicItemData =<< (BasicItemData.getInstance)
    jset this.tableName ("downloaditems")
    pure ()

new_ :: IO DownloadItemsEntity
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DownloadItemsEntity -> IO ()
init_ this = do
        AbSqlBean.init_1 this.base (javaCast (jio (InventoryDbInitInfo.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (AbSqlBean.setTableName this (jget (this).tableName))
        pure ()


insert :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert object_ a1 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: DownloadItemsEntity))) () a1

insert_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert_super object_ a1 = (insert_impl (javaCast object_ :: DownloadItemsEntity)) a1

insert_impl :: DownloadItemsEntity -> BasicArrayList.BasicArrayList -> IO (())
insert_impl this values = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget (JavaFieldOf.jfieldOf @"iNSERT" this)) e)
            ) $ do
            Control.Monad.void (AbSqlBean.insert_super this.base values)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this (jget (JavaFieldOf.jfieldOf @"iNSERT" this)))
        pure ()


delete :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete object_ a1 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: DownloadItemsEntity))) () a1

delete_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete_super object_ a1 = (delete_impl (javaCast object_ :: DownloadItemsEntity)) a1

delete_impl :: DownloadItemsEntity -> String -> IO (())
delete_impl this value = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete) e)
            ) $ do
            Control.Monad.void (AbSqlBean.deleteWhere_j2_super this.base (DownloadItemData.iD) value)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete))
        pure ()


update :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: DownloadItemsEntity))) () a1

update_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: DownloadItemsEntity)) a1

update_impl :: DownloadItemsEntity -> HashMap.HashMap -> IO (())
update_impl this updatedValues = do
        Control.Monad.void (AbSqlBean.updateWhere_j3_super this.base (DownloadItemData.iD) (javaCast (jio (HashMap.get updatedValues (DownloadItemData.iD))) :: String) updatedValues)
        pure ()


getForItem_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j1 object_ a1 = jmethod object_ "getForItem" (\() -> (getForItem_j1_impl (javaCast object_ :: DownloadItemsEntity))) () a1

getForItem_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j1_super object_ a1 = (getForItem_j1_impl (javaCast object_ :: DownloadItemsEntity)) a1

getForItem_j1_impl :: DownloadItemsEntity -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j1_impl this id = do
        returnVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        keysAndValues <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put keysAndValues (jget ((jget this.basicItemData)).iD) id)
        vector <- (AbSqlBean.getRows_j1_super this.base keysAndValues)
        size <- (BasicArrayList.size vector)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hashMap <- jpure ((javaCast (jio (BasicArrayList.get vector index)) :: HashMap.HashMap))
            Control.Monad.void (BasicArrayList.add returnVector (jio (DownloadableItem.new_1 hashMap)))
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Found: " ++ javaToString size) this "getForItem")
        jpure (returnVector)


getForItem_j2 :: (JavaObjectClass this_) => this_ -> String -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j2 object_ a1 a2 = jmethod object_ "getForItem_2" (\() -> (getForItem_j2_impl (javaCast object_ :: DownloadItemsEntity))) () a1 a2

getForItem_j2_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j2_super object_ a1 a2 = (getForItem_j2_impl (javaCast object_ :: DownloadItemsEntity)) a1 a2

getForItem_j2_impl :: DownloadItemsEntity -> String -> String -> IO (BasicArrayList.BasicArrayList)
getForItem_j2_impl this id downloadItemId = do
        returnVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        keysAndValues <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put keysAndValues (jget ((jget this.basicItemData)).iD) id)
        Control.Monad.void (HashMap.put keysAndValues (DownloadItemData.iD) downloadItemId)
        vector <- (AbSqlBean.getRows_j1_super this.base keysAndValues)
        size <- (BasicArrayList.size vector)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hashMap <- jpure ((javaCast (jio (BasicArrayList.get vector index)) :: HashMap.HashMap))
            Control.Monad.void (BasicArrayList.add returnVector (jio (DownloadableItem.new_1 hashMap)))
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Found: " ++ javaToString size) this "getForItem")
        jpure (returnVector)

-- The Java overloads of getForItem by their parameter count
class JArity_DownloadItemsEntity_getForItem f_ where
    getForItem :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_DownloadItemsEntity_getForItem (this_ -> a1 -> IO r_) where
    getForItem = getForItem_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_DownloadItemsEntity_getForItem (this_ -> a1 -> a2 -> IO r_) where
    getForItem = getForItem_j2


createTableStatement :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement object_ = jmethod object_ "createTableStatement" (\() -> (createTableStatement_impl (javaCast object_ :: DownloadItemsEntity))) ()

createTableStatement_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement_super object_ = (createTableStatement_impl (javaCast object_ :: DownloadItemsEntity))

createTableStatement_impl :: DownloadItemsEntity -> IO (String)
createTableStatement_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append stringBuffer (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).cREATE_TABLE)))) (jget this.tableName)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).sTART)))) (DownloadItemData.iD)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jget this.basicItemData)).iD)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jio (EntryData.getInstance))).eNABLE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.sPECIAL_NAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.vERSION)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.cHANGES)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).bLOB_NOT_NULL)))) (DownloadItemData.sYSTEM)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.pLATFORM)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.lICENSE_FILE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL))
        Control.Monad.void (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append stringBuffer (DownloadItemData.fILE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (DownloadItemData.sIZE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (DownloadItemData.vALID_TIME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (DownloadItemData.rETRIES)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jio (EntryData.getInstance))).tIMECREATED)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jio (EntryData.getInstance))).lASTMODIFIED)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).pRIMARY_KEY)))) (DownloadItemData.iD)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).eND))
        (StringMaker.toString stringBuffer)


createTable :: (JavaObjectClass this_) => this_ -> IO (String)
createTable object_ = jmethod object_ "createTable_0" (\() -> (createTable_impl (javaCast object_ :: DownloadItemsEntity))) ()

createTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTable_super object_ = (createTable_impl (javaCast object_ :: DownloadItemsEntity))

createTable_impl :: DownloadItemsEntity -> IO (String)
createTable_impl this = do
        (AbSqlBean.createTable_super this.base (jio (DownloadItemsEntity.createTableStatement this)))


dropTable :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable object_ = jmethod object_ "dropTable" (\() -> (dropTable_impl (javaCast object_ :: DownloadItemsEntity))) ()

dropTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable_super object_ = (dropTable_impl (javaCast object_ :: DownloadItemsEntity))

dropTable_impl :: DownloadItemsEntity -> IO (String)
dropTable_impl this = do
        (AbSqlBean.dropTable_super this.base)



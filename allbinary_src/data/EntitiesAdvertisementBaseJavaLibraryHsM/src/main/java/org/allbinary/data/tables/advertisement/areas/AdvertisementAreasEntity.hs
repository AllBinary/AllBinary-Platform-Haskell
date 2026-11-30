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
-- package org.allbinary.data.tables.advertisement.areas
module AdvertisementAreasEntity (module AdvertisementAreasEntity, module AbSqlBean) where

import AbSqlBean hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, delete, delete_super, delete_impl, get_j1, get_j1_super, get_j1_impl, get, get_j2, get_j2_super, get_j2_impl, get, createTableStatement, createTableStatement_super, createTableStatement_impl, createTable, createTable_super, createTable_impl, update, update_super, update_impl, dropTable, dropTable_super, dropTable_impl, insert, insert_super, insert_impl, logUtil, tableName)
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
import qualified AdvertisementArea -- org.allbinary.business.advertisement.area.AdvertisementArea
import qualified AdvertisementAreaData -- org.allbinary.business.advertisement.area.AdvertisementAreaData
import qualified AdvertisementAreaInterface -- org.allbinary.business.advertisement.area.AdvertisementAreaInterface
import qualified AdvertisementCampaignData -- org.allbinary.business.advertisement.campaign.AdvertisementCampaignData
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified UserDbInitInfo -- org.allbinary.business.init.db.UserDbInitInfo
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlBean -- org.allbinary.logic.communication.sql.AbSqlBean
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified AdvertisementAreasEntityInterface

default (Int, Int64, Double)

-- implements AdvertisementAreasEntityInterface
data AdvertisementAreasEntity = AdvertisementAreasEntity
    { header_ :: JavaHeader
    , base :: AbSqlBean.AbSqlBean
    , logUtil :: IORef (LogUtil.LogUtil)
    , tableName :: IORef (String)
    }

instance JavaNull AdvertisementAreasEntity where
    javaNull = javaNullRecord "AdvertisementAreasEntity"

instance JavaEquals AdvertisementAreasEntity where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdvertisementAreasEntity where
    (==) = jrecordEquals

instance JavaObjectClass AdvertisementAreasEntity where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlBean.AbSqlBean) a => JavaFieldOf.JFieldOf n AdvertisementAreasEntity a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AdvertisementAreasEntity a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tableName" AdvertisementAreasEntity a where
    jfieldOf object = object.tableName

newRecord_ :: IO AdvertisementAreasEntity
newRecord_ = do
    base <- AbSqlBean.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    tableName <- newIORef ""
    let this = AdvertisementAreasEntity header_ base logUtil tableName
    jregisterLevel header_ this
    AdvertisementAreasEntityInterface.registerInterface_ header_
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "get" (\() -> get_j1_impl this)
    jregisterMethod header_ "get_2" (\() -> get_j2_impl this)
    jregisterMethod header_ "createTableStatement" (\() -> createTableStatement_impl this)
    jregisterMethod header_ "createTable_0" (\() -> createTable_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "dropTable" (\() -> dropTable_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    pure this

initFields_ :: AdvertisementAreasEntity -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.tableName ("advertisements")
    pure ()

new_ :: IO AdvertisementAreasEntity
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdvertisementAreasEntity -> IO ()
init_ this = do
        AbSqlBean.init_1 this.base (javaCast (jio (UserDbInitInfo.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (AbSqlBean.setTableName this (jget (this).tableName))
        pure ()


delete :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete object_ a1 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: AdvertisementAreasEntity))) () a1

delete_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete_super object_ a1 = (delete_impl (javaCast object_ :: AdvertisementAreasEntity)) a1

delete_impl :: AdvertisementAreasEntity -> String -> IO (())
delete_impl this value = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete) e)
            ) $ do
            Control.Monad.void (AbSqlBean.deleteWhere_j2_super this.base (jget ((jio (EntryData.getInstance))).iD) value)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete))
        pure ()


-- throws Exception
get_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
get_j1 object_ a1 = jmethod object_ "get" (\() -> (get_j1_impl (javaCast object_ :: AdvertisementAreasEntity))) () a1

get_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
get_j1_super object_ a1 = (get_j1_impl (javaCast object_ :: AdvertisementAreasEntity)) a1

get_j1_impl :: AdvertisementAreasEntity -> String -> IO (BasicArrayList.BasicArrayList)
get_j1_impl this storeName = do
        keysAndValues <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put keysAndValues (jget ((jio (StoreFrontData.getInstance))).nAME) storeName)
        hashMapVector <- (AbSqlBean.getRows_j1_super this.base keysAndValues)
        vector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        size <- (BasicArrayList.size hashMapVector)
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            hashMap <- jpure ((javaCast (jio (BasicArrayList.get hashMapVector index)) :: HashMap.HashMap))
            when (hashMap /= javaNull) $ do
                Control.Monad.void (BasicArrayList.add vector (javaCast (jio (AdvertisementArea.new_1 hashMap)) :: AdvertisementAreaInterface.AdvertisementAreaInterface))
        jpure (vector)


-- throws Exception
get_j2 :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AdvertisementAreaInterface.AdvertisementAreaInterface)
get_j2 object_ a1 a2 = jmethod object_ "get_2" (\() -> (get_j2_impl (javaCast object_ :: AdvertisementAreasEntity))) () a1 a2

get_j2_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AdvertisementAreaInterface.AdvertisementAreaInterface)
get_j2_super object_ a1 a2 = (get_j2_impl (javaCast object_ :: AdvertisementAreasEntity)) a1 a2

get_j2_impl :: AdvertisementAreasEntity -> String -> String -> IO (AdvertisementAreaInterface.AdvertisementAreaInterface)
get_j2_impl this storeName advertisementAreaName = do
    javaCatchReturn $ do
        keysAndValues <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put keysAndValues (jget ((jio (StoreFrontData.getInstance))).nAME) storeName)
        Control.Monad.void (HashMap.put keysAndValues (jget ((jio (AdvertisementAreaData.getInstance))).nAME) advertisementAreaName)
        hashMap <- (AbSqlBean.getRow_super this.base keysAndValues)
        if (hashMap /= javaNull) then do
            javaReturn ((javaCast (jio (AdvertisementArea.new_1 hashMap)) :: AdvertisementAreaInterface.AdvertisementAreaInterface))
        else do
            javaReturn ((javaNull :: AdvertisementAreaInterface.AdvertisementAreaInterface))

-- The Java overloads of get by their parameter count
class JArity_AdvertisementAreasEntity_get f_ where
    get :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (BasicArrayList.BasicArrayList)) => JArity_AdvertisementAreasEntity_get (this_ -> a1 -> IO r_) where
    get = get_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), r_ ~ (AdvertisementAreaInterface.AdvertisementAreaInterface)) => JArity_AdvertisementAreasEntity_get (this_ -> a1 -> a2 -> IO r_) where
    get = get_j2


createTableStatement :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement object_ = jmethod object_ "createTableStatement" (\() -> (createTableStatement_impl (javaCast object_ :: AdvertisementAreasEntity))) ()

createTableStatement_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement_super object_ = (createTableStatement_impl (javaCast object_ :: AdvertisementAreasEntity))

createTableStatement_impl :: AdvertisementAreasEntity -> IO (String)
createTableStatement_impl this = do
        advertisementAreaData <- (AdvertisementAreaData.getInstance)
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).cREATE_TABLE))
        Control.Monad.void (StringMaker.append stringBuffer (jio (AbSqlBean.getTableName this)))
        Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).sTART))
        Control.Monad.void (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append stringBuffer (jget (advertisementAreaData).nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (jget ((jio (StoreFrontData.getInstance))).nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (jget (advertisementAreaData).dESCRIPTION)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (jget (advertisementAreaData).cONSTRAINTS)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).bLOB_NOT_NULL)))) (jget ((jio (AdvertisementCampaignData.getInstance))).nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (jget ((jio (EntryData.getInstance))).tIMECREATED)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jio (EntryData.getInstance))).lASTMODIFIED)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).pRIMARY_KEY)))) (jget (advertisementAreaData).nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).eND))
        (StringMaker.toString stringBuffer)


createTable :: (JavaObjectClass this_) => this_ -> IO (String)
createTable object_ = jmethod object_ "createTable_0" (\() -> (createTable_impl (javaCast object_ :: AdvertisementAreasEntity))) ()

createTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTable_super object_ = (createTable_impl (javaCast object_ :: AdvertisementAreasEntity))

createTable_impl :: AdvertisementAreasEntity -> IO (String)
createTable_impl this = do
        returnStr <- (AbSqlBean.createTable_super this.base (jio (AdvertisementAreasEntity.createTableStatement this)))
        jpure (returnStr)


update :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: AdvertisementAreasEntity))) () a1

update_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: AdvertisementAreasEntity)) a1

update_impl :: AdvertisementAreasEntity -> HashMap.HashMap -> IO (())
update_impl this updatedValues = do
        Control.Monad.void (AbSqlBean.updateWhere_j3_super this.base (jget ((jio (AdvertisementAreaData.getInstance))).nAME) (javaCast (jio (HashMap.get updatedValues (jget ((jio (AdvertisementAreaData.getInstance))).nAME))) :: String) updatedValues)
        pure ()


dropTable :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable object_ = jmethod object_ "dropTable" (\() -> (dropTable_impl (javaCast object_ :: AdvertisementAreasEntity))) ()

dropTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable_super object_ = (dropTable_impl (javaCast object_ :: AdvertisementAreasEntity))

dropTable_impl :: AdvertisementAreasEntity -> IO (String)
dropTable_impl this = do
        (AbSqlBean.dropTable_super this.base)


insert :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert object_ a1 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: AdvertisementAreasEntity))) () a1

insert_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert_super object_ a1 = (insert_impl (javaCast object_ :: AdvertisementAreasEntity)) a1

insert_impl :: AdvertisementAreasEntity -> BasicArrayList.BasicArrayList -> IO (())
insert_impl this values = do
        Control.Monad.void (AbSqlBean.insert_super this.base values)
        pure ()



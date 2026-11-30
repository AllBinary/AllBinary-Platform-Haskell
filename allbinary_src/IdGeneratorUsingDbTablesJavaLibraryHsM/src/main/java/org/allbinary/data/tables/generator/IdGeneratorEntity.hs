{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2002 AllBinary 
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
-- package org.allbinary.data.tables.generator
module IdGeneratorEntity (module IdGeneratorEntity, module AbSqlBean) where

import AbSqlBean hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, get, get_super, get_impl, insert, insert_super, insert_impl, delete, delete_super, delete_impl, update_j2, update_j2_super, update_j2_impl, update, update_j1, update_j1_super, update_j1_impl, update, createTable, createTable_super, createTable_impl, dropTable, dropTable_super, dropTable_impl, deleteWhere, deleteWhere_super, deleteWhere_impl, logUtil, tableName, tableData, nAME, vALUE)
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
import qualified UserDbInitInfo -- org.allbinary.business.init.db.UserDbInitInfo
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlBean -- org.allbinary.logic.communication.sql.AbSqlBean
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified IdGeneratorEntityInterface

default (Int, Int64, Double)

-- implements IdGeneratorEntityInterface
data IdGeneratorEntity = IdGeneratorEntity
    { header_ :: JavaHeader
    , base :: AbSqlBean.AbSqlBean
    , logUtil :: IORef (LogUtil.LogUtil)
    , tableName :: IORef (String)
    , tableData :: IORef (String)
    , nAME :: IORef (String)
    , vALUE :: IORef (String)
    }

instance JavaNull IdGeneratorEntity where
    javaNull = javaNullRecord "IdGeneratorEntity"

instance JavaEquals IdGeneratorEntity where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq IdGeneratorEntity where
    (==) = jrecordEquals

instance JavaObjectClass IdGeneratorEntity where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.generator.IdGeneratorEntity"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlBean.AbSqlBean) a => JavaFieldOf.JFieldOf n IdGeneratorEntity a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" IdGeneratorEntity a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tableName" IdGeneratorEntity a where
    jfieldOf object = object.tableName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tableData" IdGeneratorEntity a where
    jfieldOf object = object.tableData

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" IdGeneratorEntity a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALUE" IdGeneratorEntity a where
    jfieldOf object = object.vALUE

newRecord_ :: IO IdGeneratorEntity
newRecord_ = do
    base <- AbSqlBean.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    tableName <- newIORef ""
    tableData <- newIORef ""
    nAME <- newIORef ""
    vALUE <- newIORef ""
    let this = IdGeneratorEntity header_ base logUtil tableName tableData nAME vALUE
    jregisterLevel header_ this
    IdGeneratorEntityInterface.registerInterface_ header_
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "update" (\() -> update_j2_impl this)
    jregisterMethod header_ "update_1" (\() -> update_j1_impl this)
    jregisterMethod header_ "createTable_0" (\() -> createTable_impl this)
    jregisterMethod header_ "dropTable" (\() -> dropTable_impl this)
    jregisterMethod header_ "deleteWhere" (\() -> deleteWhere_impl this)
    pure this

initFields_ :: IdGeneratorEntity -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.tableName ("idgenerator")
    jset this.nAME ("NAME")
    jset this.vALUE ("VALUE")
    pure ()

new_ :: IO IdGeneratorEntity
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: IdGeneratorEntity -> IO ()
init_ this = do
        AbSqlBean.init_1 this.base (javaCast (jio (UserDbInitInfo.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).cREATE_TABLE)))) (jget this.tableName)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).sTART)))) (jget this.nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (jget this.vALUE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).pRIMARY_KEY)))) (jget this.nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).eND)))))
        jset (this).tableData (assignedValue)
        Control.Monad.void (AbSqlBean.setTableName_super this.base (jget (this).tableName))
        pure ()


-- throws Exception
get :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: IdGeneratorEntity))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int64)
get_super object_ a1 = (get_impl (javaCast object_ :: IdGeneratorEntity)) a1

get_impl :: IdGeneratorEntity -> String -> IO (Int64)
get_impl this name = do
        keysAndValues <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put keysAndValues (jget (this).nAME) name)
        hashMap <- (AbSqlBean.getRow_super this.base keysAndValues)
        when ((Prelude.fromEnum (Prelude.compare ((javaCast (jio (HashMap.get hashMap (jget (this).nAME))) :: String)) name) - 1) /= 0) $ do
            javaThrow ((JavaException "Exception" "results do not match"))
        value <- jpure ((javaCast (jio (HashMap.get hashMap (jget (this).vALUE))) :: String))
        (jparseLong value)


insert :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert object_ a1 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: IdGeneratorEntity))) () a1

insert_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert_super object_ a1 = (insert_impl (javaCast object_ :: IdGeneratorEntity)) a1

insert_impl :: IdGeneratorEntity -> BasicArrayList.BasicArrayList -> IO (())
insert_impl this values = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget (JavaFieldOf.jfieldOf @"iNSERT" this)) e)
            ) $ do
            Control.Monad.void (AbSqlBean.insert_super this.base values)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this (jget (JavaFieldOf.jfieldOf @"iNSERT" this)))
        pure ()


delete :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete object_ a1 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: IdGeneratorEntity))) () a1

delete_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
delete_super object_ a1 = (delete_impl (javaCast object_ :: IdGeneratorEntity)) a1

delete_impl :: IdGeneratorEntity -> String -> IO (())
delete_impl this value = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete) e)
            ) $ do
            Control.Monad.void (AbSqlBean.deleteWhere_j2_super this.base (jget (this).nAME) value)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).delete))
        pure ()


update_j2 :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
update_j2 object_ a1 a2 = jmethod object_ "update" (\() -> (update_j2_impl (javaCast object_ :: IdGeneratorEntity))) () a1 a2

update_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int64 -> IO (())
update_j2_super object_ a1 a2 = (update_j2_impl (javaCast object_ :: IdGeneratorEntity)) a1 a2

update_j2_impl :: IdGeneratorEntity -> String -> Int64 -> IO (())
update_j2_impl this name value = do
        map <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put map (jget (this).nAME) name)
        Control.Monad.void (HashMap.put map (jget (this).vALUE) (javaToString value))
        Control.Monad.void (IdGeneratorEntity.update_j1 this map)
        pure ()


update_j1 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update_j1 object_ a1 = jmethod object_ "update_1" (\() -> (update_j1_impl (javaCast object_ :: IdGeneratorEntity))) () a1

update_j1_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> IO (())
update_j1_super object_ a1 = (update_j1_impl (javaCast object_ :: IdGeneratorEntity)) a1

update_j1_impl :: IdGeneratorEntity -> HashMap.HashMap -> IO (())
update_j1_impl this hashMap = do
        Control.Monad.void (AbSqlBean.updateWhere_j3_super this.base (jget (this).nAME) (javaCast (jio (HashMap.get hashMap (jget (this).nAME))) :: String) hashMap)
        pure ()

-- The Java overloads of update by their parameter count
class JArity_IdGeneratorEntity_update f_ where
    update :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int64), r_ ~ (())) => JArity_IdGeneratorEntity_update (this_ -> a1 -> a2 -> IO r_) where
    update = update_j2
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), r_ ~ (())) => JArity_IdGeneratorEntity_update (this_ -> a1 -> IO r_) where
    update = update_j1


createTable :: (JavaObjectClass this_) => this_ -> IO (String)
createTable object_ = jmethod object_ "createTable_0" (\() -> (createTable_impl (javaCast object_ :: IdGeneratorEntity))) ()

createTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTable_super object_ = (createTable_impl (javaCast object_ :: IdGeneratorEntity))

createTable_impl :: IdGeneratorEntity -> IO (String)
createTable_impl this = do
        returnStr <- (AbSqlBean.createTable_super this.base (jget this.tableData))
        jpure (returnStr)


dropTable :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable object_ = jmethod object_ "dropTable" (\() -> (dropTable_impl (javaCast object_ :: IdGeneratorEntity))) ()

dropTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable_super object_ = (dropTable_impl (javaCast object_ :: IdGeneratorEntity))

dropTable_impl :: IdGeneratorEntity -> IO (String)
dropTable_impl this = do
        (AbSqlBean.dropTable_super this.base)


deleteWhere :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere object_ a1 a2 = jmethod object_ "deleteWhere" (\() -> (deleteWhere_impl (javaCast object_ :: IdGeneratorEntity))) () a1 a2

deleteWhere_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere_super object_ a1 a2 = (deleteWhere_impl (javaCast object_ :: IdGeneratorEntity)) a1 a2

deleteWhere_impl :: IdGeneratorEntity -> String -> String -> IO (())
deleteWhere_impl this key value = do
        Control.Monad.void (AbSqlBean.deleteWhere_j2_super this.base key value)
        pure ()



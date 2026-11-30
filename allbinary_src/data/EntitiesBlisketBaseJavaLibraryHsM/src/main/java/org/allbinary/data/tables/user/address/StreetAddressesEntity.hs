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
-- package org.allbinary.data.tables.user.address
module StreetAddressesEntity (module StreetAddressesEntity, module AbSqlBean) where

import AbSqlBean hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, remove, remove_super, remove_impl, add_j1, add_j1_super, add_j1_impl, add, add_j2, add_j2_super, add_j2_impl, add, update, update_super, update_impl, getLastId, getLastId_super, getLastId_impl, get_j0, get_j0_super, get_j0_impl, get, get_j1, get_j1_super, get_j1_impl, get, getDefault, getDefault_super, getDefault_impl, setDefault, setDefault_super, setDefault_impl, getUserName, getUserName_super, getUserName_impl, createTableStatement, createTableStatement_super, createTableStatement_impl, createTable, createTable_super, createTable_impl, drop, drop_super, drop_impl, dropTable, dropTable_super, dropTable_impl, logUtil, userName)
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
import qualified Calendar -- java.util.Calendar
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified UserDbInitInfo -- org.allbinary.business.init.db.UserDbInitInfo
import qualified UserData -- org.allbinary.business.user.UserData
import qualified StreetAddress -- org.allbinary.business.user.address.StreetAddress
import qualified StreetAddressData -- org.allbinary.business.user.address.StreetAddressData
import qualified TableDataFactory -- org.allbinary.data.tables.TableDataFactory
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlBean -- org.allbinary.logic.communication.sql.AbSqlBean
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified StreetAddressesEntityInterface

default (Int, Int64, Double)

-- implements StreetAddressesEntityInterface
data StreetAddressesEntity = StreetAddressesEntity
    { header_ :: JavaHeader
    , base :: AbSqlBean.AbSqlBean
    , logUtil :: IORef (LogUtil.LogUtil)
    , userName :: IORef (String)
    }

instance JavaNull StreetAddressesEntity where
    javaNull = javaNullRecord "StreetAddressesEntity"

instance JavaEquals StreetAddressesEntity where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StreetAddressesEntity where
    (==) = jrecordEquals

instance JavaObjectClass StreetAddressesEntity where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.user.address.StreetAddressesEntity"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlBean.AbSqlBean) a => JavaFieldOf.JFieldOf n StreetAddressesEntity a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StreetAddressesEntity a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userName" StreetAddressesEntity a where
    jfieldOf object = object.userName

newRecord_ :: IO StreetAddressesEntity
newRecord_ = do
    base <- AbSqlBean.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    userName <- newIORef ""
    let this = StreetAddressesEntity header_ base logUtil userName
    jregisterLevel header_ this
    StreetAddressesEntityInterface.registerInterface_ header_
    jregisterMethod header_ "remove" (\() -> remove_impl this)
    jregisterMethod header_ "add" (\() -> add_j1_impl this)
    jregisterMethod header_ "add_2" (\() -> add_j2_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "getLastId" (\() -> getLastId_impl this)
    jregisterMethod header_ "get" (\() -> get_j0_impl this)
    jregisterMethod header_ "get_1" (\() -> get_j1_impl this)
    jregisterMethod header_ "getDefault" (\() -> getDefault_impl this)
    jregisterMethod header_ "setDefault" (\() -> setDefault_impl this)
    jregisterMethod header_ "getUserName" (\() -> getUserName_impl this)
    jregisterMethod header_ "createTableStatement" (\() -> createTableStatement_impl this)
    jregisterMethod header_ "createTable_0" (\() -> createTable_impl this)
    jregisterMethod header_ "drop" (\() -> drop_impl this)
    jregisterMethod header_ "dropTable" (\() -> dropTable_impl this)
    pure this

initFields_ :: StreetAddressesEntity -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO StreetAddressesEntity
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: StreetAddressesEntity -> IO ()
init_ this = do
        AbSqlBean.init_1 this.base (javaCast (jio (UserDbInitInfo.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()

new_1 :: String -> IO StreetAddressesEntity
new_1 userName = do
    this <- newRecord_
    init_1 this userName
    pure this

init_1 :: StreetAddressesEntity -> String -> IO ()
init_1 this userName = do
        AbSqlBean.init_1 this.base (javaCast (jio (UserDbInitInfo.new_)))
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).userName (userName)
        pure ()


remove :: (JavaObjectClass this_) => this_ -> Int -> IO (())
remove object_ a1 = jmethod object_ "remove" (\() -> (remove_impl (javaCast object_ :: StreetAddressesEntity))) () a1

remove_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
remove_super object_ a1 = (remove_impl (javaCast object_ :: StreetAddressesEntity)) a1

remove_impl :: StreetAddressesEntity -> Int -> IO (())
remove_impl this index = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this "remove" e)
            ) $ do
            whereHashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put whereHashMap (UserData.uSERNAME) (jget (this).userName))
            Control.Monad.void (HashMap.put whereHashMap (StreetAddressData.iD) (javaCast (javaToString index) :: String))
            Control.Monad.void (AbSqlBean.deleteWhere_j1_super this.base whereHashMap)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this "remove")
        pure ()


add_j1 :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> IO (())
add_j1 object_ a1 = jmethod object_ "add" (\() -> (add_j1_impl (javaCast object_ :: StreetAddressesEntity))) () a1

add_j1_super :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> IO (())
add_j1_super object_ a1 = (add_j1_impl (javaCast object_ :: StreetAddressesEntity)) a1

add_j1_impl :: StreetAddressesEntity -> StreetAddress.StreetAddress -> IO (())
add_j1_impl this address = do
        Control.Monad.void (StreetAddressesEntity.add_j2 this address (jget ((jio (TableDataFactory.getInstance))).iNTEGER_MAX_VALUE_STRING))
        pure ()


add_j2 :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> String -> IO (())
add_j2 object_ a1 a2 = jmethod object_ "add_2" (\() -> (add_j2_impl (javaCast object_ :: StreetAddressesEntity))) () a1 a2

add_j2_super :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> String -> IO (())
add_j2_super object_ a1 a2 = (add_j2_impl (javaCast object_ :: StreetAddressesEntity)) a1 a2

add_j2_impl :: StreetAddressesEntity -> StreetAddress.StreetAddress -> String -> IO (())
add_j2_impl this address index = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this "add" e)
            ) $ do
            values <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            Control.Monad.void (BasicArrayList.add values index)
            Control.Monad.void (BasicArrayList.add values (jget (this).userName))
            Control.Monad.void (BasicArrayList.add values (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getName address)))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getStreet address)))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getCity address)))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getState address)))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getCode address)))
            Control.Monad.void (BasicArrayList.add values (jio (StreetAddress.getCountry address)))
            calendar <- (Calendar.getInstance)
            time <- (jnewString (javaToString (Prelude.fromIntegral ((jio (Calendar.getTimeInMillis calendar))) :: Int64)))
            Control.Monad.void (BasicArrayList.add values time)
            Control.Monad.void (AbSqlBean.insert_super this.base values)
            Control.Monad.void (StreetAddressesEntity.setDefault this (jio (StreetAddressesEntity.getLastId this)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this "add")
        pure ()

-- The Java overloads of add by their parameter count
class JArity_StreetAddressesEntity_add f_ where
    add :: f_
instance (JavaObjectClass this_, a1 ~ (StreetAddress.StreetAddress), r_ ~ (())) => JArity_StreetAddressesEntity_add (this_ -> a1 -> IO r_) where
    add = add_j1
instance (JavaObjectClass this_, a1 ~ (StreetAddress.StreetAddress), a2 ~ (String), r_ ~ (())) => JArity_StreetAddressesEntity_add (this_ -> a1 -> a2 -> IO r_) where
    add = add_j2


update :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> IO (())
update object_ a1 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: StreetAddressesEntity))) () a1

update_super :: (JavaObjectClass this_) => this_ -> StreetAddress.StreetAddress -> IO (())
update_super object_ a1 = (update_impl (javaCast object_ :: StreetAddressesEntity)) a1

update_impl :: StreetAddressesEntity -> StreetAddress.StreetAddress -> IO (())
update_impl this address = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this "add" e)
            ) $ do
            addressHashMap <- (StreetAddress.toHashMap address)
            whereKeyValuePairs <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put whereKeyValuePairs (StreetAddressData.iD) (jio (StreetAddress.getId address)))
            Control.Monad.void (HashMap.put whereKeyValuePairs (UserData.uSERNAME) (jget (this).userName))
            Control.Monad.void (AbSqlBean.updateWhere_j2_super this.base whereKeyValuePairs addressHashMap)
            Control.Monad.void (StreetAddressesEntity.setDefault this (jio (StreetAddress.getId address)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this "update")
        pure ()


getLastId :: (JavaObjectClass this_) => this_ -> IO (String)
getLastId object_ = jmethod object_ "getLastId" (\() -> (getLastId_impl (javaCast object_ :: StreetAddressesEntity))) ()

getLastId_super :: (JavaObjectClass this_) => this_ -> IO (String)
getLastId_super object_ = (getLastId_impl (javaCast object_ :: StreetAddressesEntity))

getLastId_impl :: StreetAddressesEntity -> IO (String)
getLastId_impl this = do
        (AbSqlBean.getLargestIntegerInColumnWhere_super this.base (StreetAddressData.iD) (UserData.uSERNAME) (jget this.userName))


get_j0 :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
get_j0 object_ = jmethod object_ "get" (\() -> (get_j0_impl (javaCast object_ :: StreetAddressesEntity))) ()

get_j0_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
get_j0_super object_ = (get_j0_impl (javaCast object_ :: StreetAddressesEntity))

get_j0_impl :: StreetAddressesEntity -> IO (BasicArrayList.BasicArrayList)
get_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET) e)
            javaReturn ((javaNull :: BasicArrayList.BasicArrayList))
            ) $ do
            streetAddressVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            keyAndValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put keyAndValue (UserData.uSERNAME) (jget (this).userName))
            addressList <- (AbSqlBean.getRows_j1_super this.base keyAndValue)
            size <- (BasicArrayList.size addressList)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                addressHashMap <- jpure ((javaCast (jio (BasicArrayList.get addressList index)) :: HashMap.HashMap))
                streetAddress <- (StreetAddress.new_1 addressHashMap)
                when (streetAddress /= javaNull) $ do
                    Control.Monad.void (BasicArrayList.add streetAddressVector streetAddress)
            javaReturn (streetAddressVector)


get_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (StreetAddress.StreetAddress)
get_j1 object_ a1 = jmethod object_ "get_1" (\() -> (get_j1_impl (javaCast object_ :: StreetAddressesEntity))) () a1

get_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (StreetAddress.StreetAddress)
get_j1_super object_ a1 = (get_j1_impl (javaCast object_ :: StreetAddressesEntity)) a1

get_j1_impl :: StreetAddressesEntity -> Int -> IO (StreetAddress.StreetAddress)
get_j1_impl this index = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET) e)
            javaReturn ((javaNull :: StreetAddress.StreetAddress))
            ) $ do
            keyAndValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put keyAndValue (UserData.uSERNAME) (jget (this).userName))
            Control.Monad.void (HashMap.put keyAndValue (StreetAddressData.iD) (javaToString index))
            addressHashMap <- (AbSqlBean.getRow_super this.base keyAndValue)
            if (addressHashMap /= javaNull) then do
                javaReturn =<< (StreetAddress.new_1 addressHashMap)
            else do
                javaReturn ((javaNull :: StreetAddress.StreetAddress))

-- The Java overloads of get by their parameter count
class JArity_StreetAddressesEntity_get f_ where
    get :: f_
instance (JavaObjectClass this_, r_ ~ (BasicArrayList.BasicArrayList)) => JArity_StreetAddressesEntity_get (this_ -> IO r_) where
    get = get_j0
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (StreetAddress.StreetAddress)) => JArity_StreetAddressesEntity_get (this_ -> a1 -> IO r_) where
    get = get_j1


getDefault :: (JavaObjectClass this_) => this_ -> IO (StreetAddress.StreetAddress)
getDefault object_ = jmethod object_ "getDefault" (\() -> (getDefault_impl (javaCast object_ :: StreetAddressesEntity))) ()

getDefault_super :: (JavaObjectClass this_) => this_ -> IO (StreetAddress.StreetAddress)
getDefault_super object_ = (getDefault_impl (javaCast object_ :: StreetAddressesEntity))

getDefault_impl :: StreetAddressesEntity -> IO (StreetAddress.StreetAddress)
getDefault_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this "getDefault" e)
            javaReturn ((javaNull :: StreetAddress.StreetAddress))
            ) $ do
            addressHashMap <- newIORef =<< (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            updateKeyAndValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put updateKeyAndValue (StreetAddressData.dEFAULT) (StreetAddressData.dEFAULT))
            Control.Monad.void (HashMap.put updateKeyAndValue (UserData.uSERNAME) (jget (this).userName))
            assignedValue <- (AbSqlBean.getRow_super this.base updateKeyAndValue)
            jset addressHashMap (assignedValue)
            if ((jget addressHashMap) /= javaNull) then do
                streetAddress <- (StreetAddress.new_1 (jget addressHashMap))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this "getDefault")
                javaReturn (streetAddress)
            else do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "No Default Address Found" this "getDefault")
                javaReturn ((javaNull :: StreetAddress.StreetAddress))


setDefault :: (JavaObjectClass this_) => this_ -> String -> IO (())
setDefault object_ a1 = jmethod object_ "setDefault" (\() -> (setDefault_impl (javaCast object_ :: StreetAddressesEntity))) () a1

setDefault_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setDefault_super object_ a1 = (setDefault_impl (javaCast object_ :: StreetAddressesEntity)) a1

setDefault_impl :: StreetAddressesEntity -> String -> IO (())
setDefault_impl this value = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).fAILURE) this "setShippingAddress" e)
            ) $ do
            updateKeyAndValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            whereKeyAndValue <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            Control.Monad.void (HashMap.put whereKeyAndValue (UserData.uSERNAME) (jget (this).userName))
            streetAddress <- (StreetAddressesEntity.getDefault this)
            when (streetAddress /= javaNull) $ do
                Control.Monad.void (HashMap.put updateKeyAndValue (StreetAddressData.dEFAULT) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
                Control.Monad.void (HashMap.put whereKeyAndValue (StreetAddressData.iD) (jio (StreetAddress.getId streetAddress)))
                Control.Monad.void (AbSqlBean.updateWhere_j2_super this.base whereKeyAndValue updateKeyAndValue)
            Control.Monad.void (HashMap.put whereKeyAndValue (StreetAddressData.iD) value)
            Control.Monad.void (HashMap.put updateKeyAndValue (StreetAddressData.dEFAULT) (StreetAddressData.dEFAULT))
            Control.Monad.void (AbSqlBean.updateWhere_j2_super this.base whereKeyAndValue updateKeyAndValue)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sUCCESS) this "setDefault")
        pure ()


getUserName :: (JavaObjectClass this_) => this_ -> IO (String)
getUserName object_ = jmethod object_ "getUserName" (\() -> (getUserName_impl (javaCast object_ :: StreetAddressesEntity))) ()

getUserName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getUserName_super object_ = (getUserName_impl (javaCast object_ :: StreetAddressesEntity))

getUserName_impl :: StreetAddressesEntity -> IO (String)
getUserName_impl this = do
        jpure ((jget (this).userName))


createTableStatement :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement object_ = jmethod object_ "createTableStatement" (\() -> (createTableStatement_impl (javaCast object_ :: StreetAddressesEntity))) ()

createTableStatement_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTableStatement_super object_ = (createTableStatement_impl (javaCast object_ :: StreetAddressesEntity))

createTableStatement_impl :: StreetAddressesEntity -> IO (String)
createTableStatement_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append stringBuffer (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).cREATE_TABLE)))) (jio (AbSqlBean.getTableName this))))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).sTART)))) (StreetAddressData.iD)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)))) (UserData.uSERNAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (StreetAddressData.dEFAULT)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (StreetAddressData.nAME)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN_NOT_NULL)))) (StreetAddressData.sTREET)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN)))) (StreetAddressData.cITY)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN)))) (StreetAddressData.sTATE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN)))) (StreetAddressData.cODE)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN)))) (StreetAddressData.cOUNTRY)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_CHAR_COLUMN)))) (jget ((jio (EntryData.getInstance))).tIMECREATED)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlTypeStrings" (this)))).mAX_BIG_INT_UNSIGNED_NOT_NULL)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).pRIMARY_KEY)))) (StreetAddressData.iD)))) (jget ((jget (JavaFieldOf.jfieldOf @"sqlStrings" (this)))).eND))
        (StringMaker.toString stringBuffer)


createTable :: (JavaObjectClass this_) => this_ -> IO (String)
createTable object_ = jmethod object_ "createTable_0" (\() -> (createTable_impl (javaCast object_ :: StreetAddressesEntity))) ()

createTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
createTable_super object_ = (createTable_impl (javaCast object_ :: StreetAddressesEntity))

createTable_impl :: StreetAddressesEntity -> IO (String)
createTable_impl this = do
        (AbSqlBean.createTable_super this.base (jio (StreetAddressesEntity.createTableStatement this)))


drop :: (JavaObjectClass this_) => this_ -> IO (String)
drop object_ = jmethod object_ "drop" (\() -> (drop_impl (javaCast object_ :: StreetAddressesEntity))) ()

drop_super :: (JavaObjectClass this_) => this_ -> IO (String)
drop_super object_ = (drop_impl (javaCast object_ :: StreetAddressesEntity))

drop_impl :: StreetAddressesEntity -> IO (String)
drop_impl this = do
        (AbSqlBean.dropTable_super this.base)


dropTable :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable object_ = jmethod object_ "dropTable" (\() -> (dropTable_impl (javaCast object_ :: StreetAddressesEntity))) ()

dropTable_super :: (JavaObjectClass this_) => this_ -> IO (String)
dropTable_super object_ = (dropTable_impl (javaCast object_ :: StreetAddressesEntity))

dropTable_impl :: StreetAddressesEntity -> IO (String)
dropTable_impl this = do
        (AbSqlBean.dropTable_super this.base)



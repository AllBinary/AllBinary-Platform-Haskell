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
module BillingAddressHelper (module BillingAddressHelper, module Table) where

import Table hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getAddressForm, getAddressForm_super, getAddressForm_impl, drop, drop_super, drop_impl, create, create_super, create_impl, restore, restore_super, restore_impl, backup, backup_super, backup_impl, insert, insert_super, insert_impl, update, update_super, update_impl, setToShippingAddress, setToShippingAddress_super, setToShippingAddress_impl, delete, delete_super, delete_impl, set, set_super, set_impl, logUtil, stringUtil, weblisketSession, request, userName, streetAddress, portion)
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
import qualified BasicArrayList -- same package or java.lang
import qualified StreetAddressesEntity -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified Portion -- org.allbinary.business.installer.Portion
import qualified UserData -- org.allbinary.business.user.UserData
import qualified StreetAddress -- org.allbinary.business.user.address.StreetAddress
import qualified BillingAddressesEntity -- org.allbinary.data.tables.user.address.billing.BillingAddressesEntity
import qualified BillingAddressesEntityFactory -- org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory
import qualified ShippingAddressesEntityFactory -- org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory
import qualified WeblisketSession -- org.allbinary.logic.communication.http.request.session.WeblisketSession
import qualified WeblisketSessionData -- org.allbinary.logic.communication.http.request.session.WeblisketSessionData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlTableUtil -- org.allbinary.logic.communication.sql.AbSqlTableUtil
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified Table

default (Int, Int64, Double)

data BillingAddressHelper = BillingAddressHelper
    { header_ :: JavaHeader
    , base :: Table.Table
    , logUtil :: IORef (LogUtil.LogUtil)
    , stringUtil :: IORef (StringUtil.StringUtil)
    , weblisketSession :: IORef (WeblisketSession.WeblisketSession)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , userName :: IORef (String)
    , streetAddress :: IORef (StreetAddress.StreetAddress)
    , portion :: IORef (Portion.Portion)
    }

instance JavaNull BillingAddressHelper where
    javaNull = javaNullRecord "BillingAddressHelper"

instance JavaEquals BillingAddressHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BillingAddressHelper where
    (==) = jrecordEquals

instance JavaObjectClass BillingAddressHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.BillingAddressHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Table.Table) a => JavaFieldOf.JFieldOf n BillingAddressHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BillingAddressHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (StringUtil.StringUtil)) => JavaFieldOf.JFieldOf "stringUtil" BillingAddressHelper a where
    jfieldOf object = object.stringUtil

instance (a ~ (WeblisketSession.WeblisketSession)) => JavaFieldOf.JFieldOf "weblisketSession" BillingAddressHelper a where
    jfieldOf object = object.weblisketSession

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" BillingAddressHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userName" BillingAddressHelper a where
    jfieldOf object = object.userName

instance (a ~ (StreetAddress.StreetAddress)) => JavaFieldOf.JFieldOf "streetAddress" BillingAddressHelper a where
    jfieldOf object = object.streetAddress

instance (a ~ (Portion.Portion)) => JavaFieldOf.JFieldOf "portion" BillingAddressHelper a where
    jfieldOf object = object.portion

newRecord_ :: IO BillingAddressHelper
newRecord_ = do
    base <- Table.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    stringUtil <- newIORef javaNull
    weblisketSession <- newIORef javaNull
    request <- newIORef javaNull
    userName <- newIORef ""
    streetAddress <- newIORef javaNull
    portion <- newIORef javaNull
    let this = BillingAddressHelper header_ base logUtil stringUtil weblisketSession request userName streetAddress portion
    jregisterLevel header_ this
    jregisterMethod header_ "getAddressForm" (\() -> getAddressForm_impl this)
    jregisterMethod header_ "drop" (\() -> drop_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "restore" (\() -> restore_impl this)
    jregisterMethod header_ "backup" (\() -> backup_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    jregisterMethod header_ "setToShippingAddress" (\() -> setToShippingAddress_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "set" (\() -> set_impl this)
    pure this

initFields_ :: BillingAddressHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.stringUtil =<< (StringUtil.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO BillingAddressHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: BillingAddressHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        Table.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        assignedValue <- (WeblisketSession.new_2 hashMap pageContext)
        jset (this).weblisketSession (assignedValue)
        assignedValue <- (Portion.new_1 hashMap)
        jset (this).portion (assignedValue)
        Control.Monad.void (BillingAddressHelper.getAddressForm this)
        pure ()


getAddressForm :: (JavaObjectClass this_) => this_ -> IO (())
getAddressForm object_ = jmethod object_ "getAddressForm" (\() -> (getAddressForm_impl (javaCast object_ :: BillingAddressHelper))) ()

getAddressForm_super :: (JavaObjectClass this_) => this_ -> IO (())
getAddressForm_super object_ = (getAddressForm_impl (javaCast object_ :: BillingAddressHelper))

getAddressForm_impl :: BillingAddressHelper -> IO (())
getAddressForm_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (UserData.uSERNAME))
        jset (this).userName (assignedValue)
        when ((jget (this).userName) == javaNull) $ do
            assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) (WeblisketSessionData.rEMOVABLEUSERNAME))
            jset (this).userName (assignedValue)
        assignedValue <- (StreetAddress.new_1 (jget (this).request))
        jset (this).streetAddress (assignedValue)
        pure ()


drop :: (JavaObjectClass this_) => this_ -> IO (String)
drop object_ = jmethod object_ "drop" (\() -> (drop_impl (javaCast object_ :: BillingAddressHelper))) ()

drop_super :: (JavaObjectClass this_) => this_ -> IO (String)
drop_super object_ = (drop_impl (javaCast object_ :: BillingAddressHelper))

drop_impl :: BillingAddressHelper -> IO (String)
drop_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to drop Admin table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dROP) e)
            javaReturn (error)
            ) $ do
            success <- (BillingAddressesEntity.drop ((jio (BillingAddressesEntity.new_1 (jget ((jget (this).stringUtil)).eMPTY_STRING)))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dROP))
            javaReturn (success)


create :: (JavaObjectClass this_) => this_ -> IO (String)
create object_ = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: BillingAddressHelper))) ()

create_super :: (JavaObjectClass this_) => this_ -> IO (String)
create_super object_ = (create_impl (javaCast object_ :: BillingAddressHelper))

create_impl :: BillingAddressHelper -> IO (String)
create_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to create user table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "create()" e)
            javaReturn (error)
            ) $ do
            success <- (BillingAddressesEntity.createTable ((jio (BillingAddressesEntity.new_1 (jget ((jget (this).stringUtil)).eMPTY_STRING)))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "create()")
            javaReturn (success)


restore :: (JavaObjectClass this_) => this_ -> IO (String)
restore object_ = jmethod object_ "restore" (\() -> (restore_impl (javaCast object_ :: BillingAddressHelper))) ()

restore_super :: (JavaObjectClass this_) => this_ -> IO (String)
restore_super object_ = (restore_impl (javaCast object_ :: BillingAddressHelper))

restore_impl :: BillingAddressHelper -> IO (String)
restore_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to restore backup")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "restore()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Restore Successful")
            billingAddressesEntity <- (BillingAddressesEntity.new_1 (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            result <- (AbSqlTableUtil.restoreTable ((jio (AbSqlTableUtil.getInstance))) (javaCast billingAddressesEntity) (jget (this).portion))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "restore()")
            javaReturn (result)


backup :: (JavaObjectClass this_) => this_ -> IO (String)
backup object_ = jmethod object_ "backup" (\() -> (backup_impl (javaCast object_ :: BillingAddressHelper))) ()

backup_super :: (JavaObjectClass this_) => this_ -> IO (String)
backup_super object_ = (backup_impl (javaCast object_ :: BillingAddressHelper))

backup_impl :: BillingAddressHelper -> IO (String)
backup_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to make backup")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "backup()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Backup Successful")
            result <- (AbSqlTableUtil.backupTable ((jio (AbSqlTableUtil.getInstance))) (javaCast (jio (BillingAddressesEntity.new_1 (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "backup()")
            javaReturn (result)


insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: BillingAddressHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: BillingAddressHelper))

insert_impl :: BillingAddressHelper -> IO (String)
insert_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to add Billing Address")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "add()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Added Billing Address")
            Control.Monad.void (BillingAddressesEntityFactory.add ((jio (BillingAddressesEntityFactory.getInstance_j1 ((jio (BillingAddressesEntityFactory.getInstance_j0))) (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))) (jget (this).streetAddress))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "add()")
            javaReturn (success)


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: BillingAddressHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: BillingAddressHelper))

update_impl :: BillingAddressHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed update of a User Billing Address Table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Updated Billing Address")
            Control.Monad.void (BillingAddressesEntityFactory.update ((jio (BillingAddressesEntityFactory.getInstance_j1 ((jio (BillingAddressesEntityFactory.getInstance_j0))) (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))) (jget (this).streetAddress))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Successfull update of a user Billing Address table" this "update()")
            javaReturn (success)


setToShippingAddress :: (JavaObjectClass this_) => this_ -> IO (String)
setToShippingAddress object_ = jmethod object_ "setToShippingAddress" (\() -> (setToShippingAddress_impl (javaCast object_ :: BillingAddressHelper))) ()

setToShippingAddress_super :: (JavaObjectClass this_) => this_ -> IO (String)
setToShippingAddress_super object_ = (setToShippingAddress_impl (javaCast object_ :: BillingAddressHelper))

setToShippingAddress_impl :: BillingAddressHelper -> IO (String)
setToShippingAddress_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to Set Billing address to Shipping Address")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "setToShippingAddress()" e)
            javaReturn (error)
            ) $ do
            shippingAddressesEntityFactory <- (ShippingAddressesEntityFactory.getInstance_j0)
            streetAddress <- (ShippingAddressesEntityFactory.getDefault ((jio (ShippingAddressesEntityFactory.getInstance_j1 shippingAddressesEntityFactory (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))))
            if (streetAddress /= javaNull) then do
                Control.Monad.void (ShippingAddressesEntityFactory.add ((jio (ShippingAddressesEntityFactory.getInstance_j1 shippingAddressesEntityFactory (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))) streetAddress)
            else do
                javaReturn ("No Shipping Address")
            javaReturn ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: BillingAddressHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: BillingAddressHelper))

delete_impl :: BillingAddressHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to remove Billing Address")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "delete()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Removed Billing Address")
            Control.Monad.void (BillingAddressesEntityFactory.remove ((jio (BillingAddressesEntityFactory.getInstance_j1 ((jio (BillingAddressesEntityFactory.getInstance_j0))) (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))) (jio (jparseInt (jio (StreetAddress.getId ((jget (this).streetAddress)))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "delete()")
            javaReturn (success)


set :: (JavaObjectClass this_) => this_ -> IO (String)
set object_ = jmethod object_ "set" (\() -> (set_impl (javaCast object_ :: BillingAddressHelper))) ()

set_super :: (JavaObjectClass this_) => this_ -> IO (String)
set_super object_ = (set_impl (javaCast object_ :: BillingAddressHelper))

set_impl :: BillingAddressHelper -> IO (String)
set_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to set billing Address")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "set()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Set Billing Address")
            Control.Monad.void (BillingAddressesEntityFactory.setDefault ((jio (BillingAddressesEntityFactory.getInstance_j1 ((jio (BillingAddressesEntityFactory.getInstance_j0))) (jio (WeblisketSession.getUserName ((jget (this).weblisketSession))))))) (jio (StreetAddress.getId ((jget (this).streetAddress)))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "set()")
            javaReturn (success)



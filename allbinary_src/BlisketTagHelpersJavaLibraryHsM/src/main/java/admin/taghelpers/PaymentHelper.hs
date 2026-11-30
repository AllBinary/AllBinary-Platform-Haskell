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
module PaymentHelper (module PaymentHelper, module Table) where

import Table hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, insert, insert_super, insert_impl, select, select_super, select_impl, delete, delete_super, delete_impl, drop, drop_super, drop_impl, create, create_super, create_impl, restore, restore_super, restore_impl, backup, backup_super, backup_impl, update, update_super, update_impl, logUtil, weblisketSession, request, value, portion)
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
import qualified AbSqlBasic -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified Portion -- org.allbinary.business.installer.Portion
import qualified PaymentFactory -- org.allbinary.business.user.commerce.money.payment.PaymentFactory
import qualified PaymentInterface -- org.allbinary.business.user.commerce.money.payment.PaymentInterface
import qualified PaymentEntity -- org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity
import qualified PaymentEntityFactory -- org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory
import qualified WeblisketSession -- org.allbinary.logic.communication.http.request.session.WeblisketSession
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbSqlTableUtil -- org.allbinary.logic.communication.sql.AbSqlTableUtil
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified Table

default (Int, Int64, Double)

data PaymentHelper = PaymentHelper
    { header_ :: JavaHeader
    , base :: Table.Table
    , logUtil :: IORef (LogUtil.LogUtil)
    , weblisketSession :: IORef (WeblisketSession.WeblisketSession)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , value :: IORef (String)
    , portion :: IORef (Portion.Portion)
    }

instance JavaNull PaymentHelper where
    javaNull = javaNullRecord "PaymentHelper"

instance JavaEquals PaymentHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PaymentHelper where
    (==) = jrecordEquals

instance JavaObjectClass PaymentHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.PaymentHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Table.Table) a => JavaFieldOf.JFieldOf n PaymentHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PaymentHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (WeblisketSession.WeblisketSession)) => JavaFieldOf.JFieldOf "weblisketSession" PaymentHelper a where
    jfieldOf object = object.weblisketSession

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" PaymentHelper a where
    jfieldOf object = object.request

instance (a ~ (String)) => JavaFieldOf.JFieldOf "value" PaymentHelper a where
    jfieldOf object = object.value

instance (a ~ (Portion.Portion)) => JavaFieldOf.JFieldOf "portion" PaymentHelper a where
    jfieldOf object = object.portion

newRecord_ :: IO PaymentHelper
newRecord_ = do
    base <- Table.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    weblisketSession <- newIORef javaNull
    request <- newIORef javaNull
    value <- newIORef ""
    portion <- newIORef javaNull
    let this = PaymentHelper header_ base logUtil weblisketSession request value portion
    jregisterLevel header_ this
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "select" (\() -> select_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "drop" (\() -> drop_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "restore" (\() -> restore_impl this)
    jregisterMethod header_ "backup" (\() -> backup_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: PaymentHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO PaymentHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: PaymentHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        Table.init_ this.base
        initFields_ this
        jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
        assignedValue <- (WeblisketSession.new_2 hashMap pageContext)
        jset (this).weblisketSession (assignedValue)
        assignedValue <- (Portion.new_1 hashMap)
        jset (this).portion (assignedValue)
        Control.Monad.void (PaymentHelper.getFormData this)
        pure ()


getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: PaymentHelper))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: PaymentHelper))

getFormData_impl :: PaymentHelper -> IO (())
getFormData_impl this = do
        assignedValue <- (HttpServletRequest.getParameter ((jget (this).request)) "VALUE")
        jset (this).value (assignedValue)
        pure ()


insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: PaymentHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: PaymentHelper))

insert_impl :: PaymentHelper -> IO (String)
insert_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to add Payment")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "addPayment()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Added Payment")
            paymentEntity <- (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance))))
            paymentInterface <- (PaymentFactory.getInstance (javaCast (jget (this).request)))
            Control.Monad.void (PaymentEntity.add paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))) paymentInterface)
            Control.Monad.void (PaymentEntity.setDefault paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))) (jio (jparseInt (jio (PaymentEntity.getLastId paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "addPayment()")
            javaReturn (success)


select :: (JavaObjectClass this_) => this_ -> IO (String)
select object_ = jmethod object_ "select" (\() -> (select_impl (javaCast object_ :: PaymentHelper))) ()

select_super :: (JavaObjectClass this_) => this_ -> IO (String)
select_super object_ = (select_impl (javaCast object_ :: PaymentHelper))

select_impl :: PaymentHelper -> IO (String)
select_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to select Payment")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "selectPayment()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Selected Payment")
            paymentEntity <- (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance))))
            Control.Monad.void (PaymentEntity.setDefault paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))) (jio (jparseInt (jget (this).value))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "selectPayment()")
            javaReturn (success)


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: PaymentHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: PaymentHelper))

delete_impl :: PaymentHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to remove Payment")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "removePayment()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Removed Payment")
            paymentEntity <- (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance))))
            Control.Monad.void (PaymentEntity.remove paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))) (jio (jparseInt (jget (this).value))))
            paymentInterface <- (PaymentEntity.getDefault paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))))
            when (paymentInterface == javaNull) $ do
                Control.Monad.void (PaymentEntity.setDefault paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))) (jio (jparseInt (jio (PaymentEntity.getLastId paymentEntity (jio (WeblisketSession.getUserName ((jget (this).weblisketSession)))))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "removePayment()")
            javaReturn (success)


drop :: (JavaObjectClass this_) => this_ -> IO (String)
drop object_ = jmethod object_ "drop" (\() -> (drop_impl (javaCast object_ :: PaymentHelper))) ()

drop_super :: (JavaObjectClass this_) => this_ -> IO (String)
drop_super object_ = (drop_impl (javaCast object_ :: PaymentHelper))

drop_impl :: PaymentHelper -> IO (String)
drop_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to drop Admin table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dROP) e)
            javaReturn (error)
            ) $ do
            paymentEntity <- (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance))))
            success <- (PaymentEntity.dropTable paymentEntity)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dROP))
            javaReturn (success)


create :: (JavaObjectClass this_) => this_ -> IO (String)
create object_ = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: PaymentHelper))) ()

create_super :: (JavaObjectClass this_) => this_ -> IO (String)
create_super object_ = (create_impl (javaCast object_ :: PaymentHelper))

create_impl :: PaymentHelper -> IO (String)
create_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to create user table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "create()" e)
            javaReturn (error)
            ) $ do
            paymentEntity <- (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance))))
            success <- (PaymentEntity.createTable paymentEntity)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "create()")
            javaReturn (success)


restore :: (JavaObjectClass this_) => this_ -> IO (String)
restore object_ = jmethod object_ "restore" (\() -> (restore_impl (javaCast object_ :: PaymentHelper))) ()

restore_super :: (JavaObjectClass this_) => this_ -> IO (String)
restore_super object_ = (restore_impl (javaCast object_ :: PaymentHelper))

restore_impl :: PaymentHelper -> IO (String)
restore_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to restore backup")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "restore()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Restore Successful")
            result <- (AbSqlTableUtil.restoreTable ((jio (AbSqlTableUtil.getInstance))) (javaCast (jio (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance)))))) (jget this.portion))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "restore()")
            javaReturn (result)


backup :: (JavaObjectClass this_) => this_ -> IO (String)
backup object_ = jmethod object_ "backup" (\() -> (backup_impl (javaCast object_ :: PaymentHelper))) ()

backup_super :: (JavaObjectClass this_) => this_ -> IO (String)
backup_super object_ = (backup_impl (javaCast object_ :: PaymentHelper))

backup_impl :: PaymentHelper -> IO (String)
backup_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to make backup")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "backup()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Backup Successful")
            result <- (AbSqlTableUtil.backupTable ((jio (AbSqlTableUtil.getInstance))) (javaCast (jio (PaymentEntityFactory.getPaymentEntityInstance ((jio (PaymentEntityFactory.getInstance)))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "backup()")
            javaReturn (result)


-- throws LicensingException
update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: PaymentHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: PaymentHelper))

update_impl :: PaymentHelper -> IO (String)
update_impl this = do
        jpure ((jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).nOT_IMPLEMENTED))



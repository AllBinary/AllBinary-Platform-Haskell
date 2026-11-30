{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- To change this license header, choose License Headers in Project Properties. 
-- To change this template file, choose Tools | Templates 
-- and open the template in the editor.  
-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.sql
module AbDatabaseManagement (module AbDatabaseManagement, module AbSqlBean) where

import AbSqlBean hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getHostName, getHostName_super, getHostName_impl, addDbUser_j4, addDbUser_j4_super, addDbUser_j4_impl, addDbUser, addDbUser_j3, addDbUser_j3_super, addDbUser_j3_impl, addDbUser, addDb, addDb_super, addDb_impl, logUtil, commonStrings, sqlCommandLog, gRANT_ALL, dOT_STAR, tO, aT_LOCALHOST, iDENTIFIED_BY, wITH_GRANT_OPTION, fAILED, gET_HOST_NAME, mETHOD_ADD_USER, mETHOD_ADD_USERS, mETHOD_ADD_DB, mETHOD_ADD_DATABASES, mETHOD_ADD_TABLES, uNABLE_TO_CREATE_USER, uNABLE_TO_CREATE_DATABASE, uNABLE_TO_CREATE_TABLES, aDD_TABLES_RESULTS_LABEL, new_1_overload1, init_1_overload1, new_1_overload2, init_1_overload2)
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
import qualified CommonSeps -- same package or java.lang
import qualified SqlStrings -- same package or java.lang
import qualified AbSqlRow -- same package or java.lang
import qualified AbSqlColumn -- same package or java.lang
import qualified AbSqlTable -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified InetAddress -- java.net.InetAddress
import qualified DatabaseConnectionInfoInterface -- org.allbinary.business.init.db.DatabaseConnectionInfoInterface
import qualified DbConnectionInfo -- org.allbinary.business.init.db.DbConnectionInfo
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified AbSqlBean

default (Int, Int64, Double)

data AbDatabaseManagement = AbDatabaseManagement
    { header_ :: JavaHeader
    , base :: AbSqlBean.AbSqlBean
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , sqlCommandLog :: IORef (StringMaker.StringMaker)
    , gRANT_ALL :: IORef (String)
    , dOT_STAR :: IORef (String)
    , tO :: IORef (String)
    , aT_LOCALHOST :: IORef (String)
    , iDENTIFIED_BY :: IORef (String)
    , wITH_GRANT_OPTION :: IORef (String)
    , fAILED :: IORef (String)
    , gET_HOST_NAME :: IORef (String)
    , mETHOD_ADD_USER :: IORef (String)
    , mETHOD_ADD_USERS :: IORef (String)
    , mETHOD_ADD_DB :: IORef (String)
    , mETHOD_ADD_DATABASES :: IORef (String)
    , mETHOD_ADD_TABLES :: IORef (String)
    , uNABLE_TO_CREATE_USER :: IORef (String)
    , uNABLE_TO_CREATE_DATABASE :: IORef (String)
    , uNABLE_TO_CREATE_TABLES :: IORef (String)
    , aDD_TABLES_RESULTS_LABEL :: IORef (String)
    }

instance JavaNull AbDatabaseManagement where
    javaNull = javaNullRecord "AbDatabaseManagement"

instance JavaEquals AbDatabaseManagement where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbDatabaseManagement where
    (==) = jrecordEquals

instance JavaObjectClass AbDatabaseManagement where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.sql.AbDatabaseManagement"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbSqlBean.AbSqlBean) a => JavaFieldOf.JFieldOf n AbDatabaseManagement a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AbDatabaseManagement a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" AbDatabaseManagement a where
    jfieldOf object = object.commonStrings

instance (a ~ (StringMaker.StringMaker)) => JavaFieldOf.JFieldOf "sqlCommandLog" AbDatabaseManagement a where
    jfieldOf object = object.sqlCommandLog

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRANT_ALL" AbDatabaseManagement a where
    jfieldOf object = object.gRANT_ALL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dOT_STAR" AbDatabaseManagement a where
    jfieldOf object = object.dOT_STAR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tO" AbDatabaseManagement a where
    jfieldOf object = object.tO

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aT_LOCALHOST" AbDatabaseManagement a where
    jfieldOf object = object.aT_LOCALHOST

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iDENTIFIED_BY" AbDatabaseManagement a where
    jfieldOf object = object.iDENTIFIED_BY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wITH_GRANT_OPTION" AbDatabaseManagement a where
    jfieldOf object = object.wITH_GRANT_OPTION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fAILED" AbDatabaseManagement a where
    jfieldOf object = object.fAILED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gET_HOST_NAME" AbDatabaseManagement a where
    jfieldOf object = object.gET_HOST_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_ADD_USER" AbDatabaseManagement a where
    jfieldOf object = object.mETHOD_ADD_USER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_ADD_USERS" AbDatabaseManagement a where
    jfieldOf object = object.mETHOD_ADD_USERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_ADD_DB" AbDatabaseManagement a where
    jfieldOf object = object.mETHOD_ADD_DB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_ADD_DATABASES" AbDatabaseManagement a where
    jfieldOf object = object.mETHOD_ADD_DATABASES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETHOD_ADD_TABLES" AbDatabaseManagement a where
    jfieldOf object = object.mETHOD_ADD_TABLES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNABLE_TO_CREATE_USER" AbDatabaseManagement a where
    jfieldOf object = object.uNABLE_TO_CREATE_USER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNABLE_TO_CREATE_DATABASE" AbDatabaseManagement a where
    jfieldOf object = object.uNABLE_TO_CREATE_DATABASE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNABLE_TO_CREATE_TABLES" AbDatabaseManagement a where
    jfieldOf object = object.uNABLE_TO_CREATE_TABLES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDD_TABLES_RESULTS_LABEL" AbDatabaseManagement a where
    jfieldOf object = object.aDD_TABLES_RESULTS_LABEL

newRecord_ :: IO AbDatabaseManagement
newRecord_ = do
    base <- AbSqlBean.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    sqlCommandLog <- newIORef javaNull
    gRANT_ALL <- newIORef ""
    dOT_STAR <- newIORef ""
    tO <- newIORef ""
    aT_LOCALHOST <- newIORef ""
    iDENTIFIED_BY <- newIORef ""
    wITH_GRANT_OPTION <- newIORef ""
    fAILED <- newIORef ""
    gET_HOST_NAME <- newIORef ""
    mETHOD_ADD_USER <- newIORef ""
    mETHOD_ADD_USERS <- newIORef ""
    mETHOD_ADD_DB <- newIORef ""
    mETHOD_ADD_DATABASES <- newIORef ""
    mETHOD_ADD_TABLES <- newIORef ""
    uNABLE_TO_CREATE_USER <- newIORef ""
    uNABLE_TO_CREATE_DATABASE <- newIORef ""
    uNABLE_TO_CREATE_TABLES <- newIORef ""
    aDD_TABLES_RESULTS_LABEL <- newIORef ""
    let this = AbDatabaseManagement header_ base logUtil commonStrings sqlCommandLog gRANT_ALL dOT_STAR tO aT_LOCALHOST iDENTIFIED_BY wITH_GRANT_OPTION fAILED gET_HOST_NAME mETHOD_ADD_USER mETHOD_ADD_USERS mETHOD_ADD_DB mETHOD_ADD_DATABASES mETHOD_ADD_TABLES uNABLE_TO_CREATE_USER uNABLE_TO_CREATE_DATABASE uNABLE_TO_CREATE_TABLES aDD_TABLES_RESULTS_LABEL
    jregisterLevel header_ this
    jregisterMethod header_ "getHostName" (\() -> getHostName_impl this)
    jregisterMethod header_ "addDbUser" (\() -> addDbUser_j4_impl this)
    jregisterMethod header_ "addDbUser_3" (\() -> addDbUser_j3_impl this)
    jregisterMethod header_ "addDb" (\() -> addDb_impl this)
    pure this

initFields_ :: AbDatabaseManagement -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.sqlCommandLog =<< (StringMaker.new_)
    jset this.gRANT_ALL ("GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    jset this.dOT_STAR (".*")
    jset this.tO (" TO ")
    jset this.aT_LOCALHOST ("@localhost")
    jset this.iDENTIFIED_BY (" IDENTIFIED BY '")
    jset this.wITH_GRANT_OPTION ("' WITH GRANT OPTION")
    jset this.fAILED ("Failed")
    jset this.gET_HOST_NAME ("getHostName()")
    jset this.mETHOD_ADD_USER ("addUser()")
    jset this.mETHOD_ADD_USERS ("addUsers()")
    jset this.mETHOD_ADD_DB ("addDb()")
    jset this.mETHOD_ADD_DATABASES ("addDatabases()")
    jset this.mETHOD_ADD_TABLES ("addTables()")
    jset this.uNABLE_TO_CREATE_USER ("Unable to Create User: ")
    jset this.uNABLE_TO_CREATE_DATABASE ("Unable to Create Database: ")
    jset this.uNABLE_TO_CREATE_TABLES ("Unable to Create Tables")
    jset this.aDD_TABLES_RESULTS_LABEL ("Add Table Results: ")
    pure ()

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO AbDatabaseManagement
new_1 a1
    | jisInstanceOf a1 (javaNull :: DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface) = new_1_overload1 (javaCast a1 :: DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface)
    | jisInstanceOf a1 (javaNull :: DbConnectionInfo.DbConnectionInfo) = new_1_overload2 (javaCast a1 :: DbConnectionInfo.DbConnectionInfo)
    | otherwise = new_1_overload2 (javaCast a1 :: DbConnectionInfo.DbConnectionInfo)

init_1 :: (JavaObjectClass o1) => AbDatabaseManagement -> o1 -> IO ()
init_1 this a1
    | jisInstanceOf a1 (javaNull :: DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface) = init_1_overload1 this (javaCast a1 :: DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface)
    | jisInstanceOf a1 (javaNull :: DbConnectionInfo.DbConnectionInfo) = init_1_overload2 this (javaCast a1 :: DbConnectionInfo.DbConnectionInfo)
    | otherwise = init_1_overload2 this (javaCast a1 :: DbConnectionInfo.DbConnectionInfo)


new_1_overload1 :: DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface -> IO AbDatabaseManagement
new_1_overload1 databaseConnectionInfoInterface = do
    this <- newRecord_
    init_1_overload1 this databaseConnectionInfoInterface
    pure this

init_1_overload1 :: AbDatabaseManagement -> DatabaseConnectionInfoInterface.DatabaseConnectionInfoInterface -> IO ()
init_1_overload1 this databaseConnectionInfoInterface = do
        AbSqlBean.init_1 this.base (javaCast databaseConnectionInfoInterface :: DbConnectionInfo.DbConnectionInfo)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()

new_1_overload2 :: DbConnectionInfo.DbConnectionInfo -> IO AbDatabaseManagement
new_1_overload2 connectionInfo = do
    this <- newRecord_
    init_1_overload2 this connectionInfo
    pure this

init_1_overload2 :: AbDatabaseManagement -> DbConnectionInfo.DbConnectionInfo -> IO ()
init_1_overload2 this connectionInfo = do
        AbSqlBean.init_1 this.base (connectionInfo)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getHostName :: (JavaObjectClass this_) => this_ -> IO (String)
getHostName object_ = jmethod object_ "getHostName" (\() -> (getHostName_impl (javaCast object_ :: AbDatabaseManagement))) ()

getHostName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getHostName_super object_ = (getHostName_impl (javaCast object_ :: AbDatabaseManagement))

getHostName_impl :: AbDatabaseManagement -> IO (String)
getHostName_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (this).fAILED) this (jget this.gET_HOST_NAME) e)
            javaReturn ((javaNull :: String))
            ) $ do
            addr <- (InetAddress.getLocalHost)
            javaReturn =<< (InetAddress.getHostName addr)


-- throws Exception
addDbUser_j4 :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> IO (Bool)
addDbUser_j4 object_ a1 a2 a3 a4 = jmethod object_ "addDbUser" (\() -> (addDbUser_j4_impl (javaCast object_ :: AbDatabaseManagement))) () a1 a2 a3 a4

addDbUser_j4_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> String -> IO (Bool)
addDbUser_j4_super object_ a1 a2 a3 a4 = (addDbUser_j4_impl (javaCast object_ :: AbDatabaseManagement)) a1 a2 a3 a4

addDbUser_j4_impl :: AbDatabaseManagement -> String -> String -> String -> String -> IO (Bool)
addDbUser_j4_impl this hostName db userName password = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).gRANT_ALL))
        Control.Monad.void (StringMaker.append stringBuffer db)
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).dOT_STAR))
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).tO))
        Control.Monad.void (StringMaker.append stringBuffer userName)
        Control.Monad.void (StringMaker.append stringBuffer hostName)
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).iDENTIFIED_BY))
        Control.Monad.void (StringMaker.append stringBuffer password)
        Control.Monad.void (StringMaker.append stringBuffer (jget (this).wITH_GRANT_OPTION))
        sqlStatement <- (StringMaker.toString stringBuffer)
        Control.Monad.void (StringMaker.append ((jget (this).sqlCommandLog)) sqlStatement)
        Control.Monad.void (StringMaker.append ((jget (this).sqlCommandLog)) (jget ((jget (this).base.base.base.base.base.commonSeps)).nEW_LINE))
        Control.Monad.void (AbSqlBean.executeSQLStatement_super this.base sqlStatement)
        jpure (True)


addDbUser_j3 :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Bool)
addDbUser_j3 object_ a1 a2 a3 = jmethod object_ "addDbUser_3" (\() -> (addDbUser_j3_impl (javaCast object_ :: AbDatabaseManagement))) () a1 a2 a3

addDbUser_j3_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Bool)
addDbUser_j3_super object_ a1 a2 a3 = (addDbUser_j3_impl (javaCast object_ :: AbDatabaseManagement)) a1 a2 a3

addDbUser_j3_impl :: AbDatabaseManagement -> String -> String -> String -> IO (Bool)
addDbUser_j3_impl this db userName password = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).uNABLE_TO_CREATE_USER) ++ userName) this (jget (this).mETHOD_ADD_USER) e)
            javaReturn (False :: Bool)
            ) $ do
            Control.Monad.void (AbDatabaseManagement.addDbUser_j4 this (jget (this).aT_LOCALHOST) db userName password)
            hostName <- (AbDatabaseManagement.getHostName this)
            when (hostName /= javaNull) $ do
                Control.Monad.void (AbDatabaseManagement.addDbUser_j4 this hostName db userName password)
            javaReturn (True :: Bool)

-- The Java overloads of addDbUser by their parameter count
class JArity_AbDatabaseManagement_addDbUser f_ where
    addDbUser :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (String), a4 ~ (String), r_ ~ (Bool)) => JArity_AbDatabaseManagement_addDbUser (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    addDbUser = addDbUser_j4
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (String), a3 ~ (String), r_ ~ (Bool)) => JArity_AbDatabaseManagement_addDbUser (this_ -> a1 -> a2 -> a3 -> IO r_) where
    addDbUser = addDbUser_j3


addDb :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
addDb object_ a1 = jmethod object_ "addDb" (\() -> (addDb_impl (javaCast object_ :: AbDatabaseManagement))) () a1

addDb_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
addDb_super object_ a1 = (addDb_impl (javaCast object_ :: AbDatabaseManagement)) a1

addDb_impl :: AbDatabaseManagement -> String -> IO (Bool)
addDb_impl this db = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (this).uNABLE_TO_CREATE_DATABASE) ++ db) this (jget (this).mETHOD_ADD_DB) e)
            javaReturn (False)
            ) $ do
            sqlStatement <- jpure (((jget ((jget (this).base.base.base.base.base.sqlStrings)).cREATE_DATABASE) ++ db))
            Control.Monad.void (StringMaker.append ((jget (this).sqlCommandLog)) sqlStatement)
            Control.Monad.void (StringMaker.append ((jget (this).sqlCommandLog)) (jget ((jget (this).base.base.base.base.base.commonSeps)).nEW_LINE))
            Control.Monad.void (AbSqlBean.executeSQLStatement_super this.base sqlStatement)
            javaReturn (True)



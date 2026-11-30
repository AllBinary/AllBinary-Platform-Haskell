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
-- package org.allbinary.business.installer
module InitializerData where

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
import qualified StringMaker -- org.allbinary.logic.string.StringMaker

default (Int, Int64, Double)

data InitializerData = InitializerData
    { header_ :: JavaHeader
    , dBUSER :: IORef (String)
    , dBPASSWORD :: IORef (String)
    , aDMINJDBCDRIVER :: IORef (String)
    , aDMINSCHEMA :: IORef (String)
    , aDMINSERVER :: IORef (String)
    , aDMINPORT :: IORef (String)
    , cUSTOMERJDBCDRIVER :: IORef (String)
    , cUSTOMERNAME :: IORef (String)
    , cUSTOMERUSERNAME :: IORef (String)
    , cUSTOMERPASSWORD :: IORef (String)
    , cUSTOMERSCHEMA :: IORef (String)
    , cUSTOMERSERVER :: IORef (String)
    , cUSTOMERPORT :: IORef (String)
    , hISTORYJDBCDRIVER :: IORef (String)
    , hISTORYNAME :: IORef (String)
    , hISTORYUSERNAME :: IORef (String)
    , hISTORYPASSWORD :: IORef (String)
    , hISTORYSCHEMA :: IORef (String)
    , hISTORYSERVER :: IORef (String)
    , hISTORYPORT :: IORef (String)
    , lOGJDBCDRIVER :: IORef (String)
    , lOGNAME :: IORef (String)
    , lOGUSERNAME :: IORef (String)
    , lOGPASSWORD :: IORef (String)
    , lOGSCHEMA :: IORef (String)
    , lOGSERVER :: IORef (String)
    , lOGPORT :: IORef (String)
    , iNVENTORYJDBCDRIVER :: IORef (String)
    , iNVENTORYNAME :: IORef (String)
    , iNVENTORYUSERNAME :: IORef (String)
    , iNVENTORYPASSWORD :: IORef (String)
    , iNVENTORYSCHEMA :: IORef (String)
    , iNVENTORYSERVER :: IORef (String)
    , iNVENTORYPORT :: IORef (String)
    , sTATICPAGESJDBCDRIVER :: IORef (String)
    , sTATICPAGESNAME :: IORef (String)
    , sTATICPAGESUSERNAME :: IORef (String)
    , sTATICPAGESPASSWORD :: IORef (String)
    , sTATICPAGESSCHEMA :: IORef (String)
    , sTATICPAGESSERVER :: IORef (String)
    , sTATICPAGESPORT :: IORef (String)
    }

instance JavaNull InitializerData where
    javaNull = javaNullRecord "InitializerData"

instance JavaEquals InitializerData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InitializerData where
    (==) = jrecordEquals

instance JavaObjectClass InitializerData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.installer.InitializerData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dBUSER" InitializerData a where
    jfieldOf object = object.dBUSER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dBPASSWORD" InitializerData a where
    jfieldOf object = object.dBPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDMINJDBCDRIVER" InitializerData a where
    jfieldOf object = object.aDMINJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDMINSCHEMA" InitializerData a where
    jfieldOf object = object.aDMINSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDMINSERVER" InitializerData a where
    jfieldOf object = object.aDMINSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDMINPORT" InitializerData a where
    jfieldOf object = object.aDMINPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERJDBCDRIVER" InitializerData a where
    jfieldOf object = object.cUSTOMERJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERNAME" InitializerData a where
    jfieldOf object = object.cUSTOMERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERUSERNAME" InitializerData a where
    jfieldOf object = object.cUSTOMERUSERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERPASSWORD" InitializerData a where
    jfieldOf object = object.cUSTOMERPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERSCHEMA" InitializerData a where
    jfieldOf object = object.cUSTOMERSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERSERVER" InitializerData a where
    jfieldOf object = object.cUSTOMERSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOMERPORT" InitializerData a where
    jfieldOf object = object.cUSTOMERPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYJDBCDRIVER" InitializerData a where
    jfieldOf object = object.hISTORYJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYNAME" InitializerData a where
    jfieldOf object = object.hISTORYNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYUSERNAME" InitializerData a where
    jfieldOf object = object.hISTORYUSERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYPASSWORD" InitializerData a where
    jfieldOf object = object.hISTORYPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYSCHEMA" InitializerData a where
    jfieldOf object = object.hISTORYSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYSERVER" InitializerData a where
    jfieldOf object = object.hISTORYSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hISTORYPORT" InitializerData a where
    jfieldOf object = object.hISTORYPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGJDBCDRIVER" InitializerData a where
    jfieldOf object = object.lOGJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGNAME" InitializerData a where
    jfieldOf object = object.lOGNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGUSERNAME" InitializerData a where
    jfieldOf object = object.lOGUSERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGPASSWORD" InitializerData a where
    jfieldOf object = object.lOGPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGSCHEMA" InitializerData a where
    jfieldOf object = object.lOGSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGSERVER" InitializerData a where
    jfieldOf object = object.lOGSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOGPORT" InitializerData a where
    jfieldOf object = object.lOGPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYJDBCDRIVER" InitializerData a where
    jfieldOf object = object.iNVENTORYJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYNAME" InitializerData a where
    jfieldOf object = object.iNVENTORYNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYUSERNAME" InitializerData a where
    jfieldOf object = object.iNVENTORYUSERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYPASSWORD" InitializerData a where
    jfieldOf object = object.iNVENTORYPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYSCHEMA" InitializerData a where
    jfieldOf object = object.iNVENTORYSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYSERVER" InitializerData a where
    jfieldOf object = object.iNVENTORYSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNVENTORYPORT" InitializerData a where
    jfieldOf object = object.iNVENTORYPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESJDBCDRIVER" InitializerData a where
    jfieldOf object = object.sTATICPAGESJDBCDRIVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESNAME" InitializerData a where
    jfieldOf object = object.sTATICPAGESNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESUSERNAME" InitializerData a where
    jfieldOf object = object.sTATICPAGESUSERNAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESPASSWORD" InitializerData a where
    jfieldOf object = object.sTATICPAGESPASSWORD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESSCHEMA" InitializerData a where
    jfieldOf object = object.sTATICPAGESSCHEMA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESSERVER" InitializerData a where
    jfieldOf object = object.sTATICPAGESSERVER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTATICPAGESPORT" InitializerData a where
    jfieldOf object = object.sTATICPAGESPORT

instance_ :: InitializerData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO InitializerData
newRecord_ = do
    header_ <- newJavaHeader
    dBUSER <- newIORef ""
    dBPASSWORD <- newIORef ""
    aDMINJDBCDRIVER <- newIORef ""
    aDMINSCHEMA <- newIORef ""
    aDMINSERVER <- newIORef ""
    aDMINPORT <- newIORef ""
    cUSTOMERJDBCDRIVER <- newIORef ""
    cUSTOMERNAME <- newIORef ""
    cUSTOMERUSERNAME <- newIORef ""
    cUSTOMERPASSWORD <- newIORef ""
    cUSTOMERSCHEMA <- newIORef ""
    cUSTOMERSERVER <- newIORef ""
    cUSTOMERPORT <- newIORef ""
    hISTORYJDBCDRIVER <- newIORef ""
    hISTORYNAME <- newIORef ""
    hISTORYUSERNAME <- newIORef ""
    hISTORYPASSWORD <- newIORef ""
    hISTORYSCHEMA <- newIORef ""
    hISTORYSERVER <- newIORef ""
    hISTORYPORT <- newIORef ""
    lOGJDBCDRIVER <- newIORef ""
    lOGNAME <- newIORef ""
    lOGUSERNAME <- newIORef ""
    lOGPASSWORD <- newIORef ""
    lOGSCHEMA <- newIORef ""
    lOGSERVER <- newIORef ""
    lOGPORT <- newIORef ""
    iNVENTORYJDBCDRIVER <- newIORef ""
    iNVENTORYNAME <- newIORef ""
    iNVENTORYUSERNAME <- newIORef ""
    iNVENTORYPASSWORD <- newIORef ""
    iNVENTORYSCHEMA <- newIORef ""
    iNVENTORYSERVER <- newIORef ""
    iNVENTORYPORT <- newIORef ""
    sTATICPAGESJDBCDRIVER <- newIORef ""
    sTATICPAGESNAME <- newIORef ""
    sTATICPAGESUSERNAME <- newIORef ""
    sTATICPAGESPASSWORD <- newIORef ""
    sTATICPAGESSCHEMA <- newIORef ""
    sTATICPAGESSERVER <- newIORef ""
    sTATICPAGESPORT <- newIORef ""
    let this = InitializerData header_ dBUSER dBPASSWORD aDMINJDBCDRIVER aDMINSCHEMA aDMINSERVER aDMINPORT cUSTOMERJDBCDRIVER cUSTOMERNAME cUSTOMERUSERNAME cUSTOMERPASSWORD cUSTOMERSCHEMA cUSTOMERSERVER cUSTOMERPORT hISTORYJDBCDRIVER hISTORYNAME hISTORYUSERNAME hISTORYPASSWORD hISTORYSCHEMA hISTORYSERVER hISTORYPORT lOGJDBCDRIVER lOGNAME lOGUSERNAME lOGPASSWORD lOGSCHEMA lOGSERVER lOGPORT iNVENTORYJDBCDRIVER iNVENTORYNAME iNVENTORYUSERNAME iNVENTORYPASSWORD iNVENTORYSCHEMA iNVENTORYSERVER iNVENTORYPORT sTATICPAGESJDBCDRIVER sTATICPAGESNAME sTATICPAGESUSERNAME sTATICPAGESPASSWORD sTATICPAGESSCHEMA sTATICPAGESSERVER sTATICPAGESPORT
    jregisterLevel header_ this
    jregisterMethod header_ "getJdbcDriverSolutionInfo" (\() -> getJdbcDriverSolutionInfo_impl this)
    pure this

initFields_ :: InitializerData -> IO ()
initFields_ this = do
    jset this.dBUSER ("DBUSER")
    jset this.dBPASSWORD ("DBPASSWORD")
    jset this.aDMINJDBCDRIVER ("ADMIN_JDBCDRIVER")
    jset this.aDMINSCHEMA ("ADMINSCHEMA")
    jset this.aDMINSERVER ("ADMINSERVER")
    jset this.aDMINPORT ("ADMINPORT")
    jset this.cUSTOMERJDBCDRIVER ("CUSTOMER_JDBCDRIVER")
    jset this.cUSTOMERNAME ("CUSTOMERNAME")
    jset this.cUSTOMERUSERNAME ("CUSTOMERUSERNAME")
    jset this.cUSTOMERPASSWORD ("CUSTOMERPASSWORD")
    jset this.cUSTOMERSCHEMA ("CUSTOMERSCHEMA")
    jset this.cUSTOMERSERVER ("CUSTOMERSERVER")
    jset this.cUSTOMERPORT ("CUSTOMERPORT")
    jset this.hISTORYJDBCDRIVER ("HISTORY_JDBCDRIVER")
    jset this.hISTORYNAME ("HISTORYNAME")
    jset this.hISTORYUSERNAME ("HISTORYUSERNAME")
    jset this.hISTORYPASSWORD ("HISTORYPASSWORD")
    jset this.hISTORYSCHEMA ("HISTORYSCHEMA")
    jset this.hISTORYSERVER ("HISTORYSERVER")
    jset this.hISTORYPORT ("HISTORYPORT")
    jset this.lOGJDBCDRIVER ("LOG_JDBCDRIVER")
    jset this.lOGNAME ("LOGNAME")
    jset this.lOGUSERNAME ("LOGUSERNAME")
    jset this.lOGPASSWORD ("LOGPASSWORD")
    jset this.lOGSCHEMA ("LOGSCHEMA")
    jset this.lOGSERVER ("LOGSERVER")
    jset this.lOGPORT ("LOGPORT")
    jset this.iNVENTORYJDBCDRIVER ("INVENTORY_JDBCDRIVER")
    jset this.iNVENTORYNAME ("INVENTORYNAME")
    jset this.iNVENTORYUSERNAME ("INVENTORYUSERNAME")
    jset this.iNVENTORYPASSWORD ("INVENTORYPASSWORD")
    jset this.iNVENTORYSCHEMA ("INVENTORYSCHEMA")
    jset this.iNVENTORYSERVER ("INVENTORYSERVER")
    jset this.iNVENTORYPORT ("INVENTORYPORT")
    jset this.sTATICPAGESJDBCDRIVER ("STATICPAGES_JDBCDRIVER")
    jset this.sTATICPAGESNAME ("STATICPAGESNAME")
    jset this.sTATICPAGESUSERNAME ("STATICPAGESUSERNAME")
    jset this.sTATICPAGESPASSWORD ("STATICPAGESPASSWORD")
    jset this.sTATICPAGESSCHEMA ("STATICPAGESSCHEMA")
    jset this.sTATICPAGESSERVER ("STATICPAGESSERVER")
    jset this.sTATICPAGESPORT ("STATICPAGESPORT")
    pure ()

new_ :: IO InitializerData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: InitializerData -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (InitializerData)
getInstance = do
        jpure (InitializerData.instance_)


getJdbcDriverSolutionInfo :: (JavaObjectClass this_) => this_ -> IO (String)
getJdbcDriverSolutionInfo object_ = jmethod object_ "getJdbcDriverSolutionInfo" (\() -> (getJdbcDriverSolutionInfo_impl (javaCast object_ :: InitializerData))) ()

getJdbcDriverSolutionInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
getJdbcDriverSolutionInfo_super object_ = (getJdbcDriverSolutionInfo_impl (javaCast object_ :: InitializerData))

getJdbcDriverSolutionInfo_impl :: InitializerData -> IO (String)
getJdbcDriverSolutionInfo_impl this = do
        stringBuffer <- (StringMaker.new_)
        Control.Monad.void (StringMaker.append stringBuffer "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        Control.Monad.void (StringMaker.append stringBuffer "1. A JDBC driver you specified is not in your classpath.<br/>")
        Control.Monad.void (StringMaker.append stringBuffer "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        Control.Monad.void (StringMaker.append stringBuffer "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        Control.Monad.void (StringMaker.append stringBuffer "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        Control.Monad.void (StringMaker.append stringBuffer "2. The JDBC driver you specified does not exit.<br/>")
        Control.Monad.void (StringMaker.append stringBuffer "Solution: Get a JDBC driver. <br/>")
        Control.Monad.void (StringMaker.append stringBuffer "3. The JDBC driver you specified is not valid.<br/>")
        Control.Monad.void (StringMaker.append stringBuffer "Solution: Use a valid JDBC driver.<p/>")
        (StringMaker.toString stringBuffer)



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
-- package org.allbinary.logic.system.security.licensing.registration
module XmlRpcRemoteLicenseRegistrationClient (module XmlRpcRemoteLicenseRegistrationClient, module XmlRpcAbeClient) where

import XmlRpcAbeClient hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, get, get_super, get_impl, logUtil, pAGE)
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
import qualified Any -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified IOException -- java.io.IOException
import qualified XmlRpcClient -- org.apache.xmlrpc.XmlRpcClient
import qualified XmlRpcException -- org.apache.xmlrpc.XmlRpcException
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CryptInterface -- org.allbinary.init.crypt.jcehelper.CryptInterface
import qualified CommonLabels -- org.allbinary.string.CommonLabels
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified XmlRpcAbeClient -- org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
import qualified ExceptionUtil -- org.allbinary.logic.java.exception.ExceptionUtil
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified ABHashtable -- org.allbinary.util.ABHashtable

default (Int, Int64, Double)

data XmlRpcRemoteLicenseRegistrationClient = XmlRpcRemoteLicenseRegistrationClient
    { header_ :: JavaHeader
    , base :: XmlRpcAbeClient.XmlRpcAbeClient
    , logUtil :: IORef (LogUtil.LogUtil)
    , pAGE :: IORef (String)
    }

instance JavaNull XmlRpcRemoteLicenseRegistrationClient where
    javaNull = javaNullRecord "XmlRpcRemoteLicenseRegistrationClient"

instance JavaEquals XmlRpcRemoteLicenseRegistrationClient where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq XmlRpcRemoteLicenseRegistrationClient where
    (==) = jrecordEquals

instance JavaObjectClass XmlRpcRemoteLicenseRegistrationClient where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (XmlRpcAbeClient.XmlRpcAbeClient) a => JavaFieldOf.JFieldOf n XmlRpcRemoteLicenseRegistrationClient a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" XmlRpcRemoteLicenseRegistrationClient a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAGE" XmlRpcRemoteLicenseRegistrationClient a where
    jfieldOf object = object.pAGE

newRecord_ :: IO XmlRpcRemoteLicenseRegistrationClient
newRecord_ = do
    base <- XmlRpcAbeClient.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    pAGE <- newIORef ""
    let this = XmlRpcRemoteLicenseRegistrationClient header_ base logUtil pAGE
    jregisterLevel header_ this
    jregisterMethod header_ "get_2" (\() -> get_impl this)
    pure this

initFields_ :: XmlRpcRemoteLicenseRegistrationClient -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.pAGE ("licenseregistrationserverssl.php")
    pure ()

new_1 :: AbeClientInformationInterface.AbeClientInformationInterface -> IO XmlRpcRemoteLicenseRegistrationClient
new_1 clientInfo = do
    this <- newRecord_
    init_1 this clientInfo
    pure this

init_1 :: XmlRpcRemoteLicenseRegistrationClient -> AbeClientInformationInterface.AbeClientInformationInterface -> IO ()
init_1 this clientInfo = do
        XmlRpcAbeClient.init_2 this.base (clientInfo) ("LicenseRegistrationServer.process")
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (XmlRpcAbeClient.setServer this 0)
        pure ()


-- throws Exception
get :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> CryptInterface.CryptInterface -> IO (Any.Any)
get object_ a1 a2 = jmethod object_ "get_2" (\() -> (get_impl (javaCast object_ :: XmlRpcRemoteLicenseRegistrationClient))) () (jtoObject a1) a2

get_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> CryptInterface.CryptInterface -> IO (Any.Any)
get_super object_ a1 a2 = (get_impl (javaCast object_ :: XmlRpcRemoteLicenseRegistrationClient)) (jtoObject a1) a2

get_impl :: XmlRpcRemoteLicenseRegistrationClient -> JavaObject -> CryptInterface.CryptInterface -> IO (Any.Any)
get_impl this anyTypeObject_ cryptInterface = do
    let anyType = jtoObject anyTypeObject_
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (JavaFieldOf.jfieldOf @"tRYING_OTHER_SERVERS" this)) ++ (jio (ExceptionUtil.getStackTrace ((jio (ExceptionUtil.getInstance))) (javaCast e)))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET))
            if (Prelude.not (Data.List.isPrefixOf (jget (JavaFieldOf.jfieldOf @"hOST_NOT_RESOLVED" this)) (Control.Exception.displayException e))) then do
                javaReturn =<< (fmap jtoObject (XmlRpcAbeClient.tryAnother this anyType))
            else do
                javaThrow ((JavaException "Exception" (jget (JavaFieldOf.jfieldOf @"hOST_NOT_RESOLVED_MSG" this))))
            ) $ do
            server <- (AbeClientInformationInterface.getLicenseServer ((jio (XmlRpcAbeClient.getClientInfo this))) (jio (XmlRpcAbeClient.getServer this)))
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget (JavaFieldOf.jfieldOf @"tRYING" this)))
            Control.Monad.void (StringMaker.appendint stringBuffer (jio (XmlRpcAbeClient.getServer this)))
            Control.Monad.void (StringMaker.append stringBuffer (jget (JavaFieldOf.jfieldOf @"sEP" this)))
            Control.Monad.void (StringMaker.append stringBuffer server)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget ((jio (CommonLabels.getInstance))).sTART_LABEL) ++ (jio (StringMaker.toString stringBuffer))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET))
            param <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            serverUrl <- newIORef =<< (AbeClientInformationInterface.getLicenseServer ((jio (XmlRpcAbeClient.getClientInfo this))) (jio (XmlRpcAbeClient.getServer this)))
            index <- jpure ((jstringLastIndexOf (jget serverUrl) "/"))
            jset serverUrl (((Prelude.take (((index + 1)) - (0)) (Prelude.drop (0) (jget serverUrl))) ++ (jget (this).pAGE)))
            xmlRpcClient <- (XmlRpcClient.new_1 (jget serverUrl))
            Control.Monad.void (XmlRpcAbeClient.setClient this xmlRpcClient)
            Control.Monad.void (XmlRpcClient.setBasicAuthentication xmlRpcClient (jget ((jio (StringUtil.getInstance))).eMPTY_STRING) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            hashtable <- jpure ((javaCast anyType :: ABHashtable.ABHashtable))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (JavaFieldOf.jfieldOf @"cLIENT_INFO" this)) ++ (jio (ABHashtable.toString hashtable))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET))
            Control.Monad.void (BasicArrayList.add param hashtable)
            result <- (XmlRpcClient.executeWithCrypt xmlRpcClient (jio (XmlRpcAbeClient.getRemoteMethod this)) param cryptInterface)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ((jget (JavaFieldOf.jfieldOf @"rESULT" this)) ++ (jio (Any.toString result))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET))
            jset XmlRpcAbeClient.isOnline (True)
            javaReturn ((jtoObject result))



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
-- package org.allbinary.game.score.remote
module XmlRpcRemoteHighScoresClient (module XmlRpcRemoteHighScoresClient, module XmlRpcAbeClient) where

import XmlRpcAbeClient hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, get, get_super, get_impl, logUtil, page)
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
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified CryptInterface -- org.allbinary.init.crypt.jcehelper.CryptInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified XmlRpcAbeClient -- org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
import qualified ExceptionUtil -- org.allbinary.logic.java.exception.ExceptionUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified XmlRpcClient -- org.apache.xmlrpc.XmlRpcClient
import qualified XmlRpcException -- org.apache.xmlrpc.XmlRpcException

default (Int, Int64, Double)

data XmlRpcRemoteHighScoresClient = XmlRpcRemoteHighScoresClient
    { header_ :: JavaHeader
    , base :: XmlRpcAbeClient.XmlRpcAbeClient
    , logUtil :: IORef (LogUtil.LogUtil)
    , page :: IORef (String)
    }

instance JavaNull XmlRpcRemoteHighScoresClient where
    javaNull = javaNullRecord "XmlRpcRemoteHighScoresClient"

instance JavaEquals XmlRpcRemoteHighScoresClient where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq XmlRpcRemoteHighScoresClient where
    (==) = jrecordEquals

instance JavaObjectClass XmlRpcRemoteHighScoresClient where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (XmlRpcAbeClient.XmlRpcAbeClient) a => JavaFieldOf.JFieldOf n XmlRpcRemoteHighScoresClient a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" XmlRpcRemoteHighScoresClient a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "page" XmlRpcRemoteHighScoresClient a where
    jfieldOf object = object.page

newRecord_ :: IO XmlRpcRemoteHighScoresClient
newRecord_ = do
    base <- XmlRpcAbeClient.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    page <- newIORef ""
    let this = XmlRpcRemoteHighScoresClient header_ base logUtil page
    jregisterLevel header_ this
    jregisterMethod header_ "get_2" (\() -> get_impl this)
    pure this

initFields_ :: XmlRpcRemoteHighScoresClient -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_3 :: AbeClientInformationInterface.AbeClientInformationInterface -> String -> String -> IO XmlRpcRemoteHighScoresClient
new_3 clientInfo page remoteMethod = do
    this <- newRecord_
    init_3 this clientInfo page remoteMethod
    pure this

init_3 :: XmlRpcRemoteHighScoresClient -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> String -> IO ()
init_3 this clientInfo page remoteMethod = do
        XmlRpcAbeClient.init_2 this.base (clientInfo) (remoteMethod)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).page (page)
        Control.Monad.void (XmlRpcAbeClient.setServer this 0)
        pure ()


-- throws Exception
get :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> CryptInterface.CryptInterface -> IO (Any.Any)
get object_ a1 a2 = jmethod object_ "get_2" (\() -> (get_impl (javaCast object_ :: XmlRpcRemoteHighScoresClient))) () (jtoObject a1) a2

get_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> CryptInterface.CryptInterface -> IO (Any.Any)
get_super object_ a1 a2 = (get_impl (javaCast object_ :: XmlRpcRemoteHighScoresClient)) (jtoObject a1) a2

get_impl :: XmlRpcRemoteHighScoresClient -> JavaObject -> CryptInterface.CryptInterface -> IO (Any.Any)
get_impl this anyTypeObject_ cryptInterface = do
    let anyType = jtoObject anyTypeObject_
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((jget (JavaFieldOf.jfieldOf @"tRYING_OTHER_SERVERS" this)) ++ (jio (ExceptionUtil.getStackTrace ((jio (ExceptionUtil.getInstance))) (javaCast e)))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET) e)
            if (Prelude.not (Data.List.isPrefixOf (jget (JavaFieldOf.jfieldOf @"hOST_NOT_RESOLVED" this)) (Control.Exception.displayException e))) then do
                javaReturn =<< (fmap jtoObject (XmlRpcAbeClient.tryAnother this anyType))
            else do
                javaThrow ((JavaException "Exception" (jget (JavaFieldOf.jfieldOf @"hOST_NOT_RESOLVED_MSG" this))))
            ) $ do
            param <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            serverUrl <- newIORef =<< (AbeClientInformationInterface.getLicenseServer ((jio (XmlRpcAbeClient.getClientInfo this))) (jio (XmlRpcAbeClient.getServer this)))
            index <- jpure ((jstringLastIndexOf (jget serverUrl) '/'))
            jset serverUrl (((Prelude.take (((index + 1)) - (0)) (Prelude.drop (0) (jget serverUrl))) ++ (jget (this).page)))
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jget (JavaFieldOf.jfieldOf @"tRYING" this)))
            Control.Monad.void (StringMaker.appendint stringBuffer (jio (XmlRpcAbeClient.getServer this)))
            Control.Monad.void (StringMaker.append stringBuffer (jget (JavaFieldOf.jfieldOf @"sEP" this)))
            Control.Monad.void (StringMaker.append stringBuffer (jget serverUrl))
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).gET))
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



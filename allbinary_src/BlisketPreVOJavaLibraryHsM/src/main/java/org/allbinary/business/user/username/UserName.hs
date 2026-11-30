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
-- package org.allbinary.business.user.username
module UserName where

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
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified UserData -- org.allbinary.business.user.UserData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BooleanFactory -- org.allbinary.logic.java.bool.BooleanFactory
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data UserName = UserName
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , userName :: IORef (String)
    }

instance JavaNull UserName where
    javaNull = javaNullRecord "UserName"

instance JavaEquals UserName where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserName where
    (==) = jrecordEquals

instance JavaObjectClass UserName where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.user.username.UserName"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" UserName a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "userName" UserName a where
    jfieldOf object = object.userName

instance_ :: UserName
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO UserName
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    userName <- newIORef ""
    let this = UserName header_ logUtil userName
    jregisterLevel header_ this
    jregisterMethod header_ "isValid" (\() -> isValid_j0_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "isValid_1" (\() -> isValid_j1_impl this)
    pure this

initFields_ :: UserName -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance :: IO (UserName)
getInstance = do
        jpure (UserName.instance_)

new_ :: IO UserName
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: UserName -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()

new_1 :: HashMap.HashMap -> IO UserName
new_1 hashMap = do
    this <- newRecord_
    init_1 this hashMap
    pure this

init_1 :: UserName -> HashMap.HashMap -> IO ()
init_1 this hashMap = do
        initFields_ this
        jset (this).userName ((javaCast (jio (HashMap.get hashMap (UserData.uSERNAME))) :: String))
        pure ()


isValid_j0 :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_j0 object_ = jmethod object_ "isValid" (\() -> (isValid_j0_impl (javaCast object_ :: UserName))) ()

isValid_j0_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_j0_super object_ = (isValid_j0_impl (javaCast object_ :: UserName))

isValid_j0_impl :: UserName -> IO (Bool)
isValid_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to validate form" this "isUserNameValid()" e)
            javaReturn (False)
            ) $ do
            javaReturn =<< (UserName.isValid_j1 this (jget (this).userName))


get :: (JavaObjectClass this_) => this_ -> IO (String)
get object_ = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: UserName))) ()

get_super :: (JavaObjectClass this_) => this_ -> IO (String)
get_super object_ = (get_impl (javaCast object_ :: UserName))

get_impl :: UserName -> IO (String)
get_impl this = do
        jpure ((jget (this).userName))


isValid_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isValid_j1 object_ a1 = jmethod object_ "isValid_1" (\() -> (isValid_j1_impl (javaCast object_ :: UserName))) () a1

isValid_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isValid_j1_super object_ a1 = (isValid_j1_impl (javaCast object_ :: UserName)) a1

isValid_j1_impl :: UserName -> String -> IO (Bool)
isValid_j1_impl this aUserName = do
    javaCatchReturn $ do
        commonStrings <- (CommonStrings.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Failed to validate form" this (jget (commonStrings).iS_VALID) e)
            javaReturn (False)
            ) $ do
            booleanFactory <- (BooleanFactory.getInstance)
            valid <- newIORef =<< jpure ((jget (booleanFactory).tRUE))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vALIDATION))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("UserName: " ++ aUserName) this (jget (commonStrings).iS_VALID))
            when (Prelude.not (jio (StringValidationUtil.isValidRequired ((jio (StringValidationUtil.getInstance))) aUserName 5 (jget UserData.mAXLEN)))) $ do
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vALIDATION))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "UserName is invalid" this (jget (commonStrings).iS_VALID))
                jset valid ((jget (booleanFactory).fALSE))
            javaReturn ((jget valid))

-- The Java overloads of isValid by their parameter count
class JArity_UserName_isValid f_ where
    isValid :: f_
instance (JavaObjectClass this_, r_ ~ (Bool)) => JArity_UserName_isValid (this_ -> IO r_) where
    isValid = isValid_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Bool)) => JArity_UserName_isValid (this_ -> a1 -> IO r_) where
    isValid = isValid_j1


getValidationInfo :: String -> IO (String)
getValidationInfo aUserName = do
    javaCatchReturn $ do
        when (Prelude.not (jio (StringValidationUtil.isValidRequired ((jio (StringValidationUtil.getInstance))) aUserName 5 (jget UserData.mAXLEN)))) $ do
            javaReturn ("Please enter a User Name with more than 5 characters.<br/>")
        jpure ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))



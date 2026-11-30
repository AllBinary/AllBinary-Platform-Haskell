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
-- package org.allbinary.logic.communication.smtp.configuration.user.event
module UserEmailEventConfigurationMapping where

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
import qualified UserEmailEventConfigurationInterface -- same package or java.lang
import qualified UserEmailEventConfigurationData -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TableMappingInterface -- org.allbinary.data.tables.TableMappingInterface
import qualified StdUtil -- org.allbinary.logic.StdUtil

default (Int, Int64, Double)

-- implements TableMappingInterface
data UserEmailEventConfigurationMapping = UserEmailEventConfigurationMapping
    { header_ :: JavaHeader
    , userEmailEventConfigurationInterface :: IORef (UserEmailEventConfigurationInterface.UserEmailEventConfigurationInterface)
    }

instance JavaNull UserEmailEventConfigurationMapping where
    javaNull = javaNullRecord "UserEmailEventConfigurationMapping"

instance JavaEquals UserEmailEventConfigurationMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserEmailEventConfigurationMapping where
    (==) = jrecordEquals

instance JavaObjectClass UserEmailEventConfigurationMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping"

instance (a ~ (UserEmailEventConfigurationInterface.UserEmailEventConfigurationInterface)) => JavaFieldOf.JFieldOf "userEmailEventConfigurationInterface" UserEmailEventConfigurationMapping a where
    jfieldOf object = object.userEmailEventConfigurationInterface

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO UserEmailEventConfigurationMapping
newRecord_ = do
    header_ <- newJavaHeader
    userEmailEventConfigurationInterface <- newIORef javaNull
    let this = UserEmailEventConfigurationMapping header_ userEmailEventConfigurationInterface
    jregisterLevel header_ this
    TableMappingInterface.registerInterface_ header_
    jregisterMethod header_ "toHashMap" (\() -> toHashMap_impl this)
    jregisterMethod header_ "getKey" (\() -> getKey_impl this)
    jregisterMethod header_ "toVector" (\() -> toVector_impl this)
    pure this

initFields_ :: UserEmailEventConfigurationMapping -> IO ()
initFields_ this = do
    pure ()

new_1 :: UserEmailEventConfigurationInterface.UserEmailEventConfigurationInterface -> IO UserEmailEventConfigurationMapping
new_1 userEmailEventConfigurationInterface = do
    this <- newRecord_
    init_1 this userEmailEventConfigurationInterface
    pure this

init_1 :: UserEmailEventConfigurationMapping -> UserEmailEventConfigurationInterface.UserEmailEventConfigurationInterface -> IO ()
init_1 this userEmailEventConfigurationInterface = do
        initFields_ this
        jset (this).userEmailEventConfigurationInterface (userEmailEventConfigurationInterface)
        pure ()


toHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap object_ = jmethod object_ "toHashMap" (\() -> (toHashMap_impl (javaCast object_ :: UserEmailEventConfigurationMapping))) ()

toHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap_super object_ = (toHashMap_impl (javaCast object_ :: UserEmailEventConfigurationMapping))

toHashMap_impl :: UserEmailEventConfigurationMapping -> IO (HashMap.HashMap)
toHashMap_impl this = do
        hashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        Control.Monad.void (HashMap.put hashMap (UserEmailEventConfigurationData.nAME) (jio (UserEmailEventConfigurationInterface.getName ((jget (this).userEmailEventConfigurationInterface)))))
        Control.Monad.void (HashMap.put hashMap (UserEmailEventConfigurationData.lISTENER_CLASSPATH) (jio (UserEmailEventConfigurationInterface.getEventListenerClassPath ((jget (this).userEmailEventConfigurationInterface)))))
        jpure (hashMap)


-- throws Exception
getKey :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey object_ = jmethod object_ "getKey" (\() -> (getKey_impl (javaCast object_ :: UserEmailEventConfigurationMapping))) ()

getKey_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey_super object_ = (getKey_impl (javaCast object_ :: UserEmailEventConfigurationMapping))

getKey_impl :: UserEmailEventConfigurationMapping -> IO (Any.Any)
getKey_impl this = do
        jpure ((jtoObject UserEmailEventConfigurationData.nAME))


-- throws Exception
toVector :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
toVector object_ = jmethod object_ "toVector" (\() -> (toVector_impl (javaCast object_ :: UserEmailEventConfigurationMapping))) ()

toVector_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
toVector_super object_ = (toVector_impl (javaCast object_ :: UserEmailEventConfigurationMapping))

toVector_impl :: UserEmailEventConfigurationMapping -> IO (BasicArrayList.BasicArrayList)
toVector_impl this = do
        vector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        Control.Monad.void (BasicArrayList.add vector (jio (UserEmailEventConfigurationInterface.getName ((jget (this).userEmailEventConfigurationInterface)))))
        Control.Monad.void (BasicArrayList.add vector (jio (UserEmailEventConfigurationInterface.getEventListenerClassPath ((jget (this).userEmailEventConfigurationInterface)))))
        jpure (vector)



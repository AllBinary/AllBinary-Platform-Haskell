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
-- package org.allbinary.logic.communication.smtp.configuration.user
module UserEmailConfigurationMapping where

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
import qualified UserEmailConfigurationInterface -- same package or java.lang
import qualified UserEmailConfigurationData -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TableMappingInterface -- org.allbinary.data.tables.TableMappingInterface
import qualified StdUtil -- org.allbinary.logic.StdUtil

default (Int, Int64, Double)

-- implements TableMappingInterface
data UserEmailConfigurationMapping = UserEmailConfigurationMapping
    { header_ :: JavaHeader
    , userEmailConfigurationInterface :: IORef (UserEmailConfigurationInterface.UserEmailConfigurationInterface)
    }

instance JavaNull UserEmailConfigurationMapping where
    javaNull = javaNullRecord "UserEmailConfigurationMapping"

instance JavaEquals UserEmailConfigurationMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserEmailConfigurationMapping where
    (==) = jrecordEquals

instance JavaObjectClass UserEmailConfigurationMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping"

instance (a ~ (UserEmailConfigurationInterface.UserEmailConfigurationInterface)) => JavaFieldOf.JFieldOf "userEmailConfigurationInterface" UserEmailConfigurationMapping a where
    jfieldOf object = object.userEmailConfigurationInterface

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO UserEmailConfigurationMapping
newRecord_ = do
    header_ <- newJavaHeader
    userEmailConfigurationInterface <- newIORef javaNull
    let this = UserEmailConfigurationMapping header_ userEmailConfigurationInterface
    jregisterLevel header_ this
    TableMappingInterface.registerInterface_ header_
    jregisterMethod header_ "toHashMap" (\() -> toHashMap_impl this)
    jregisterMethod header_ "getKey" (\() -> getKey_impl this)
    jregisterMethod header_ "toVector" (\() -> toVector_impl this)
    pure this

initFields_ :: UserEmailConfigurationMapping -> IO ()
initFields_ this = do
    pure ()

new_1 :: UserEmailConfigurationInterface.UserEmailConfigurationInterface -> IO UserEmailConfigurationMapping
new_1 userEmailConfigurationInterface = do
    this <- newRecord_
    init_1 this userEmailConfigurationInterface
    pure this

init_1 :: UserEmailConfigurationMapping -> UserEmailConfigurationInterface.UserEmailConfigurationInterface -> IO ()
init_1 this userEmailConfigurationInterface = do
        initFields_ this
        jset (this).userEmailConfigurationInterface (userEmailConfigurationInterface)
        pure ()


toHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap object_ = jmethod object_ "toHashMap" (\() -> (toHashMap_impl (javaCast object_ :: UserEmailConfigurationMapping))) ()

toHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toHashMap_super object_ = (toHashMap_impl (javaCast object_ :: UserEmailConfigurationMapping))

toHashMap_impl :: UserEmailConfigurationMapping -> IO (HashMap.HashMap)
toHashMap_impl this = do
        hashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
        jpure (hashMap)


-- throws Exception
getKey :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey object_ = jmethod object_ "getKey" (\() -> (getKey_impl (javaCast object_ :: UserEmailConfigurationMapping))) ()

getKey_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getKey_super object_ = (getKey_impl (javaCast object_ :: UserEmailConfigurationMapping))

getKey_impl :: UserEmailConfigurationMapping -> IO (Any.Any)
getKey_impl this = do
        jpure ((jtoObject UserEmailConfigurationData.nAME))


-- throws Exception
toVector :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
toVector object_ = jmethod object_ "toVector" (\() -> (toVector_impl (javaCast object_ :: UserEmailConfigurationMapping))) ()

toVector_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
toVector_super object_ = (toVector_impl (javaCast object_ :: UserEmailConfigurationMapping))

toVector_impl :: UserEmailConfigurationMapping -> IO (BasicArrayList.BasicArrayList)
toVector_impl this = do
        vector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        jpure (vector)



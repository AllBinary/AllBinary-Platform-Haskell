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
-- package org.allbinary.data.tables.user.quoterequest
module QuoteRequestEntityInterface (module QuoteRequestEntityInterface, module BasicDataTableInterface) where

import BasicDataTableInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, get, get_super, get_impl, getIds, getIds_super, getIds_impl, deleteWhere, deleteWhere_super, deleteWhere_impl, insert, insert_super, insert_impl, update, update_super, update_impl, toString)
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
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified QuoteRequest -- org.allbinary.business.user.quoterequest.QuoteRequest
import qualified BasicDataTableInterface -- org.allbinary.data.tables.BasicDataTableInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data QuoteRequestEntityInterface = QuoteRequestEntityInterface
    { header_ :: JavaHeader
    }

instance JavaNull QuoteRequestEntityInterface where
    javaNull = javaNullRecord "QuoteRequestEntityInterface"

instance JavaEquals QuoteRequestEntityInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq QuoteRequestEntityInterface where
    (==) = jrecordEquals

instance JavaObjectClass QuoteRequestEntityInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityInterface"

fromHeader_ :: JavaHeader -> QuoteRequestEntityInterface
fromHeader_ header = QuoteRequestEntityInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (QuoteRequestEntityInterface header)
    BasicDataTableInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


-- throws Exception
get :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (QuoteRequest.QuoteRequest)
get object_ a1 a2 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: QuoteRequestEntityInterface))) () a1 a2

get_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (QuoteRequest.QuoteRequest)
get_super object_ a1 a2 = (get_impl (javaCast object_ :: QuoteRequestEntityInterface)) a1 a2

get_impl :: QuoteRequestEntityInterface -> String -> Int -> IO (QuoteRequest.QuoteRequest)
get_impl this userName id = javaAbstractMethod "get"


getIds :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
getIds object_ a1 = jmethod object_ "getIds" (\() -> (getIds_impl (javaCast object_ :: QuoteRequestEntityInterface))) () a1

getIds_super :: (JavaObjectClass this_) => this_ -> String -> IO (BasicArrayList.BasicArrayList)
getIds_super object_ a1 = (getIds_impl (javaCast object_ :: QuoteRequestEntityInterface)) a1

getIds_impl :: QuoteRequestEntityInterface -> String -> IO (BasicArrayList.BasicArrayList)
getIds_impl this userName = javaAbstractMethod "getIds"


deleteWhere :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere object_ a1 a2 = jmethod object_ "deleteWhere" (\() -> (deleteWhere_impl (javaCast object_ :: QuoteRequestEntityInterface))) () a1 a2

deleteWhere_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
deleteWhere_super object_ a1 a2 = (deleteWhere_impl (javaCast object_ :: QuoteRequestEntityInterface)) a1 a2

deleteWhere_impl :: QuoteRequestEntityInterface -> String -> String -> IO (())
deleteWhere_impl this key value = javaAbstractMethod "deleteWhere"


insert :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert object_ a1 = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: QuoteRequestEntityInterface))) () a1

insert_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
insert_super object_ a1 = (insert_impl (javaCast object_ :: QuoteRequestEntityInterface)) a1

insert_impl :: QuoteRequestEntityInterface -> BasicArrayList.BasicArrayList -> IO (())
insert_impl this values = javaAbstractMethod "insert"


update :: (JavaObjectClass this_) => this_ -> String -> HashMap.HashMap -> IO (())
update object_ a1 a2 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: QuoteRequestEntityInterface))) () a1 a2

update_super :: (JavaObjectClass this_) => this_ -> String -> HashMap.HashMap -> IO (())
update_super object_ a1 a2 = (update_impl (javaCast object_ :: QuoteRequestEntityInterface)) a1 a2

update_impl :: QuoteRequestEntityInterface -> String -> HashMap.HashMap -> IO (())
update_impl this userName updatedValues = javaAbstractMethod "update"



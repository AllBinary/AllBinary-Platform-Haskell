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
-- package org.allbinary.game.configuration.feature
module InGameFeatureChoiceGroups where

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
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified ABHashtable -- org.allbinary.util.ABHashtable
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data InGameFeatureChoiceGroups = InGameFeatureChoiceGroups
    { header_ :: JavaHeader
    , hashtable :: IORef (ABHashtable.ABHashtable)
    }

instance JavaNull InGameFeatureChoiceGroups where
    javaNull = javaNullRecord "InGameFeatureChoiceGroups"

instance JavaEquals InGameFeatureChoiceGroups where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq InGameFeatureChoiceGroups where
    (==) = jrecordEquals

instance JavaObjectClass InGameFeatureChoiceGroups where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups"

instance (a ~ (ABHashtable.ABHashtable)) => JavaFieldOf.JFieldOf "hashtable" InGameFeatureChoiceGroups a where
    jfieldOf object = object.hashtable

gameFeatureChoiceGroupsExclusive :: IORef (InGameFeatureChoiceGroups)
{-# NOINLINE gameFeatureChoiceGroupsExclusive #-}
gameFeatureChoiceGroupsExclusive = unsafePerformIO ((new_) >>= newIORef)

gameFeatureChoiceGroupsMultiple :: IORef (InGameFeatureChoiceGroups)
{-# NOINLINE gameFeatureChoiceGroupsMultiple #-}
gameFeatureChoiceGroupsMultiple = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO InGameFeatureChoiceGroups
newRecord_ = do
    header_ <- newJavaHeader
    hashtable <- newIORef javaNull
    let this = InGameFeatureChoiceGroups header_ hashtable
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    pure this

initFields_ :: InGameFeatureChoiceGroups -> IO ()
initFields_ this = do
    jset this.hashtable =<< (StdUtil.createHashtable ((jio (StdUtil.getInstance))))
    pure ()

new_ :: IO InGameFeatureChoiceGroups
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: InGameFeatureChoiceGroups -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getExclusiveInstance :: IO (InGameFeatureChoiceGroups)
getExclusiveInstance = do
        jpure ((jget InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive))


getMultipleInstance :: IO (InGameFeatureChoiceGroups)
getMultipleInstance = do
        jpure ((jget InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple))


get :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
get object_ = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: InGameFeatureChoiceGroups))) ()

get_super :: (JavaObjectClass this_) => this_ -> IO (ABHashtable.ABHashtable)
get_super object_ = (get_impl (javaCast object_ :: InGameFeatureChoiceGroups))

get_impl :: InGameFeatureChoiceGroups -> IO (ABHashtable.ABHashtable)
get_impl this = do
        jpure ((jget (this).hashtable))


add :: (JavaObjectClass this_) => this_ -> String -> BasicArrayList.BasicArrayList -> IO (())
add object_ a1 a2 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: InGameFeatureChoiceGroups))) () a1 a2

add_super :: (JavaObjectClass this_) => this_ -> String -> BasicArrayList.BasicArrayList -> IO (())
add_super object_ a1 a2 = (add_impl (javaCast object_ :: InGameFeatureChoiceGroups)) a1 a2

add_impl :: InGameFeatureChoiceGroups -> String -> BasicArrayList.BasicArrayList -> IO (())
add_impl this name list = do
        Control.Monad.void (ABHashtable.put ((jget (this).hashtable)) name list)
        pure ()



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
-- package org.allbinary.resources
module KeyValueFactory where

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

default (Int, Int64, Double)

data KeyValueFactory = KeyValueFactory
    { header_ :: JavaHeader
    , mAP :: IORef (ABHashtable.ABHashtable)
    }

instance JavaNull KeyValueFactory where
    javaNull = javaNullRecord "KeyValueFactory"

instance JavaEquals KeyValueFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq KeyValueFactory where
    (==) = jrecordEquals

instance JavaObjectClass KeyValueFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.resources.KeyValueFactory"

instance (a ~ (ABHashtable.ABHashtable)) => JavaFieldOf.JFieldOf "mAP" KeyValueFactory a where
    jfieldOf object = object.mAP

instance_ :: KeyValueFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO KeyValueFactory
newRecord_ = do
    header_ <- newJavaHeader
    mAP <- newIORef javaNull
    let this = KeyValueFactory header_ mAP
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_impl this)
    pure this

initFields_ :: KeyValueFactory -> IO ()
initFields_ this = do
    jset this.mAP =<< (StdUtil.createHashtable ((jio (StdUtil.getInstance))))
    pure ()

new_ :: IO KeyValueFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: KeyValueFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (KeyValueFactory)
getInstance = do
        jpure (KeyValueFactory.instance_)


get :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get object_ a1 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: KeyValueFactory))) () a1

get_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
get_super object_ a1 = (get_impl (javaCast object_ :: KeyValueFactory)) a1

get_impl :: KeyValueFactory -> String -> IO (String)
get_impl this key = do
    javaCatchReturn $ do
        when (Prelude.not (jio (ABHashtable.containsKey ((jget (this).mAP)) (javaCast key :: Any.Any)))) $ do
            javaReturn (key)
        jpure ((javaCast (jio (ABHashtable.get ((jget (this).mAP)) (javaCast key :: Any.Any))) :: String))



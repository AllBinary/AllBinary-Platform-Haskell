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
-- package org.allbinary.logic.visual.transform.info
module TransformInfoHttpStoreFactory where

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
import qualified TransformInfoHttpStore -- same package or java.lang
import qualified TransformInfoInterface -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified TransformInfoFactoryInterface

default (Int, Int64, Double)

-- implements TransformInfoFactoryInterface
data TransformInfoHttpStoreFactory = TransformInfoHttpStoreFactory
    { header_ :: JavaHeader
    }

instance JavaNull TransformInfoHttpStoreFactory where
    javaNull = javaNullRecord "TransformInfoHttpStoreFactory"

instance JavaEquals TransformInfoHttpStoreFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoHttpStoreFactory where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoHttpStoreFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory"

instance_ :: TransformInfoHttpStoreFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformInfoHttpStoreFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = TransformInfoHttpStoreFactory header_
    jregisterLevel header_ this
    TransformInfoFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance_3" (\() -> getInstance_j3_impl this)
    pure this

initFields_ :: TransformInfoHttpStoreFactory -> IO ()
initFields_ this = do
    pure ()


getInstance_j0 :: IO (TransformInfoHttpStoreFactory)
getInstance_j0 = do
        jpure (TransformInfoHttpStoreFactory.instance_)

new_ :: IO TransformInfoHttpStoreFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformInfoHttpStoreFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j3 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformInfoInterface.TransformInfoInterface)
getInstance_j3 object_ a1 a2 a3 = jmethod object_ "getInstance_3" (\() -> (getInstance_j3_impl (javaCast object_ :: TransformInfoHttpStoreFactory))) () a1 a2 a3

getInstance_j3_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformInfoInterface.TransformInfoInterface)
getInstance_j3_super object_ a1 a2 a3 = (getInstance_j3_impl (javaCast object_ :: TransformInfoHttpStoreFactory)) a1 a2 a3

getInstance_j3_impl :: TransformInfoHttpStoreFactory -> HashMap.HashMap -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformInfoInterface.TransformInfoInterface)
getInstance_j3_impl this databaseHashMap propertiesHashMap pageContext = do
        (fmap (\value_ -> javaCast value_ :: TransformInfoInterface.TransformInfoInterface) (TransformInfoHttpStore.new_3 databaseHashMap propertiesHashMap pageContext))

-- The Java overloads of getInstance by their parameter count
class JArity_TransformInfoHttpStoreFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (TransformInfoHttpStoreFactory)) => JArity_TransformInfoHttpStoreFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (HashMap.HashMap), a2 ~ (HashMap.HashMap), a3 ~ (PageContext.PageContext), r_ ~ (TransformInfoInterface.TransformInfoInterface)) => JArity_TransformInfoHttpStoreFactory_getInstance (this_ -> a1 -> a2 -> a3 -> IO r_) where
    getInstance = getInstance_j3



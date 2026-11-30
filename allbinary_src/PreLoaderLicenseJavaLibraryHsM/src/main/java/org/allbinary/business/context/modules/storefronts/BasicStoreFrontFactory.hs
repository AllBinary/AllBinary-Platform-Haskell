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
-- package org.allbinary.business.context.modules.storefronts
module BasicStoreFrontFactory where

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
import qualified BasicStoreFrontsEntity -- same package or java.lang
import qualified BasicStoreFrontInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified InitSql -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data BasicStoreFrontFactory = BasicStoreFrontFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull BasicStoreFrontFactory where
    javaNull = javaNullRecord "BasicStoreFrontFactory"

instance JavaEquals BasicStoreFrontFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicStoreFrontFactory where
    (==) = jrecordEquals

instance JavaObjectClass BasicStoreFrontFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.context.modules.storefronts.BasicStoreFrontFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicStoreFrontFactory a where
    jfieldOf object = object.logUtil

instance_ :: BasicStoreFrontFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BasicStoreFrontFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = BasicStoreFrontFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: BasicStoreFrontFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (BasicStoreFrontFactory)
getInstance_j0 = do
        jpure (BasicStoreFrontFactory.instance_)

new_ :: IO BasicStoreFrontFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicStoreFrontFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (BasicStoreFrontInterface.BasicStoreFrontInterface)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: BasicStoreFrontFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (BasicStoreFrontInterface.BasicStoreFrontInterface)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: BasicStoreFrontFactory)) a1

getInstance_j1_impl :: BasicStoreFrontFactory -> String -> IO (BasicStoreFrontInterface.BasicStoreFrontInterface)
getInstance_j1_impl this storeName = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).fACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).gET_INSTANCE) e)
            javaReturn ((javaNull :: BasicStoreFrontInterface.BasicStoreFrontInterface))
            ) $ do
            storeFronts <- (BasicStoreFrontsEntity.new_)
            javaReturn =<< (BasicStoreFrontsEntity.getStoreFrontInterface storeFronts storeName)

-- The Java overloads of getInstance by their parameter count
class JArity_BasicStoreFrontFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (BasicStoreFrontFactory)) => JArity_BasicStoreFrontFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (BasicStoreFrontInterface.BasicStoreFrontInterface)) => JArity_BasicStoreFrontFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1



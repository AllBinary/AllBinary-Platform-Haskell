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
-- package org.allbinary.logic.control.workflow
module DbWorkFlowFactory where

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
import qualified Class -- same package or java.lang
import qualified WorkFlowWrapper -- same package or java.lang
import qualified WorkFlowInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified DynamicObjectData -- org.allbinary.business.DynamicObjectData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbeFactory -- org.allbinary.logic.system.loader.AbeFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data DbWorkFlowFactory = DbWorkFlowFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull DbWorkFlowFactory where
    javaNull = javaNullRecord "DbWorkFlowFactory"

instance JavaEquals DbWorkFlowFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DbWorkFlowFactory where
    (==) = jrecordEquals

instance JavaObjectClass DbWorkFlowFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.control.workflow.DbWorkFlowFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" DbWorkFlowFactory a where
    jfieldOf object = object.logUtil

instance_ :: DbWorkFlowFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO DbWorkFlowFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = DbWorkFlowFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_2" (\() -> getInstance_j2_impl this)
    pure this

initFields_ :: DbWorkFlowFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (DbWorkFlowFactory)
getInstance_j0 = do
        jpure (DbWorkFlowFactory.instance_)

new_ :: IO DbWorkFlowFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DbWorkFlowFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception, LicensingException
getInstance_j2 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> HashMap.HashMap -> IO (WorkFlowInterface.WorkFlowInterface)
getInstance_j2 object_ a1 a2 = jmethod object_ "getInstance_2" (\() -> (getInstance_j2_impl (javaCast object_ :: DbWorkFlowFactory))) () a1 a2

getInstance_j2_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> HashMap.HashMap -> IO (WorkFlowInterface.WorkFlowInterface)
getInstance_j2_super object_ a1 a2 = (getInstance_j2_impl (javaCast object_ :: DbWorkFlowFactory)) a1 a2

getInstance_j2_impl :: DbWorkFlowFactory -> AbeClientInformationInterface.AbeClientInformationInterface -> HashMap.HashMap -> IO (WorkFlowInterface.WorkFlowInterface)
getInstance_j2_impl this abeClientInformation hashMap = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "getInstance(HashMap)" e)
            javaThrow (e)
            ) $ do
            className <- jpure ((javaCast (jio (HashMap.get hashMap (DynamicObjectData.nAME))) :: String))
            params <- jpure ((jnewArray (1) javaNull))
            classes <- jpure ((jnewArray (1) javaNull))
            assignedValue <- (jobjectGetClass hashMap)
            jsetIndex classes (0) (assignedValue)
            jsetIndex params (0) ((jtoObject (javaCast hashMap :: Any.Any)))
            anyType <- (AbeFactory.getInstance_j4 ((jio (AbeFactory.getInstance_j0))) abeClientInformation className classes params)
            javaReturn ((javaCast (jio (WorkFlowWrapper.new_1 anyType)) :: WorkFlowInterface.WorkFlowInterface))

-- The Java overloads of getInstance by their parameter count
class JArity_DbWorkFlowFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (DbWorkFlowFactory)) => JArity_DbWorkFlowFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), a2 ~ (HashMap.HashMap), r_ ~ (WorkFlowInterface.WorkFlowInterface)) => JArity_DbWorkFlowFactory_getInstance (this_ -> a1 -> a2 -> IO r_) where
    getInstance = getInstance_j2



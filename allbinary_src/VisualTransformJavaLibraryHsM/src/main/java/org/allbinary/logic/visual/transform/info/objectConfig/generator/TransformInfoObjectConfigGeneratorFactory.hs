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
-- package org.allbinary.logic.visual.transform.info.objectConfig.generator
module TransformInfoObjectConfigGeneratorFactory where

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
import qualified StoreFileGenerator -- same package or java.lang
import qualified BasicGenerator -- same package or java.lang
import qualified TransformInfoObjectConfigGenerator -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified TransformInfoObjectConfigInterface -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified InputOutputTypeData -- org.allbinary.logic.io.InputOutputTypeData
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TransformInfoObjectConfigGeneratorFactoryInterface

default (Int, Int64, Double)

-- implements TransformInfoObjectConfigGeneratorFactoryInterface
data TransformInfoObjectConfigGeneratorFactory = TransformInfoObjectConfigGeneratorFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull TransformInfoObjectConfigGeneratorFactory where
    javaNull = javaNullRecord "TransformInfoObjectConfigGeneratorFactory"

instance JavaEquals TransformInfoObjectConfigGeneratorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoObjectConfigGeneratorFactory where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoObjectConfigGeneratorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformInfoObjectConfigGeneratorFactory a where
    jfieldOf object = object.logUtil

instance_ :: TransformInfoObjectConfigGeneratorFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformInfoObjectConfigGeneratorFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = TransformInfoObjectConfigGeneratorFactory header_ logUtil
    jregisterLevel header_ this
    TransformInfoObjectConfigGeneratorFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance_1" (\() -> getInstance_j1_impl this)
    pure this

initFields_ :: TransformInfoObjectConfigGeneratorFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (TransformInfoObjectConfigGeneratorFactory)
getInstance_j0 = do
        jpure (TransformInfoObjectConfigGeneratorFactory.instance_)

new_ :: IO TransformInfoObjectConfigGeneratorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformInfoObjectConfigGeneratorFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j1 :: (JavaObjectClass this_) => this_ -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator)
getInstance_j1 object_ a1 = jmethod object_ "getInstance_1" (\() -> (getInstance_j1_impl (javaCast object_ :: TransformInfoObjectConfigGeneratorFactory))) () a1

getInstance_j1_super :: (JavaObjectClass this_) => this_ -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator)
getInstance_j1_super object_ a1 = (getInstance_j1_impl (javaCast object_ :: TransformInfoObjectConfigGeneratorFactory)) a1

getInstance_j1_impl :: TransformInfoObjectConfigGeneratorFactory -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator)
getInstance_j1_impl this transformInfoInterface = do
    javaCatchReturn $ do
        type_ <- jpure ((javaCast (jio (TransformInfoObjectConfigInterface.getOutputTypeName ((jio (TransformInfoInterface.getObjectConfigInterface transformInfoInterface))))) :: String))
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Generating Instance for type: " ++ type_) this (jget (commonStrings).gET_INSTANCE))
        if (((type_ == javaNull) || ((Prelude.fromEnum (Prelude.compare type_ (jget ((jio (InputOutputTypeData.getInstance))).rESPONSE)) - 1) == 0)) || (jio (TransformInfoInterface.isChild transformInfoInterface))) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator) (BasicGenerator.new_))
        else if ((Prelude.fromEnum (Prelude.compare type_ (jget ((jio (InputOutputTypeData.getInstance))).fILE)) - 1) == 0) then do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator) (StoreFileGenerator.new_1 transformInfoInterface))
        else do
            javaThrow ((JavaException "Exception" "No Such TransformInfoObjectConfigGenerator Type"))

-- The Java overloads of getInstance by their parameter count
class JArity_TransformInfoObjectConfigGeneratorFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (TransformInfoObjectConfigGeneratorFactory)) => JArity_TransformInfoObjectConfigGeneratorFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (TransformInfoInterface.TransformInfoInterface), r_ ~ (TransformInfoObjectConfigGenerator.TransformInfoObjectConfigGenerator)) => JArity_TransformInfoObjectConfigGeneratorFactory_getInstance (this_ -> a1 -> IO r_) where
    getInstance = getInstance_j1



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
module TransformInfoObjectFactory where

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
import qualified TransformInfoInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified AbeFactory -- org.allbinary.logic.system.loader.AbeFactory
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified LicensingException -- org.allbinary.logic.system.security.licensing.LicensingException
import qualified TransformInterface -- org.allbinary.logic.visual.transform.TransformInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data TransformInfoObjectFactory = TransformInfoObjectFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull TransformInfoObjectFactory where
    javaNull = javaNullRecord "TransformInfoObjectFactory"

instance JavaEquals TransformInfoObjectFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoObjectFactory where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoObjectFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformInfoObjectFactory a where
    jfieldOf object = object.logUtil

instance_ :: TransformInfoObjectFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformInfoObjectFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = TransformInfoObjectFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_2" (\() -> getInstance_j2_impl this)
    pure this

initFields_ :: TransformInfoObjectFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (TransformInfoObjectFactory)
getInstance_j0 = do
        jpure (TransformInfoObjectFactory.instance_)

new_ :: IO TransformInfoObjectFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformInfoObjectFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j2 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInterface.TransformInterface)
getInstance_j2 object_ a1 a2 = jmethod object_ "getInstance_2" (\() -> (getInstance_j2_impl (javaCast object_ :: TransformInfoObjectFactory))) () a1 a2

getInstance_j2_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInterface.TransformInterface)
getInstance_j2_super object_ a1 a2 = (getInstance_j2_impl (javaCast object_ :: TransformInfoObjectFactory)) a1 a2

getInstance_j2_impl :: TransformInfoObjectFactory -> AbeClientInformationInterface.AbeClientInformationInterface -> TransformInfoInterface.TransformInfoInterface -> IO (TransformInterface.TransformInterface)
getInstance_j2_impl this abeClientInformation transformInfoInterface = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- newIORef =<< jpure ("Failed To Get Instance: ")
            when (transformInfoInterface /= javaNull) $ do
                jset error (((jget error) ++ (jio (TransformInfoInterface.getName transformInfoInterface))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORYERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget error) this (jget (commonStrings).gET_INSTANCE) e)
            javaThrow (e)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORY))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Creating View: " ++ (jio (TransformInfoInterface.getName transformInfoInterface))) this (jget (commonStrings).gET_INSTANCE))
            params <- jpure ((jnewArray (1) javaNull))
            classes <- jpure ((jnewArray (1) javaNull))
            jsetIndex classes (0) ((JavaClass "TransformInfoInterface"))
            jsetIndex params (0) ((jtoObject (javaCast transformInfoInterface :: Any.Any)))
            anyType <- jpure ((javaCast (jio (AbeFactory.getInstance_j4 ((jio (AbeFactory.getInstance_j0))) abeClientInformation (jio (TransformInfoInterface.getObjectFile transformInfoInterface)) classes params)) :: TransformInterface.TransformInterface))
            when (anyType == javaNull) $ do
                if (transformInfoInterface /= javaNull) then do
                    stringBuffer <- (StringMaker.new_)
                    Control.Monad.void (StringMaker.append stringBuffer "\nNo Such View Name: ")
                    Control.Monad.void (StringMaker.append stringBuffer (jio (TransformInfoInterface.getName transformInfoInterface)))
                    Control.Monad.void (StringMaker.append stringBuffer "\nNo Such View Object: ")
                    Control.Monad.void (StringMaker.append stringBuffer (jio (TransformInfoInterface.getObjectFile transformInfoInterface)))
                    javaThrow ((JavaException "Exception" (jio (StringMaker.toString stringBuffer))))
                else do
                    javaThrow ((JavaException "Exception" "No Such View Object since transformInfo is null"))
            javaReturn (anyType)

-- The Java overloads of getInstance by their parameter count
class JArity_TransformInfoObjectFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (TransformInfoObjectFactory)) => JArity_TransformInfoObjectFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), a2 ~ (TransformInfoInterface.TransformInfoInterface), r_ ~ (TransformInterface.TransformInterface)) => JArity_TransformInfoObjectFactory_getInstance (this_ -> a1 -> a2 -> IO r_) where
    getInstance = getInstance_j2



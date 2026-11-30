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
-- package org.allbinary.logic.visual.transform.template
module TransformTemplateFactory where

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
import qualified TransformTemplateInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified TransformInfoEntity -- org.allbinary.data.tables.transform.info.TransformInfoEntity
import qualified TransformInfoEntityBuilder -- org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified TransformInfoObjectFactory -- org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data TransformTemplateFactory = TransformTemplateFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull TransformTemplateFactory where
    javaNull = javaNullRecord "TransformTemplateFactory"

instance JavaEquals TransformTemplateFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformTemplateFactory where
    (==) = jrecordEquals

instance JavaObjectClass TransformTemplateFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.template.TransformTemplateFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformTemplateFactory a where
    jfieldOf object = object.logUtil

instance_ :: TransformTemplateFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformTemplateFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = TransformTemplateFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_4" (\() -> getInstance_j4_impl this)
    pure this

initFields_ :: TransformTemplateFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance_j0 :: IO (TransformTemplateFactory)
getInstance_j0 = do
        jpure (TransformTemplateFactory.instance_)

new_ :: IO TransformTemplateFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformTemplateFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance_j4 :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformTemplateInterface.TransformTemplateInterface)
getInstance_j4 object_ a1 a2 a3 a4 = jmethod object_ "getInstance_4" (\() -> (getInstance_j4_impl (javaCast object_ :: TransformTemplateFactory))) () a1 a2 a3 a4

getInstance_j4_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformTemplateInterface.TransformTemplateInterface)
getInstance_j4_super object_ a1 a2 a3 a4 = (getInstance_j4_impl (javaCast object_ :: TransformTemplateFactory)) a1 a2 a3 a4

getInstance_j4_impl :: TransformTemplateFactory -> AbeClientInformationInterface.AbeClientInformationInterface -> String -> HashMap.HashMap -> PageContext.PageContext -> IO (TransformTemplateInterface.TransformTemplateInterface)
getInstance_j4_impl this abeClientInformation templateName propertiesHashMap pageContext = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed To Get Instance")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ((error ++ templateName) ++ "->TemplateFactory") this "getInstance(viewName, HashMap, PageContext)" e)
            javaThrow (e)
            ) $ do
            transformInfoEntity <- (TransformInfoEntityBuilder.getInstance)
            transformInfoInterface <- (fmap (\value_ -> javaCast value_ :: TransformInfoInterface.TransformInfoInterface) (TransformInfoEntity.get transformInfoEntity templateName propertiesHashMap pageContext))
            javaReturn ((javaCast (jio (TransformInfoObjectFactory.getInstance_j2 ((jio (TransformInfoObjectFactory.getInstance_j0))) abeClientInformation transformInfoInterface)) :: TransformTemplateInterface.TransformTemplateInterface))

-- The Java overloads of getInstance by their parameter count
class JArity_TransformTemplateFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (TransformTemplateFactory)) => JArity_TransformTemplateFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbeClientInformationInterface.AbeClientInformationInterface), a2 ~ (String), a3 ~ (HashMap.HashMap), a4 ~ (PageContext.PageContext), r_ ~ (TransformTemplateInterface.TransformTemplateInterface)) => JArity_TransformTemplateFactory_getInstance (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    getInstance = getInstance_j4



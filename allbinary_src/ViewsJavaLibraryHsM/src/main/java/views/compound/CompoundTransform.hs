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
-- package views.compound
module CompoundTransform (module CompoundTransform, module AbTransformer) where

import AbTransformer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, logUtil, abeClientInformation)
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
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified TransformInfoObjectConfigInterface -- same package or java.lang
import qualified GenericStoreTransformInfoObjectConfig -- same package or java.lang
import qualified InputStream -- java.io.InputStream
import qualified URIResolver -- javax.xml.transform.URIResolver
import qualified BasicUriResolver -- org.allbinary.data.tree.dom.BasicUriResolver
import qualified StoreUriResolver -- org.allbinary.data.tree.dom.StoreUriResolver
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified ServiceClientInformationInterfaceFactory -- org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
import qualified AbTransformer -- org.allbinary.logic.visual.transform.AbTransformer
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified CompoundContextTransformInfoObjectConfig -- views.compound.objectConfig.CompoundContextTransformInfoObjectConfig
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data CompoundTransform = CompoundTransform
    { header_ :: JavaHeader
    , base :: AbTransformer.AbTransformer
    , logUtil :: IORef (LogUtil.LogUtil)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull CompoundTransform where
    javaNull = javaNullRecord "CompoundTransform"

instance JavaEquals CompoundTransform where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CompoundTransform where
    (==) = jrecordEquals

instance JavaObjectClass CompoundTransform where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.compound.CompoundTransform"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AbTransformer.AbTransformer) a => JavaFieldOf.JFieldOf n CompoundTransform a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CompoundTransform a where
    jfieldOf object = object.logUtil

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) => JavaFieldOf.JFieldOf "abeClientInformation" CompoundTransform a where
    jfieldOf object = object.abeClientInformation

newRecord_ :: IO CompoundTransform
newRecord_ = do
    base <- AbTransformer.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    abeClientInformation <- newIORef javaNull
    let this = CompoundTransform header_ base logUtil abeClientInformation
    jregisterLevel header_ this
    pure this

initFields_ :: CompoundTransform -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.abeClientInformation =<< (ServiceClientInformationInterfaceFactory.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO CompoundTransform
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: CompoundTransform -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        AbTransformer.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (AbTransformer.setURIResolver this (javaCast (jio (StoreUriResolver.new_2 (jio (AbTransformer.getTransformInfoInterface this)) (javaCast (jio (AbTransformer.getURIResolver this)) :: BasicUriResolver.BasicUriResolver))) :: URIResolver.URIResolver))
        objectConfig <- (CompoundContextTransformInfoObjectConfig.new_3 (jget (this).abeClientInformation) (jio (AbTransformer.getTransformInfoInterface this)) (jio (TransformInfoObjectConfigInterface.toXmlDoc ((jio (TransformInfoInterface.getObjectConfigInterface ((jio (AbTransformer.getTransformInfoInterface this)))))))))
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("\nObjectConfig: \n" ++ (jio (CompoundContextTransformInfoObjectConfig.toString objectConfig))) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        templateInputStream <- (CompoundContextTransformInfoObjectConfig.createInputStream objectConfig)
        Control.Monad.void (AbTransformer.setInputStream this templateInputStream)
        pure ()



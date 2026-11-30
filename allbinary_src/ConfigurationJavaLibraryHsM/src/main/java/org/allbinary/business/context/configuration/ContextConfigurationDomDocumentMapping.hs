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
-- package org.allbinary.business.context.configuration
module ContextConfigurationDomDocumentMapping where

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
import qualified ContextConfigurationInterface -- same package or java.lang
import qualified ContextConfigurationView -- same package or java.lang
import qualified DomDocumentHelper -- org.allbinary.data.tree.dom.document.DomDocumentHelper
import qualified XmlDocumentHelper -- org.allbinary.data.tree.dom.document.XmlDocumentHelper
import qualified DomDocumentMappingInterface -- org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node

default (Int, Int64, Double)

-- implements DomDocumentMappingInterface
data ContextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping
    { header_ :: JavaHeader
    , contextConfigurationInterface :: IORef (ContextConfigurationInterface.ContextConfigurationInterface)
    }

instance JavaNull ContextConfigurationDomDocumentMapping where
    javaNull = javaNullRecord "ContextConfigurationDomDocumentMapping"

instance JavaEquals ContextConfigurationDomDocumentMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ContextConfigurationDomDocumentMapping where
    (==) = jrecordEquals

instance JavaObjectClass ContextConfigurationDomDocumentMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping"

instance (a ~ (ContextConfigurationInterface.ContextConfigurationInterface)) => JavaFieldOf.JFieldOf "contextConfigurationInterface" ContextConfigurationDomDocumentMapping a where
    jfieldOf object = object.contextConfigurationInterface

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ContextConfigurationDomDocumentMapping
newRecord_ = do
    header_ <- newJavaHeader
    contextConfigurationInterface <- newIORef javaNull
    let this = ContextConfigurationDomDocumentMapping header_ contextConfigurationInterface
    jregisterLevel header_ this
    DomDocumentMappingInterface.registerInterface_ header_
    jregisterMethod header_ "toXmlDoc" (\() -> toXmlDoc_impl this)
    jregisterMethod header_ "toDomDocumentString" (\() -> toDomDocumentString_impl this)
    pure this

initFields_ :: ContextConfigurationDomDocumentMapping -> IO ()
initFields_ this = do
    pure ()

new_1 :: ContextConfigurationInterface.ContextConfigurationInterface -> IO ContextConfigurationDomDocumentMapping
new_1 contextConfigurationInterface = do
    this <- newRecord_
    init_1 this contextConfigurationInterface
    pure this

init_1 :: ContextConfigurationDomDocumentMapping -> ContextConfigurationInterface.ContextConfigurationInterface -> IO ()
init_1 this contextConfigurationInterface = do
        initFields_ this
        jset (this).contextConfigurationInterface (contextConfigurationInterface)
        pure ()


-- throws Exception
toXmlDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toXmlDoc object_ = jmethod object_ "toXmlDoc" (\() -> (toXmlDoc_impl (javaCast object_ :: ContextConfigurationDomDocumentMapping))) ()

toXmlDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toXmlDoc_super object_ = (toXmlDoc_impl (javaCast object_ :: ContextConfigurationDomDocumentMapping))

toXmlDoc_impl :: ContextConfigurationDomDocumentMapping -> IO (Document.Document)
toXmlDoc_impl this = do
        document <- (DomDocumentHelper.create_j0)
        node <- (ContextConfigurationView.toXmlNode ((jio (ContextConfigurationView.new_1 (jget (this).contextConfigurationInterface)))) document)
        Control.Monad.void (Document.appendChild document node)
        jpure (document)


-- throws Exception
toDomDocumentString :: (JavaObjectClass this_) => this_ -> IO (String)
toDomDocumentString object_ = jmethod object_ "toDomDocumentString" (\() -> (toDomDocumentString_impl (javaCast object_ :: ContextConfigurationDomDocumentMapping))) ()

toDomDocumentString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toDomDocumentString_super object_ = (toDomDocumentString_impl (javaCast object_ :: ContextConfigurationDomDocumentMapping))

toDomDocumentString_impl :: ContextConfigurationDomDocumentMapping -> IO (String)
toDomDocumentString_impl this = do
        (XmlDocumentHelper.toString (jio (ContextConfigurationDomDocumentMapping.toXmlDoc this)))



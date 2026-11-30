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
-- package org.allbinary.logic.visual.transform.info.dom
module TransformInfoPropertiesDocument where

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
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified DomSearchHelper -- org.allbinary.data.tree.dom.DomSearchHelper
import qualified DomDocumentFileHelper -- org.allbinary.data.tree.dom.document.DomDocumentFileHelper
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified TransformInfoData -- org.allbinary.logic.visual.transform.info.TransformInfoData
import qualified TransformInfoProperties -- org.allbinary.logic.visual.transform.info.TransformInfoProperties
import qualified TransformInfoPropertiesFactory -- org.allbinary.logic.visual.transform.info.TransformInfoPropertiesFactory
import qualified TransformInfosData -- org.allbinary.logic.visual.transform.info.TransformInfosData
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified NodeList -- org.w3c.dom.NodeList
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data TransformInfoPropertiesDocument = TransformInfoPropertiesDocument
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , document :: IORef (Document.Document)
    }

instance JavaNull TransformInfoPropertiesDocument where
    javaNull = javaNullRecord "TransformInfoPropertiesDocument"

instance JavaEquals TransformInfoPropertiesDocument where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformInfoPropertiesDocument where
    (==) = jrecordEquals

instance JavaObjectClass TransformInfoPropertiesDocument where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformInfoPropertiesDocument a where
    jfieldOf object = object.logUtil

instance (a ~ (Document.Document)) => JavaFieldOf.JFieldOf "document" TransformInfoPropertiesDocument a where
    jfieldOf object = object.document

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformInfoPropertiesDocument
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    document <- newIORef javaNull
    let this = TransformInfoPropertiesDocument header_ logUtil document
    jregisterLevel header_ this
    jregisterMethod header_ "toTransformInfoPropertiesHashMap" (\() -> toTransformInfoPropertiesHashMap_impl this)
    pure this

initFields_ :: TransformInfoPropertiesDocument -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: String -> IO TransformInfoPropertiesDocument
new_1 filePath = do
    this <- newRecord_
    init_1 this filePath
    pure this

init_1 :: TransformInfoPropertiesDocument -> String -> IO ()
init_1 this filePath = do
        initFields_ this
        xmlFile <- (AbFile.createAbFile filePath)
        assignedValue <- (DomDocumentFileHelper.createDocument xmlFile)
        jset (this).document (assignedValue)
        pure ()


toTransformInfoPropertiesHashMap :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toTransformInfoPropertiesHashMap object_ = jmethod object_ "toTransformInfoPropertiesHashMap" (\() -> (toTransformInfoPropertiesHashMap_impl (javaCast object_ :: TransformInfoPropertiesDocument))) ()

toTransformInfoPropertiesHashMap_super :: (JavaObjectClass this_) => this_ -> IO (HashMap.HashMap)
toTransformInfoPropertiesHashMap_super object_ = (toTransformInfoPropertiesHashMap_impl (javaCast object_ :: TransformInfoPropertiesDocument))

toTransformInfoPropertiesHashMap_impl :: TransformInfoPropertiesDocument -> IO (HashMap.HashMap)
toTransformInfoPropertiesHashMap_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEWERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "toTransformInfoPropertiesHashMap()" e)
            javaReturn ((javaNull :: HashMap.HashMap))
            ) $ do
            transformInfoPropertiesHashMap <- (fmap (\value_ -> javaCast value_ :: HashMap.HashMap) (StdUtil.createHashMap ((jio (StdUtil.getInstance)))))
            transformInfosNode <- (Document.item ((jio (Document.getElementsByTagName ((jget (this).document)) (jget ((jio (TransformInfosData.getInstance))).nAME)))) 0)
            transformInfosChildNodeList <- (Node.getChildNodes transformInfosNode)
            transformInfoNodeVector <- (DomSearchHelper.getAllNodes (jget ((jio (TransformInfoData.getInstance))).nAME) transformInfosChildNodeList)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).vIEW))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Size: " ++ javaToString (jio (BasicArrayList.size transformInfoNodeVector))) this "toTransformInfoPropertiesHashMap()")
            size <- (BasicArrayList.size transformInfoNodeVector)
            node <- newIORef =<< jpure (javaNull)
            transformInfoProperties <- newIORef =<< jpure (javaNull)
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                jset node ((javaCast (jio (BasicArrayList.get transformInfoNodeVector index)) :: Node.Node))
                assignedValue <- (fmap (\value_ -> javaCast value_ :: TransformInfoProperties.TransformInfoProperties) (TransformInfoPropertiesFactory.getInstance_j1 ((jio (TransformInfoPropertiesFactory.getInstance_j0))) (jget node)))
                jset transformInfoProperties (assignedValue)
                Control.Monad.void (HashMap.put transformInfoPropertiesHashMap (jio (TransformInfoProperties.getName ((jget transformInfoProperties)))) (jget transformInfoProperties))
            javaReturn (transformInfoPropertiesHashMap)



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
-- package org.allbinary.logic.visual.transform.data
module TransformDocument where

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
import qualified BasicArrayList -- same package or java.lang
import qualified DomDocumentHelper -- org.allbinary.data.tree.dom.document.DomDocumentHelper
import qualified XmlDocumentHelper -- org.allbinary.data.tree.dom.document.XmlDocumentHelper
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified TransformDocumentInterface

default (Int, Int64, Double)

-- implements TransformDocumentInterface
data TransformDocument = TransformDocument
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , baseNode :: IORef (Node.Node)
    , document :: IORef (Document.Document)
    }

instance JavaNull TransformDocument where
    javaNull = javaNullRecord "TransformDocument"

instance JavaEquals TransformDocument where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformDocument where
    (==) = jrecordEquals

instance JavaObjectClass TransformDocument where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.data.TransformDocument"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" TransformDocument a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" TransformDocument a where
    jfieldOf object = object.commonStrings

instance (a ~ (Node.Node)) => JavaFieldOf.JFieldOf "baseNode" TransformDocument a where
    jfieldOf object = object.baseNode

instance (a ~ (Document.Document)) => JavaFieldOf.JFieldOf "document" TransformDocument a where
    jfieldOf object = object.document

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformDocument
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    baseNode <- newIORef javaNull
    document <- newIORef javaNull
    let this = TransformDocument header_ logUtil commonStrings baseNode document
    jregisterLevel header_ this
    TransformDocumentInterface.registerInterface_ header_
    jregisterMethod header_ "getBaseNode" (\() -> getBaseNode_impl this)
    jregisterMethod header_ "getDoc" (\() -> getDoc_impl this)
    jregisterMethod header_ "log" (\() -> log_impl this)
    pure this

initFields_ :: TransformDocument -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO TransformDocument
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformDocument -> IO ()
init_ this = do
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this (jget ((jget (this).commonStrings)).cONSTRUCTOR) e)
            javaThrow (e)
            ) $ do
            assignedValue <- (DomDocumentHelper.create_j0)
            jset (this).document (assignedValue)
            allbinaryNode <- (Document.createElement ((jget (this).document)) "allbinary")
            jset (this).baseNode (allbinaryNode)
            Control.Monad.void (Document.appendChild ((jget (this).document)) (jget (this).baseNode))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (TransformDocument.log this)) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


getBaseNode :: (JavaObjectClass this_) => this_ -> IO (Node.Node)
getBaseNode object_ = jmethod object_ "getBaseNode" (\() -> (getBaseNode_impl (javaCast object_ :: TransformDocument))) ()

getBaseNode_super :: (JavaObjectClass this_) => this_ -> IO (Node.Node)
getBaseNode_super object_ = (getBaseNode_impl (javaCast object_ :: TransformDocument))

getBaseNode_impl :: TransformDocument -> IO (Node.Node)
getBaseNode_impl this = do
        jpure ((jget (this).baseNode))


getDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
getDoc object_ = jmethod object_ "getDoc" (\() -> (getDoc_impl (javaCast object_ :: TransformDocument))) ()

getDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
getDoc_super object_ = (getDoc_impl (javaCast object_ :: TransformDocument))

getDoc_impl :: TransformDocument -> IO (Document.Document)
getDoc_impl this = do
        jpure ((jget (this).document))


-- throws Exception
log :: (JavaObjectClass this_) => this_ -> IO (String)
log object_ = jmethod object_ "log" (\() -> (log_impl (javaCast object_ :: TransformDocument))) ()

log_super :: (JavaObjectClass this_) => this_ -> IO (String)
log_super object_ = (log_impl (javaCast object_ :: TransformDocument))

log_impl :: TransformDocument -> IO (String)
log_impl this = do
        stringBuffer <- (StringMaker.new_)
        if ((jget (this).baseNode) /= javaNull) then do
            Control.Monad.void (StringMaker.append stringBuffer "BaseNode: ")
            Control.Monad.void (StringMaker.append stringBuffer (jio (Node.getNodeName ((jget (this).baseNode)))))
        else do
            Control.Monad.void (StringMaker.append stringBuffer "Log-Error: BaseNode is Null")
        Control.Monad.void (StringMaker.append stringBuffer "\nDocument: ")
        Control.Monad.void (StringMaker.append stringBuffer (jio (XmlDocumentHelper.toString (jget (this).document))))
        (StringMaker.toString stringBuffer)



{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.data.tree.dom.document
module XmlDocumentHelper where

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
import qualified ByteArrayOutputStream -- java.io.ByteArrayOutputStream
import qualified StringReader -- java.io.StringReader
import qualified StringWriter -- java.io.StringWriter
import qualified Writer -- java.io.Writer
import qualified DocumentBuilderFactory -- javax.xml.parsers.DocumentBuilderFactory
import qualified OutputKeys -- javax.xml.transform.OutputKeys
import qualified Transformer -- javax.xml.transform.Transformer
import qualified TransformerConfigurationException -- javax.xml.transform.TransformerConfigurationException
import qualified TransformerFactory -- javax.xml.transform.TransformerFactory
import qualified DOMSource -- javax.xml.transform.dom.DOMSource
import qualified StreamResult -- javax.xml.transform.stream.StreamResult
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BooleanFactory -- org.allbinary.logic.java.bool.BooleanFactory
import qualified CharacterSetData -- org.allbinary.logic.java.characters.CharacterSetData
import qualified Document -- org.w3c.dom.Document
import qualified InputSource -- org.xml.sax.InputSource

default (Int, Int64, Double)

data XmlDocumentHelper = XmlDocumentHelper
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , iNDENT_NUMBER :: IORef (String)
    , indent :: IORef (Int)
    , ignoreDeclaration :: IORef (Bool)
    }

instance JavaNull XmlDocumentHelper where
    javaNull = javaNullRecord "XmlDocumentHelper"

instance JavaEquals XmlDocumentHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq XmlDocumentHelper where
    (==) = jrecordEquals

instance JavaObjectClass XmlDocumentHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.dom.document.XmlDocumentHelper"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" XmlDocumentHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNDENT_NUMBER" XmlDocumentHelper a where
    jfieldOf object = object.iNDENT_NUMBER

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "indent" XmlDocumentHelper a where
    jfieldOf object = object.indent

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "ignoreDeclaration" XmlDocumentHelper a where
    jfieldOf object = object.ignoreDeclaration

instance_ :: XmlDocumentHelper
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO XmlDocumentHelper
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    iNDENT_NUMBER <- newIORef ""
    indent <- newIORef 0
    ignoreDeclaration <- newIORef False
    let this = XmlDocumentHelper header_ logUtil iNDENT_NUMBER indent ignoreDeclaration
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "createTransformer" (\() -> createTransformer_j2_impl this)
    jregisterMethod header_ "createTransformer_0" (\() -> createTransformer_j0_impl this)
    jregisterMethod header_ "format" (\() -> format_impl this)
    jregisterMethod header_ "formatWithTransformer" (\() -> formatWithTransformer_impl this)
    pure this

initFields_ :: XmlDocumentHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.iNDENT_NUMBER ("indent-number")
    pure ()


getInstance :: IO (XmlDocumentHelper)
getInstance = do
        jpure (XmlDocumentHelper.instance_)

new_ :: IO XmlDocumentHelper
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: XmlDocumentHelper -> IO ()
init_ this = do
        initFields_ this
        Control.Monad.void (XmlDocumentHelper.init this 4 True)
        pure ()


init :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: XmlDocumentHelper))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: XmlDocumentHelper)) a1 a2

init_impl :: XmlDocumentHelper -> Int -> Bool -> IO (())
init_impl this indent ignoreDeclaration = do
        jset (this).indent (indent)
        jset (this).ignoreDeclaration (ignoreDeclaration)
        pure ()


-- throws TransformerConfigurationException
createTransformer_j2 :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Transformer.Transformer)
createTransformer_j2 object_ a1 a2 = jmethod object_ "createTransformer" (\() -> (createTransformer_j2_impl (javaCast object_ :: XmlDocumentHelper))) () a1 a2

createTransformer_j2_super :: (JavaObjectClass this_) => this_ -> Int -> Bool -> IO (Transformer.Transformer)
createTransformer_j2_super object_ a1 a2 = (createTransformer_j2_impl (javaCast object_ :: XmlDocumentHelper)) a1 a2

createTransformer_j2_impl :: XmlDocumentHelper -> Int -> Bool -> IO (Transformer.Transformer)
createTransformer_j2_impl this indent ignoreDeclaration = do
        booleanFactory <- (BooleanFactory.getInstance)
        transformerFactory <- (TransformerFactory.newInstance)
        Control.Monad.void (TransformerFactory.setAttribute transformerFactory (jget (this).iNDENT_NUMBER) indent)
        transformer <- (TransformerFactory.newTransformer transformerFactory)
        Control.Monad.void (Transformer.setOutputProperty transformer (OutputKeys.eNCODING) (jget ((jio (CharacterSetData.getInstance))).uTF_8))
        Control.Monad.void (Transformer.setOutputProperty transformer (OutputKeys.oMIT_XML_DECLARATION) (if ignoreDeclaration then (jget (booleanFactory).yES) else (jget (booleanFactory).nO)))
        Control.Monad.void (Transformer.setOutputProperty transformer (OutputKeys.iNDENT) (jget (booleanFactory).yES))
        jpure (transformer)


-- throws TransformerConfigurationException
createTransformer_j0 :: (JavaObjectClass this_) => this_ -> IO (Transformer.Transformer)
createTransformer_j0 object_ = jmethod object_ "createTransformer_0" (\() -> (createTransformer_j0_impl (javaCast object_ :: XmlDocumentHelper))) ()

createTransformer_j0_super :: (JavaObjectClass this_) => this_ -> IO (Transformer.Transformer)
createTransformer_j0_super object_ = (createTransformer_j0_impl (javaCast object_ :: XmlDocumentHelper))

createTransformer_j0_impl :: XmlDocumentHelper -> IO (Transformer.Transformer)
createTransformer_j0_impl this = do
        currentIndent <- newIORef =<< jpure (0 :: Int)
        currentIgnoreDeclaration <- newIORef =<< jpure (False :: Bool)
        do -- synchronized
            jset currentIndent ((jget (this).indent))
            jset currentIgnoreDeclaration ((jget (this).ignoreDeclaration))
        (XmlDocumentHelper.createTransformer_j2 this (jget currentIndent) (jget currentIgnoreDeclaration))

-- The Java overloads of createTransformer by their parameter count
class JArity_XmlDocumentHelper_createTransformer f_ where
    createTransformer :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Bool), r_ ~ (Transformer.Transformer)) => JArity_XmlDocumentHelper_createTransformer (this_ -> a1 -> a2 -> IO r_) where
    createTransformer = createTransformer_j2
instance (JavaObjectClass this_, r_ ~ (Transformer.Transformer)) => JArity_XmlDocumentHelper_createTransformer (this_ -> IO r_) where
    createTransformer = createTransformer_j0


-- throws Exception
format :: (JavaObjectClass this_) => this_ -> String -> IO (String)
format object_ a1 = jmethod object_ "format" (\() -> (format_impl (javaCast object_ :: XmlDocumentHelper))) () a1

format_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
format_super object_ a1 = (format_impl (javaCast object_ :: XmlDocumentHelper)) a1

format_impl :: XmlDocumentHelper -> String -> IO (String)
format_impl this xmlString = do
        (XmlDocumentHelper.formatWithTransformer this xmlString (jio (XmlDocumentHelper.createTransformer_j0 this)))


-- throws Exception
formatWithTransformer :: (JavaObjectClass this_) => this_ -> String -> Transformer.Transformer -> IO (String)
formatWithTransformer object_ a1 a2 = jmethod object_ "formatWithTransformer" (\() -> (formatWithTransformer_impl (javaCast object_ :: XmlDocumentHelper))) () a1 a2

formatWithTransformer_super :: (JavaObjectClass this_) => this_ -> String -> Transformer.Transformer -> IO (String)
formatWithTransformer_super object_ a1 a2 = (formatWithTransformer_impl (javaCast object_ :: XmlDocumentHelper)) a1 a2

formatWithTransformer_impl :: XmlDocumentHelper -> String -> Transformer.Transformer -> IO (String)
formatWithTransformer_impl this xmlString transformer = do
        src <- (InputSource.new_1 (jio (StringReader.new_1 xmlString)))
        document <- (DocumentBuilderFactory.parse ((jio (DocumentBuilderFactory.newDocumentBuilder ((jio (DocumentBuilderFactory.newInstance)))))) src)
        out <- (fmap (\value_ -> javaCast value_ :: Writer.Writer) (StringWriter.new_))
        Control.Monad.void (Transformer.transform transformer (jio (DOMSource.new_1 document)) (jio (StreamResult.new_1 out)))
        (Writer.toString out)


-- throws Exception
toString :: Document.Document -> IO (String)
toString document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            domSource <- (DOMSource.new_1 document)
            byteArrayOutputStream <- (ByteArrayOutputStream.new_)
            streamResult <- (StreamResult.new_1 byteArrayOutputStream)
            copyTransformerFactory <- (TransformerFactory.newInstance)
            copyTransformer <- (TransformerFactory.newTransformer copyTransformerFactory)
            Control.Monad.void (Transformer.transform copyTransformer domSource streamResult)
            javaReturn =<< (ByteArrayOutputStream.toString byteArrayOutputStream)



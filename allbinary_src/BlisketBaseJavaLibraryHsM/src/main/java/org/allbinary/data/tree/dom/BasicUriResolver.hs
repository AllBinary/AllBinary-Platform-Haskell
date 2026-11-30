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
-- package org.allbinary.data.tree.dom
module BasicUriResolver where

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
import qualified URIResolverStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified Source -- javax.xml.transform.Source
import qualified TransformerException -- javax.xml.transform.TransformerException
import qualified URIResolver -- javax.xml.transform.URIResolver
import qualified StreamSource -- javax.xml.transform.stream.StreamSource
import qualified FREEBLISKET_PATH_GLOBALS -- org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CryptFileReader -- org.allbinary.logic.control.crypt.file.CryptFileReader
import qualified AbFilePath -- org.allbinary.logic.io.path.AbFilePath
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified TransformInfoTemplateData -- org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements URIResolver
data BasicUriResolver = BasicUriResolver
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , uriResolverStrings :: IORef (URIResolverStrings.URIResolverStrings)
    , extension :: IORef (String)
    }

instance JavaNull BasicUriResolver where
    javaNull = javaNullRecord "BasicUriResolver"

instance JavaEquals BasicUriResolver where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicUriResolver where
    (==) = jrecordEquals

instance JavaObjectClass BasicUriResolver where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.dom.BasicUriResolver"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicUriResolver a where
    jfieldOf object = object.logUtil

instance (a ~ (URIResolverStrings.URIResolverStrings)) => JavaFieldOf.JFieldOf "uriResolverStrings" BasicUriResolver a where
    jfieldOf object = object.uriResolverStrings

instance (a ~ (String)) => JavaFieldOf.JFieldOf "extension" BasicUriResolver a where
    jfieldOf object = object.extension

newRecord_ :: IO BasicUriResolver
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    uriResolverStrings <- newIORef javaNull
    extension <- newIORef ""
    let this = BasicUriResolver header_ logUtil uriResolverStrings extension
    jregisterLevel header_ this
    URIResolver.registerInterface_ header_
    jregisterMethod header_ "getExtension" (\() -> getExtension_impl this)
    jregisterMethod header_ "resolve" (\() -> resolve_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: BasicUriResolver -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.uriResolverStrings =<< (URIResolverStrings.getInstance)
    pure ()

new_1 :: String -> IO BasicUriResolver
new_1 extension = do
    this <- newRecord_
    init_1 this extension
    pure this

init_1 :: BasicUriResolver -> String -> IO ()
init_1 this extension = do
        initFields_ this
        jset (this).extension (extension)
        pure ()


getExtension :: (JavaObjectClass this_) => this_ -> IO (String)
getExtension object_ = jmethod object_ "getExtension" (\() -> (getExtension_impl (javaCast object_ :: BasicUriResolver))) ()

getExtension_super :: (JavaObjectClass this_) => this_ -> IO (String)
getExtension_super object_ = (getExtension_impl (javaCast object_ :: BasicUriResolver))

getExtension_impl :: BasicUriResolver -> IO (String)
getExtension_impl this = do
        jpure ((jget (this).extension))


-- throws TransformerException
resolve :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Source.Source)
resolve object_ a1 a2 = jmethod object_ "resolve" (\() -> (resolve_impl (javaCast object_ :: BasicUriResolver))) () a1 a2

resolve_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Source.Source)
resolve_super object_ a1 a2 = (resolve_impl (javaCast object_ :: BasicUriResolver)) a1 a2

resolve_impl :: BasicUriResolver -> String -> String -> IO (Source.Source)
resolve_impl this href base_ = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getMainPath)))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (FREEBLISKET_PATH_GLOBALS.getInstance))).xSLPATH))
            Control.Monad.void (StringMaker.append stringBuffer href)
            abPath <- jpure ((javaCast (jio (AbFilePath.new_1 (jio (StringMaker.toString stringBuffer)))) :: AbPath.AbPath))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).xMLLOGGING))) $ do
                Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).aTTEMPT))
                Control.Monad.void (StringMaker.append stringBuffer href)
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).bASE))
                Control.Monad.void (StringMaker.append stringBuffer base_)
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).nEW_PATH))
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbPath.toString abPath)))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).nOTE))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (FREEBLISKET_PATH_GLOBALS.getInstance))).xSLPATH))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).uRL_GLOBAL))
                Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).rEQUIRED_EXTENSION))
                Control.Monad.void (StringMaker.append stringBuffer (jget (this).extension))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this (jget ((jget (this).uriResolverStrings)).rESOLVE))
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: Source.Source) (StreamSource.new_1 (jio (CryptFileReader.getInputStream ((jio (CryptFileReader.new_2 (jget ((jio (TransformInfoTemplateData.getInstance))).uNCRYPTED_EXTENSION) (jget ((jio (TransformInfoTemplateData.getInstance))).eNCRYPTED_EXTENSION)))) abPath))))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: BasicUriResolver))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: BasicUriResolver))

toString_impl :: BasicUriResolver -> IO (String)
toString_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaReturn ("BasicUriResolver - Does not work without webapp path should be changed")
            ) $ do
            stringBuffer <- (StringMaker.new_)
            Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getMainPath)))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jio (FREEBLISKET_PATH_GLOBALS.getInstance))).xSLPATH))
            Control.Monad.void (StringMaker.append stringBuffer (jget ((jget (this).uriResolverStrings)).iMPORT_URL))
            javaReturn =<< (StringMaker.toString stringBuffer)



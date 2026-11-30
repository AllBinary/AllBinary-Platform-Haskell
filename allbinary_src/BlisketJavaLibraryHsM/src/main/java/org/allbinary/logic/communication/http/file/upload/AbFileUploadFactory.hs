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
-- package org.allbinary.logic.communication.http.file.upload
module AbFileUploadFactory where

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
import qualified AbFileUpload -- same package or java.lang
import qualified HttpFileUploadUtil -- same package or java.lang
import qualified AbFileItem -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified JavaList -- java.util.JavaList
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified AbFileItemFactory -- org.allbinary.logic.communication.http.AbFileItemFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified FileItemIterator -- org.apache.commons.fileupload.FileItemIterator
import qualified FileItemStream -- org.apache.commons.fileupload.FileItemStream
import qualified FileItemUtil -- org.apache.commons.fileupload.FileItemUtil
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data AbFileUploadFactory = AbFileUploadFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull AbFileUploadFactory where
    javaNull = javaNullRecord "AbFileUploadFactory"

instance JavaEquals AbFileUploadFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbFileUploadFactory where
    (==) = jrecordEquals

instance JavaObjectClass AbFileUploadFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" AbFileUploadFactory a where
    jfieldOf object = object.logUtil

instance_ :: AbFileUploadFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AbFileUploadFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = AbFileUploadFactory header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getFileItemStreamList" (\() -> getFileItemStreamList_impl this)
    jregisterMethod header_ "getFileItemList" (\() -> getFileItemList_impl this)
    pure this

initFields_ :: AbFileUploadFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()


getInstance :: IO (AbFileUploadFactory)
getInstance = do
        jpure (AbFileUploadFactory.instance_)

new_ :: IO AbFileUploadFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AbFileUploadFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getFileItemStreamList :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemStreamList object_ a1 = jmethod object_ "getFileItemStreamList" (\() -> (getFileItemStreamList_impl (javaCast object_ :: AbFileUploadFactory))) () a1

getFileItemStreamList_super :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemStreamList_super object_ a1 = (getFileItemStreamList_impl (javaCast object_ :: AbFileUploadFactory)) a1

getFileItemStreamList_impl :: AbFileUploadFactory -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemStreamList_impl this httpServletRequest = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).hTTPERROR))) $ do
                commonStrings <- (CommonStrings.getInstance)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "get()" e)
            javaThrow (e)
            ) $ do
            fileUpload <- (AbFileUpload.new_1 (javaCast (jio (AbFileItemFactory.new_))))
            iterator <- (AbFileUpload.getItemIterator fileUpload httpServletRequest)
            items <- (fmap (\value_ -> javaCast value_ :: JavaList.JavaList) (ArrayList.new_))
            fix $ \loop -> pure () >>= \() -> when (jio (FileItemIterator.hasNext iterator)) $ javaIteration (loop) $ do
                fileItemStream <- (fmap (\value_ -> javaCast value_ :: FileItemStream.FileItemStream) (FileItemIterator.next iterator))
                Control.Monad.void (HttpFileUploadUtil.log fileItemStream)
                fileItem <- (AbFileItem.new_3 (jio (FileItemStream.getName fileItemStream)) (jio (FileItemStream.getFieldName fileItemStream)) (jio (FileItemUtil.getBytes ((jio (FileItemUtil.getInstance))) fileItemStream)))
                Control.Monad.void (JavaList.add items fileItem)
            javaReturn (items)


-- throws Exception
getFileItemList :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemList object_ a1 = jmethod object_ "getFileItemList" (\() -> (getFileItemList_impl (javaCast object_ :: AbFileUploadFactory))) () a1

getFileItemList_super :: (JavaObjectClass this_) => this_ -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemList_super object_ a1 = (getFileItemList_impl (javaCast object_ :: AbFileUploadFactory)) a1

getFileItemList_impl :: AbFileUploadFactory -> HttpServletRequest.HttpServletRequest -> IO (JavaList.JavaList)
getFileItemList_impl this httpServletRequest = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).hTTPERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this "get()" e)
            javaThrow (e)
            ) $ do
            abFileUpload <- (AbFileUpload.new_1 (javaCast (jio (AbFileItemFactory.new_))))
            javaReturn =<< (AbFileUpload.parseRequest abFileUpload httpServletRequest)



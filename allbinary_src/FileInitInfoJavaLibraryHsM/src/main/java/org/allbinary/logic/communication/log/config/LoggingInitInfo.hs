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
-- package org.allbinary.logic.communication.log.config
module LoggingInitInfo where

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
import qualified LogConfigsData -- same package or java.lang
import qualified LogConfigData -- same package or java.lang
import qualified LogConfig -- same package or java.lang
import qualified DomSearchHelper -- org.allbinary.data.tree.dom.DomSearchHelper
import qualified DomDocumentHelper -- org.allbinary.data.tree.dom.document.DomDocumentHelper
import qualified XmlDocumentHelper -- org.allbinary.data.tree.dom.document.XmlDocumentHelper
import qualified PATH_GLOBALS -- org.allbinary.globals.PATH_GLOBALS
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified AbFileLocalInputStream -- org.allbinary.logic.io.AbFileLocalInputStream
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified NodeList -- org.w3c.dom.NodeList

default (Int, Int64, Double)

data LoggingInitInfo = LoggingInitInfo
    { header_ :: JavaHeader
    }

instance JavaNull LoggingInitInfo where
    javaNull = javaNullRecord "LoggingInitInfo"

instance JavaEquals LoggingInitInfo where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq LoggingInitInfo where
    (==) = jrecordEquals

instance JavaObjectClass LoggingInitInfo where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.log.config.LoggingInitInfo"

iNITFILENAME :: String
iNITFILENAME = "logConfig.xml"

pACKAGE :: String
pACKAGE = (jget ((jio (PATH_GLOBALS.getInstance))).iNIT_PATH)

logConfigInfoList :: IORef (BasicArrayList.BasicArrayList)
{-# NOINLINE logConfigInfoList #-}
logConfigInfoList = unsafePerformIO (newIORef (javaNull))

hasRead :: IORef (Bool)
{-# NOINLINE hasRead #-}
hasRead = unsafePerformIO (newIORef (False))

newRecord_ :: IO LoggingInitInfo
newRecord_ = do
    header_ <- newJavaHeader
    let this = LoggingInitInfo header_
    jregisterLevel header_ this
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "getNumberOfLogConfigs" (\() -> getNumberOfLogConfigs_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    pure this

initFields_ :: LoggingInitInfo -> IO ()
initFields_ this = do
    pure ()

new_ :: IO LoggingInitInfo
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: LoggingInitInfo -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getDoc :: IO (Document.Document)
getDoc = do
        path <- jpure (((jio (URLGLOBALS.getWebappPath)) ++ LoggingInitInfo.pACKAGE))
        fILEABPATH <- (AbPath.new_2 path iNITFILENAME)
        file <- (AbFile.createAbFileFromAbPath fILEABPATH)
        document <- (fmap (\value_ -> javaCast value_ :: Document.Document) (DomDocumentHelper.create_j1 (jio (AbFileLocalInputStream.new_1 file))))
        jpure (document)


-- throws Exception
write :: IO (())
write = do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            jset LoggingInitInfo.hasRead (False)
        pure ()


-- throws Exception
read :: IO (())
read = do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            document <- (LoggingInitInfo.getDoc)
            logConfigsNodeList <- (Document.getElementsByTagName document (jget ((jio (LogConfigsData.getInstance))).nAME))
            logConfigsNode <- (NodeList.item logConfigsNodeList 0)
            logConfigNodeVector <- (DomSearchHelper.getAllNodes (jget ((jio (LogConfigData.getInstance))).nAME) (jio (Node.getChildNodes logConfigsNode)))
            assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            jset LoggingInitInfo.logConfigInfoList (assignedValue)
            size <- (BasicArrayList.size logConfigNodeVector)
            forM_ [0 .. size - 1] $ \i -> javaIteration (pure ()) $ do
                node <- jpure ((javaCast (jio (BasicArrayList.get logConfigNodeVector i)) :: Node.Node))
                logConfigInfo <- (LogConfig.new_1 node)
                Control.Monad.void (BasicArrayList.add ((jget LoggingInitInfo.logConfigInfoList)) logConfigInfo)
        pure ()


setHasRead :: Bool -> IO (())
setHasRead value = do
        jset LoggingInitInfo.hasRead (value)
        pure ()


-- throws Exception
updateIfNeeded :: IO (())
updateIfNeeded = do
        when (Prelude.not (jget LoggingInitInfo.hasRead)) $ do
            Control.Monad.void (LoggingInitInfo.read)
            jset LoggingInitInfo.hasRead (True)
            when ((jget LoggingInitInfo.logConfigInfoList) == javaNull) $ do
                javaThrow ((JavaException "Exception" "Read Failed"))
        pure ()


isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: LoggingInitInfo))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: LoggingInitInfo))

isValid_impl :: LoggingInitInfo -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaReturn (False :: Bool)
            ) $ do
            javaReturn (True :: Bool)


set :: BasicArrayList.BasicArrayList -> IO (())
set logConfigInfoVector = do
        jset LoggingInitInfo.logConfigInfoList (logConfigInfoVector)
        pure ()


-- throws Exception
get :: IO (BasicArrayList.BasicArrayList)
get = do
        Control.Monad.void (LoggingInitInfo.updateIfNeeded)
        jpure ((jget LoggingInitInfo.logConfigInfoList))


-- throws Exception
getTypeNameList :: IO (BasicArrayList.BasicArrayList)
getTypeNameList = do
        Control.Monad.void (LoggingInitInfo.updateIfNeeded)
        allLogTypeVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        size <- (BasicArrayList.size ((jget LoggingInitInfo.logConfigInfoList)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            logConfigInfo <- jpure ((javaCast (jindex ((jget ((jget LoggingInitInfo.logConfigInfoList)).objectArray)) (index)) :: LogConfig.LogConfig))
            logTypeVector <- (LogConfig.getTypeVector logConfigInfo)
            when (jio (LogConfig.isEnabled logConfigInfo)) $ do
                Control.Monad.void (BasicArrayList.addAllList allLogTypeVector logTypeVector)
        jpure (allLogTypeVector)


-- throws Exception
getTypeList :: IO (BasicArrayList.BasicArrayList)
getTypeList = do
        Control.Monad.void (LoggingInitInfo.updateIfNeeded)
        allLogTypeVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
        size <- (BasicArrayList.size ((jget LoggingInitInfo.logConfigInfoList)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            logConfigInfo <- jpure ((javaCast (jindex ((jget ((jget LoggingInitInfo.logConfigInfoList)).objectArray)) (index)) :: LogConfig.LogConfig))
            logTypeVector <- (LogConfig.getTypeVector logConfigInfo)
            when (jio (LogConfig.isEnabled logConfigInfo)) $ do
                Control.Monad.void (BasicArrayList.addAllList allLogTypeVector logTypeVector)
        jpure (allLogTypeVector)


-- throws Exception
getNumberOfLogConfigs :: (JavaObjectClass this_) => this_ -> IO (Int)
getNumberOfLogConfigs object_ = jmethod object_ "getNumberOfLogConfigs" (\() -> (getNumberOfLogConfigs_impl (javaCast object_ :: LoggingInitInfo))) ()

getNumberOfLogConfigs_super :: (JavaObjectClass this_) => this_ -> IO (Int)
getNumberOfLogConfigs_super object_ = (getNumberOfLogConfigs_impl (javaCast object_ :: LoggingInitInfo))

getNumberOfLogConfigs_impl :: LoggingInitInfo -> IO (Int)
getNumberOfLogConfigs_impl this = do
        (BasicArrayList.size ((jget LoggingInitInfo.logConfigInfoList)))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: LoggingInitInfo))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: LoggingInitInfo))

toString_impl :: LoggingInitInfo -> IO (String)
toString_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaReturn ("Error")
            ) $ do
            document <- (LoggingInitInfo.getDoc)
            javaReturn =<< (XmlDocumentHelper.toString document)



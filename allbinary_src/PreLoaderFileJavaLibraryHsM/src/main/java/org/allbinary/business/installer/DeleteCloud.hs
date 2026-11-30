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
-- package org.allbinary.business.installer
module DeleteCloud where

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
import qualified URLGLOBALS -- org.allbinary.globals.URLGLOBALS
import qualified FileUploadData -- org.allbinary.logic.communication.http.file.upload.FileUploadData
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbIOSystem -- org.allbinary.logic.io.AbIOSystem
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified Directory -- org.allbinary.logic.io.file.directory.Directory
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data DeleteCloud = DeleteCloud
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull DeleteCloud where
    javaNull = javaNullRecord "DeleteCloud"

instance JavaEquals DeleteCloud where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DeleteCloud where
    (==) = jrecordEquals

instance JavaObjectClass DeleteCloud where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.installer.DeleteCloud"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" DeleteCloud a where
    jfieldOf object = object.logUtil

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO DeleteCloud
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    let this = DeleteCloud header_ logUtil
    jregisterLevel header_ this
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    pure this

initFields_ :: DeleteCloud -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO DeleteCloud
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DeleteCloud -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


delete :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Bool)
delete object_ a1 a2 a3 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: DeleteCloud))) () a1 a2 a3

delete_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Bool)
delete_super object_ a1 a2 a3 = (delete_impl (javaCast object_ :: DeleteCloud)) a1 a2 a3

delete_impl :: DeleteCloud -> String -> Int -> Int -> IO (Bool)
delete_impl this prePath current total = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Unable to copy installer files into cloud" this "initialize()" e)
            javaReturn (False :: Bool)
            ) $ do
            when (jio (AbIOSystem.isType ((jio (AbIOSystem.getInstance))) "com.vobject.appengine.java.io")) $ do
                stringBuffer <- (StringMaker.new_)
                Control.Monad.void (StringMaker.append stringBuffer (jio (URLGLOBALS.getWebappPath)))
                Control.Monad.void (StringMaker.append stringBuffer prePath)
                path <- (AbPath.new_2 (jio (StringMaker.toString stringBuffer)) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
                file <- (AbFile.createAbFileFromAbPath path)
                fileBasicArrayList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (Directory.search_j2 ((jio (Directory.getInstance))) file True))
                size <- (BasicArrayList.size fileBasicArrayList)
                Control.Monad.void (StringMaker.delete stringBuffer 0 (jio (StringMaker.length stringBuffer)))
                Control.Monad.void (StringMaker.append stringBuffer "Searched: ")
                Control.Monad.void (StringMaker.append stringBuffer (jio (AbPath.toFileSystemString path)))
                Control.Monad.void (StringMaker.append stringBuffer " BasicArrayList: ")
                Control.Monad.void (StringMaker.appendint stringBuffer size)
                portion <- jpure (((size `quot` total) + 1))
                start <- jpure ((portion * current))
                end <- newIORef =<< jpure ((start + portion) :: Int)
                when ((jget end) > size) $ do
                    jset end (size)
                Control.Monad.void (StringMaker.append stringBuffer " Section: ")
                Control.Monad.void (StringMaker.appendint stringBuffer start)
                Control.Monad.void (StringMaker.append stringBuffer " - ")
                Control.Monad.void (StringMaker.appendint stringBuffer (jget end))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString stringBuffer)) this "initialize()")
                nextFile <- newIORef =<< jpure (javaNull)
                forM_ [start .. (jget end) - 1] $ \index -> javaIteration (pure ()) $ do
                    jset nextFile ((javaCast (jio (BasicArrayList.get fileBasicArrayList index)) :: AbFile.AbFile))
                    Control.Exception.handle (\(e :: JavaException) -> do
                        pure ()
                        ) $ do
                        when ((jstringIndexOf (jio (AbFile.getPath ((jget nextFile)))) (jget ((jio (FileUploadData.getInstance))).fILE) 0) < 0) $ do
                            Control.Monad.void (AbFile.delete ((jget nextFile)))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Deleted Files From Cloud" this "initialize()")
            javaReturn (True :: Bool)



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
-- package org.allbinary.logic.io
module SmallDelete where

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
import qualified DataOutputStream -- java.io.DataOutputStream
import qualified FileOutputStream -- java.io.FileOutputStream
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbFileSystem -- org.allbinary.logic.io.file.AbFileSystem
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data SmallDelete = SmallDelete
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , fileName :: IORef (String)
    , string :: IORef (String)
    }

instance JavaNull SmallDelete where
    javaNull = javaNullRecord "SmallDelete"

instance JavaEquals SmallDelete where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq SmallDelete where
    (==) = jrecordEquals

instance JavaObjectClass SmallDelete where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.SmallDelete"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" SmallDelete a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" SmallDelete a where
    jfieldOf object = object.commonStrings

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fileName" SmallDelete a where
    jfieldOf object = object.fileName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "string" SmallDelete a where
    jfieldOf object = object.string

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO SmallDelete
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    fileName <- newIORef ""
    string <- newIORef ""
    let this = SmallDelete header_ logUtil commonStrings fileName string
    jregisterLevel header_ this
    jregisterMethod header_ "deleteAtStart" (\() -> deleteAtStart_impl this)
    jregisterMethod header_ "deleteBetween" (\() -> deleteBetween_impl this)
    pure this

initFields_ :: SmallDelete -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: String -> IO SmallDelete
new_1 fileName = do
    this <- newRecord_
    init_1 this fileName
    pure this

init_1 :: SmallDelete -> String -> IO ()
init_1 this fileName = do
        initFields_ this
        jset (this).fileName (fileName)
        assignedValue <- (AbFileSystem.readAsString_j1 ((jio (AbFileSystem.getInstance))) fileName)
        jset (this).string (assignedValue)
        pure ()


deleteAtStart :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
deleteAtStart object_ a1 a2 = jmethod object_ "deleteAtStart" (\() -> (deleteAtStart_impl (javaCast object_ :: SmallDelete))) () a1 a2

deleteAtStart_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (Bool)
deleteAtStart_super object_ a1 a2 = (deleteAtStart_impl (javaCast object_ :: SmallDelete)) a1 a2

deleteAtStart_impl :: SmallDelete -> String -> String -> IO (Bool)
deleteAtStart_impl this start end = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).iDLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "deleteAtStart" e)
            javaReturn (False :: Bool)
            ) $ do
            beginIndex <- newIORef =<< jpure (0 :: Int)
            endIndex <- newIORef =<< jpure (0 :: Int)
            jset beginIndex ((jstringIndexOf (jget (this).string) start 0))
            jset endIndex ((jstringIndexOf (jget (this).string) end 0))
            when ((((((jget endIndex) > (jget beginIndex)) && ((jget beginIndex) >= 0)) && ((jget endIndex) >= 0)) && ((jget beginIndex) < 10)) && ((jget endIndex) < 525)) $ do
                text <- jpure ((Prelude.take (((Prelude.length (jget (this).string))) - ((jget endIndex))) (Prelude.drop ((jget endIndex)) (jget (this).string))))
                idFile <- (FileOutputStream.new_1 (jget (this).fileName))
                idOutData <- (DataOutputStream.new_1 idFile)
                Control.Monad.void (DataOutputStream.writeBytes idOutData text)
                javaReturn (True :: Bool)
            javaReturn (False :: Bool)


deleteBetween :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Bool)
deleteBetween object_ a1 a2 a3 = jmethod object_ "deleteBetween" (\() -> (deleteBetween_impl (javaCast object_ :: SmallDelete))) () a1 a2 a3

deleteBetween_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> IO (Bool)
deleteBetween_super object_ a1 a2 a3 = (deleteBetween_impl (javaCast object_ :: SmallDelete)) a1 a2 a3

deleteBetween_impl :: SmallDelete -> String -> String -> String -> IO (Bool)
deleteBetween_impl this start end newText = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).iDLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "deleteAtStart" e)
            javaReturn (False :: Bool)
            ) $ do
            beginIndex <- newIORef =<< jpure (0 :: Int)
            endIndex <- newIORef =<< jpure (0 :: Int)
            jset beginIndex ((jstringIndexOf (jget (this).string) start 0))
            jset endIndex ((jstringIndexOf (jget (this).string) end 0))
            when ((((((jget endIndex) > (jget beginIndex)) && ((jget beginIndex) >= 0)) && ((jget endIndex) >= 0)) && ((jget beginIndex) < 50)) && ((jget endIndex) < 425)) $ do
                newStart <- jpure ((Prelude.take (((jget beginIndex)) - (0)) (Prelude.drop (0) (jget (this).string))))
                text <- jpure ((Prelude.take (((Prelude.length (jget (this).string))) - (((jget endIndex) + (Prelude.length end)))) (Prelude.drop (((jget endIndex) + (Prelude.length end))) (jget (this).string))))
                idFile <- (FileOutputStream.new_1 (jget (this).fileName))
                idOutData <- (DataOutputStream.new_1 idFile)
                Control.Monad.void (DataOutputStream.writeBytes idOutData ((newStart ++ newText) ++ text))
                javaReturn (True :: Bool)
            javaReturn (False :: Bool)



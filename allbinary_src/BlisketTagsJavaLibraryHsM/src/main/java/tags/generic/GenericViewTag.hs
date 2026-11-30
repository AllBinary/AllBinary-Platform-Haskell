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
-- package tags.generic
module GenericViewTag (module GenericViewTag, module TransformTag) where

import TransformTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setOutput, setOutput_super, setOutput_impl, setFile, setFile_super, setFile_impl, logUtil, output, file)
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
import qualified CommonStrings -- same package or java.lang
import qualified HashMap -- same package or java.lang
import qualified TransformInfoTag -- same package or java.lang
import qualified ModifyTag -- same package or java.lang
import qualified HelperTag -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified InputOutputTypeData -- org.allbinary.logic.io.InputOutputTypeData
import qualified TransformTag -- tags.TransformTag
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data GenericViewTag = GenericViewTag
    { header_ :: JavaHeader
    , base :: TransformTag.TransformTag
    , logUtil :: IORef (LogUtil.LogUtil)
    , output :: IORef (String)
    , file :: IORef (String)
    }

instance JavaNull GenericViewTag where
    javaNull = javaNullRecord "GenericViewTag"

instance JavaEquals GenericViewTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GenericViewTag where
    (==) = jrecordEquals

instance JavaObjectClass GenericViewTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.generic.GenericViewTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (TransformTag.TransformTag) a => JavaFieldOf.JFieldOf n GenericViewTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" GenericViewTag a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "output" GenericViewTag a where
    jfieldOf object = object.output

instance (a ~ (String)) => JavaFieldOf.JFieldOf "file" GenericViewTag a where
    jfieldOf object = object.file

newRecord_ :: IO GenericViewTag
newRecord_ = do
    base <- TransformTag.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    output <- newIORef ""
    file <- newIORef ""
    let this = GenericViewTag header_ base logUtil output file
    jregisterLevel header_ this
    jregisterMethod header_ "setOutput" (\() -> setOutput_impl this)
    jregisterMethod header_ "setFile" (\() -> setFile_impl this)
    pure this

initFields_ :: GenericViewTag -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO GenericViewTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GenericViewTag -> IO ()
init_ this = do
        TransformTag.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).jSPTAG))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


setOutput :: (JavaObjectClass this_) => this_ -> String -> IO (())
setOutput object_ a1 = jmethod object_ "setOutput" (\() -> (setOutput_impl (javaCast object_ :: GenericViewTag))) () a1

setOutput_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setOutput_super object_ a1 = (setOutput_impl (javaCast object_ :: GenericViewTag)) a1

setOutput_impl :: GenericViewTag -> String -> IO (())
setOutput_impl this value = do
        jset (this).output (value)
        Control.Monad.void (HashMap.put ((jio (TransformTag.getPropertiesHashMap this))) (jget ((jio (InputOutputTypeData.getInstance))).nAME) (jget (this).output))
        pure ()


setFile :: (JavaObjectClass this_) => this_ -> String -> IO (())
setFile object_ a1 = jmethod object_ "setFile" (\() -> (setFile_impl (javaCast object_ :: GenericViewTag))) () a1

setFile_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setFile_super object_ a1 = (setFile_impl (javaCast object_ :: GenericViewTag)) a1

setFile_impl :: GenericViewTag -> String -> IO (())
setFile_impl this value = do
        jset (this).file (value)
        Control.Monad.void (HashMap.put ((jio (TransformTag.getPropertiesHashMap this))) (jget ((jio (InputOutputTypeData.getInstance))).fILE) (jget (this).file))
        pure ()



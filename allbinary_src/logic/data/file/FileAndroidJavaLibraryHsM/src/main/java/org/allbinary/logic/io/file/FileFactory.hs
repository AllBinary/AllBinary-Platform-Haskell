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
-- package org.allbinary.logic.io.file
module FileFactory where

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
import qualified AbFile -- same package or java.lang
import qualified FileNotFoundException -- java.io.FileNotFoundException
import qualified Context -- android.content.Context
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil

default (Int, Int64, Double)

data FileFactory = FileFactory
    { header_ :: JavaHeader
    , context :: IORef (Context.Context)
    }

instance JavaNull FileFactory where
    javaNull = javaNullRecord "FileFactory"

instance JavaEquals FileFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FileFactory where
    (==) = jrecordEquals

instance JavaObjectClass FileFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.FileFactory"

instance (a ~ (Context.Context)) => JavaFieldOf.JFieldOf "context" FileFactory a where
    jfieldOf object = object.context

sINGLETON :: FileFactory
{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO ((new_1 (jio (ResourceUtil.getContext ((jio (ResourceUtil.getInstance)))))))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO FileFactory
newRecord_ = do
    header_ <- newJavaHeader
    context <- newIORef javaNull
    let this = FileFactory header_ context
    jregisterLevel header_ this
    jregisterMethod header_ "isFile" (\() -> isFile_impl this)
    jregisterMethod header_ "getContext" (\() -> getContext_impl this)
    jregisterMethod header_ "getFile" (\() -> getFile_impl this)
    jregisterMethod header_ "getInstance_2" (\() -> getInstance_j2_impl this)
    pure this

initFields_ :: FileFactory -> IO ()
initFields_ this = do
    pure ()

new_1 :: Context.Context -> IO FileFactory
new_1 context = do
    this <- newRecord_
    init_1 this context
    pure this

init_1 :: FileFactory -> Context.Context -> IO ()
init_1 this context = do
        initFields_ this
        jset (this).context (context)
        pure ()


getInstance_j0 :: IO (FileFactory)
getInstance_j0 = do
        jpure (FileFactory.sINGLETON)


-- throws Exception
isFile :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isFile object_ a1 = jmethod object_ "isFile" (\() -> (isFile_impl (javaCast object_ :: FileFactory))) () a1

isFile_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
isFile_super object_ a1 = (isFile_impl (javaCast object_ :: FileFactory)) a1

isFile_impl :: FileFactory -> String -> IO (Bool)
isFile_impl this path = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaReturn (False :: Bool)
            ) $ do
            Control.Monad.void (Context.openFileInput ((jget (this).context)) path)
            javaReturn (True :: Bool)


getContext :: (JavaObjectClass this_) => this_ -> IO (Context.Context)
getContext object_ = jmethod object_ "getContext" (\() -> (getContext_impl (javaCast object_ :: FileFactory))) ()

getContext_super :: (JavaObjectClass this_) => this_ -> IO (Context.Context)
getContext_super object_ = (getContext_impl (javaCast object_ :: FileFactory))

getContext_impl :: FileFactory -> IO (Context.Context)
getContext_impl this = do
        jpure ((jget (this).context))


-- throws Exception
getFile :: (JavaObjectClass this_) => this_ -> String -> IO (AbFile.AbFile)
getFile object_ a1 = jmethod object_ "getFile" (\() -> (getFile_impl (javaCast object_ :: FileFactory))) () a1

getFile_super :: (JavaObjectClass this_) => this_ -> String -> IO (AbFile.AbFile)
getFile_super object_ a1 = (getFile_impl (javaCast object_ :: FileFactory)) a1

getFile_impl :: FileFactory -> String -> IO (AbFile.AbFile)
getFile_impl this filePath = do
        (AbFile.createAbFileFromRawPath filePath)


-- throws Exception
getInstance_j2 :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (AbFile.AbFile)
getInstance_j2 object_ a1 a2 = jmethod object_ "getInstance_2" (\() -> (getInstance_j2_impl (javaCast object_ :: FileFactory))) () a1 a2

getInstance_j2_super :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (AbFile.AbFile)
getInstance_j2_super object_ a1 a2 = (getInstance_j2_impl (javaCast object_ :: FileFactory)) a1 a2

getInstance_j2_impl :: FileFactory -> AbFile.AbFile -> String -> IO (AbFile.AbFile)
getInstance_j2_impl this file childFilePath = do
        (AbFile.createAbFileWithChild file childFilePath)

-- The Java overloads of getInstance by their parameter count
class JArity_FileFactory_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (FileFactory)) => JArity_FileFactory_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbFile.AbFile), a2 ~ (String), r_ ~ (AbFile.AbFile)) => JArity_FileFactory_getInstance (this_ -> a1 -> a2 -> IO r_) where
    getInstance = getInstance_j2



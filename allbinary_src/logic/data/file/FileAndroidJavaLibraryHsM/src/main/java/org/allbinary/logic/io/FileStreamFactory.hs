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
module FileStreamFactory where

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
import qualified Any -- same package or java.lang
import qualified AbFileInputStream -- same package or java.lang
import qualified AbFileOutputStream -- same package or java.lang
import qualified Context -- android.content.Context
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil

default (Int, Int64, Double)

data FileStreamFactory = FileStreamFactory
    { header_ :: JavaHeader
    , context :: IORef (Any.Any)
    }

instance JavaNull FileStreamFactory where
    javaNull = javaNullRecord "FileStreamFactory"

instance JavaEquals FileStreamFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FileStreamFactory where
    (==) = jrecordEquals

instance JavaObjectClass FileStreamFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.FileStreamFactory"

instance (a ~ (Any.Any)) => JavaFieldOf.JFieldOf "context" FileStreamFactory a where
    jfieldOf object = object.context

{-# NOINLINE sINGLETON #-}
sINGLETON = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO FileStreamFactory
newRecord_ = do
    header_ <- newJavaHeader
    context <- newIORef javaNull
    let this = FileStreamFactory header_ context
    jregisterLevel header_ this
    jregisterMethod header_ "getFileInputStreamInstance" (\() -> getFileInputStreamInstance_impl this)
    jregisterMethod header_ "getFileOutputStreamInstance" (\() -> getFileOutputStreamInstance_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "getContext" (\() -> getContext_impl this)
    pure this

initFields_ :: FileStreamFactory -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (FileStreamFactory)
getInstance = do
        when ((jget FileStreamFactory.sINGLETON) == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_1 (jio (ResourceUtil.getContext ((jio (ResourceUtil.getInstance)))))))
            jset FileStreamFactory.sINGLETON (assignedValue)
        jpure ((javaCast (jget FileStreamFactory.sINGLETON) :: FileStreamFactory))

new_1 :: Context.Context -> IO FileStreamFactory
new_1 context = do
    this <- newRecord_
    init_1 this context
    pure this

init_1 :: FileStreamFactory -> Context.Context -> IO ()
init_1 this context = do
        initFields_ this
        jset (this).context ((jtoObject context))
        pure ()


-- throws Exception
getFileInputStreamInstance :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AbFileInputStream.AbFileInputStream)
getFileInputStreamInstance object_ a1 a2 = jmethod object_ "getFileInputStreamInstance" (\() -> (getFileInputStreamInstance_impl (javaCast object_ :: FileStreamFactory))) () a1 a2

getFileInputStreamInstance_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AbFileInputStream.AbFileInputStream)
getFileInputStreamInstance_super object_ a1 a2 = (getFileInputStreamInstance_impl (javaCast object_ :: FileStreamFactory)) a1 a2

getFileInputStreamInstance_impl :: FileStreamFactory -> String -> String -> IO (AbFileInputStream.AbFileInputStream)
getFileInputStreamInstance_impl this path fileName = do
        (AbFileInputStream.new_1 (jio (Context.openFileInput ((jio (FileStreamFactory.getContext this))) fileName)))


-- throws Exception
getFileOutputStreamInstance :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AbFileOutputStream.AbFileOutputStream)
getFileOutputStreamInstance object_ a1 a2 = jmethod object_ "getFileOutputStreamInstance" (\() -> (getFileOutputStreamInstance_impl (javaCast object_ :: FileStreamFactory))) () a1 a2

getFileOutputStreamInstance_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (AbFileOutputStream.AbFileOutputStream)
getFileOutputStreamInstance_super object_ a1 a2 = (getFileOutputStreamInstance_impl (javaCast object_ :: FileStreamFactory)) a1 a2

getFileOutputStreamInstance_impl :: FileStreamFactory -> String -> String -> IO (AbFileOutputStream.AbFileOutputStream)
getFileOutputStreamInstance_impl this path fileName = do
        context <- (FileStreamFactory.getContext this)
        Control.Monad.void (Context.deleteFile context fileName)
        (AbFileOutputStream.new_1 (jio (Context.openFileOutput context fileName 0)))


-- throws Exception
delete :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
delete object_ a1 a2 = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: FileStreamFactory))) () a1 a2

delete_super :: (JavaObjectClass this_) => this_ -> String -> String -> IO (())
delete_super object_ a1 a2 = (delete_impl (javaCast object_ :: FileStreamFactory)) a1 a2

delete_impl :: FileStreamFactory -> String -> String -> IO (())
delete_impl this path fileName = do
        Control.Monad.void (Context.deleteFile ((jio (FileStreamFactory.getContext this))) fileName)
        pure ()


getContext :: (JavaObjectClass this_) => this_ -> IO (Context.Context)
getContext object_ = jmethod object_ "getContext" (\() -> (getContext_impl (javaCast object_ :: FileStreamFactory))) ()

getContext_super :: (JavaObjectClass this_) => this_ -> IO (Context.Context)
getContext_super object_ = (getContext_impl (javaCast object_ :: FileStreamFactory))

getContext_impl :: FileStreamFactory -> IO (Context.Context)
getContext_impl this = do
        jpure ((javaCast (jget (this).context) :: Context.Context))



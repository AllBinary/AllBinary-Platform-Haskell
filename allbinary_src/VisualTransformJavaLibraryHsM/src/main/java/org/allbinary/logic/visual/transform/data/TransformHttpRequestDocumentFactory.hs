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
module TransformHttpRequestDocumentFactory where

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
import qualified TransformHttpRequestDocument -- same package or java.lang
import qualified TransformDocumentInterface -- same package or java.lang
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified WeblisketSession -- org.allbinary.logic.communication.http.request.session.WeblisketSession

default (Int, Int64, Double)

data TransformHttpRequestDocumentFactory = TransformHttpRequestDocumentFactory
    { header_ :: JavaHeader
    }

instance JavaNull TransformHttpRequestDocumentFactory where
    javaNull = javaNullRecord "TransformHttpRequestDocumentFactory"

instance JavaEquals TransformHttpRequestDocumentFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TransformHttpRequestDocumentFactory where
    (==) = jrecordEquals

instance JavaObjectClass TransformHttpRequestDocumentFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TransformHttpRequestDocumentFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = TransformHttpRequestDocumentFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: TransformHttpRequestDocumentFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TransformHttpRequestDocumentFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TransformHttpRequestDocumentFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- throws Exception
getInstance :: PageContext.PageContext -> WeblisketSession.WeblisketSession -> IO (TransformDocumentInterface.TransformDocumentInterface)
getInstance pageContext weblisketSession = do
        jpure ((javaCast (jio (TransformHttpRequestDocument.new_2 pageContext weblisketSession)) :: TransformDocumentInterface.TransformDocumentInterface))



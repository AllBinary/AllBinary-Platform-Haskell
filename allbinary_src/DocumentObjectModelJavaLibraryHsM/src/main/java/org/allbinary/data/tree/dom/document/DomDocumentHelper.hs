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
-- package org.allbinary.data.tree.dom.document
module DomDocumentHelper where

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
import qualified InputStream -- java.io.InputStream
import qualified StringBufferInputStream -- java.io.StringBufferInputStream
import qualified DocumentBuilder -- javax.xml.parsers.DocumentBuilder
import qualified DocumentBuilderFactory -- javax.xml.parsers.DocumentBuilderFactory
import qualified CommonPhoneStrings -- org.allbinary.string.CommonPhoneStrings
import qualified Document -- org.w3c.dom.Document

default (Int, Int64, Double)

data DomDocumentHelper = DomDocumentHelper
    { header_ :: JavaHeader
    }

instance JavaNull DomDocumentHelper where
    javaNull = javaNullRecord "DomDocumentHelper"

instance JavaEquals DomDocumentHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DomDocumentHelper where
    (==) = jrecordEquals

instance JavaObjectClass DomDocumentHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.dom.document.DomDocumentHelper"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO DomDocumentHelper
newRecord_ = do
    header_ <- newJavaHeader
    let this = DomDocumentHelper header_
    jregisterLevel header_ this
    pure this

initFields_ :: DomDocumentHelper -> IO ()
initFields_ this = do
    pure ()

new_ :: IO DomDocumentHelper
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DomDocumentHelper -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


init :: IO (())
init = do
        commonPhoneStrings <- (CommonPhoneStrings.getInstance)
        Control.Monad.void (pure (javaNull :: String))
        Control.Monad.void (pure (javaNull :: String))
        Control.Monad.void (pure (javaNull :: String))
        lIMIT <- jpure ("500000")
        Control.Monad.void (pure (javaNull :: String))
        Control.Monad.void (pure (javaNull :: String))
        pure ()


create_j0 :: IO (Document.Document)
create_j0 = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaReturn ((javaNull :: Document.Document))
            ) $ do
            factory <- (DocumentBuilderFactory.newInstance)
            builder <- (DocumentBuilderFactory.newDocumentBuilder factory)
            document <- (DocumentBuilder.newDocument builder)
            javaReturn (document)


-- Java overloads of create: calls the overload for the types of the arguments
create_j1 :: (JavaObjectClass o1) => o1 -> IO (Document.Document)
create_j1 a1
    | jisInstanceOf a1 (javaNull :: InputStream.InputStream) = create_j1_overload1 (javaCast a1 :: InputStream.InputStream)
    | jisInstanceOf a1 (javaNull :: String) = create_j1_overload2 (javaCast a1 :: String)
    | otherwise = create_j1_overload2 (javaCast a1 :: String)

-- throws Exception
create_j1_overload1 :: InputStream.InputStream -> IO (Document.Document)
create_j1_overload1 inputStream = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            factory <- (DocumentBuilderFactory.newInstance)
            builder <- (DocumentBuilderFactory.newDocumentBuilder factory)
            document <- (DocumentBuilder.parse builder inputStream)
            javaReturn (document)


-- throws Exception
create_j1_overload2 :: String -> IO (Document.Document)
create_j1_overload2 xmlString = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            javaThrow (e)
            ) $ do
            factory <- (DocumentBuilderFactory.newInstance)
            builder <- (DocumentBuilderFactory.newDocumentBuilder factory)
            document <- (DocumentBuilder.parse builder (jio (StringBufferInputStream.new_1 xmlString)))
            javaReturn (document)

-- The Java overloads of create by their parameter count
class JArity_DomDocumentHelper_create f_ where
    create :: f_
instance (r_ ~ (Document.Document)) => JArity_DomDocumentHelper_create (IO r_) where
    create = create_j0
instance (JavaObjectClass o1, r_ ~ (Document.Document)) => JArity_DomDocumentHelper_create (o1 -> IO r_) where
    create = create_j1



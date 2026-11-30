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
-- package org.allbinary.business.time.created
module TimeCreatedView where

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
import qualified TimeCreated -- same package or java.lang
import qualified EntryData -- org.allbinary.business.entry.EntryData
import qualified DomNodeHelper -- org.allbinary.data.tree.dom.DomNodeHelper
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified ModDomHelper -- org.allbinary.data.tree.dom.ModDomHelper
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node

default (Int, Int64, Double)

-- implements DomNodeInterface
data TimeCreatedView = TimeCreatedView
    { header_ :: JavaHeader
    , timeCreated :: IORef (TimeCreated.TimeCreated)
    }

instance JavaNull TimeCreatedView where
    javaNull = javaNullRecord "TimeCreatedView"

instance JavaEquals TimeCreatedView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TimeCreatedView where
    (==) = jrecordEquals

instance JavaObjectClass TimeCreatedView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.time.created.TimeCreatedView"

instance (a ~ (TimeCreated.TimeCreated)) => JavaFieldOf.JFieldOf "timeCreated" TimeCreatedView a where
    jfieldOf object = object.timeCreated

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TimeCreatedView
newRecord_ = do
    header_ <- newJavaHeader
    timeCreated <- newIORef javaNull
    let this = TimeCreatedView header_ timeCreated
    jregisterLevel header_ this
    DomNodeInterface.registerInterface_ header_
    jregisterMethod header_ "toXmlNode" (\() -> toXmlNode_impl this)
    jregisterMethod header_ "getTimeCreated" (\() -> getTimeCreated_impl this)
    jregisterMethod header_ "setTimeCreated" (\() -> setTimeCreated_impl this)
    pure this

initFields_ :: TimeCreatedView -> IO ()
initFields_ this = do
    pure ()

-- Java overloaded constructors with 1 parameters: call the overload for the types of the arguments
new_1 :: (JavaObjectClass o1) => o1 -> IO TimeCreatedView
new_1 a1
    | jisInstanceOf a1 (javaNull :: TimeCreated.TimeCreated) = new_1_overload1 (javaCast a1 :: TimeCreated.TimeCreated)
    | jisInstanceOf a1 (javaNull :: Node.Node) = new_1_overload2 (javaCast a1 :: Node.Node)
    | otherwise = new_1_overload2 (javaCast a1 :: Node.Node)

init_1 :: (JavaObjectClass o1) => TimeCreatedView -> o1 -> IO ()
init_1 this a1
    | jisInstanceOf a1 (javaNull :: TimeCreated.TimeCreated) = init_1_overload1 this (javaCast a1 :: TimeCreated.TimeCreated)
    | jisInstanceOf a1 (javaNull :: Node.Node) = init_1_overload2 this (javaCast a1 :: Node.Node)
    | otherwise = init_1_overload2 this (javaCast a1 :: Node.Node)


new_1_overload1 :: TimeCreated.TimeCreated -> IO TimeCreatedView
new_1_overload1 timeCreated = do
    this <- newRecord_
    init_1_overload1 this timeCreated
    pure this

init_1_overload1 :: TimeCreatedView -> TimeCreated.TimeCreated -> IO ()
init_1_overload1 this timeCreated = do
        initFields_ this
        Control.Monad.void (TimeCreatedView.setTimeCreated this timeCreated)
        pure ()

new_1_overload2 :: Node.Node -> IO TimeCreatedView
new_1_overload2 node = do
    this <- newRecord_
    init_1_overload2 this node
    pure this

init_1_overload2 :: TimeCreatedView -> Node.Node -> IO ()
init_1_overload2 this node = do
        initFields_ this
        Control.Monad.void (TimeCreatedView.setTimeCreated this (jio (TimeCreated.new_1 (jio (DomNodeHelper.getTextNodeValue_j1 node)))))
        pure ()


-- throws Exception
toXmlNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode object_ a1 = jmethod object_ "toXmlNode" (\() -> (toXmlNode_impl (javaCast object_ :: TimeCreatedView))) () a1

toXmlNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode_super object_ a1 = (toXmlNode_impl (javaCast object_ :: TimeCreatedView)) a1

toXmlNode_impl :: TimeCreatedView -> Document.Document -> IO (Node.Node)
toXmlNode_impl this document = do
        (ModDomHelper.createTextNode document (jget ((jio (EntryData.getInstance))).tIMECREATED) (jio (TimeCreated.toString ((jio (TimeCreatedView.getTimeCreated this))))))


getTimeCreated :: (JavaObjectClass this_) => this_ -> IO (TimeCreated.TimeCreated)
getTimeCreated object_ = jmethod object_ "getTimeCreated" (\() -> (getTimeCreated_impl (javaCast object_ :: TimeCreatedView))) ()

getTimeCreated_super :: (JavaObjectClass this_) => this_ -> IO (TimeCreated.TimeCreated)
getTimeCreated_super object_ = (getTimeCreated_impl (javaCast object_ :: TimeCreatedView))

getTimeCreated_impl :: TimeCreatedView -> IO (TimeCreated.TimeCreated)
getTimeCreated_impl this = do
        jpure ((jget (this).timeCreated))


setTimeCreated :: (JavaObjectClass this_) => this_ -> TimeCreated.TimeCreated -> IO (())
setTimeCreated object_ a1 = jmethod object_ "setTimeCreated" (\() -> (setTimeCreated_impl (javaCast object_ :: TimeCreatedView))) () a1

setTimeCreated_super :: (JavaObjectClass this_) => this_ -> TimeCreated.TimeCreated -> IO (())
setTimeCreated_super object_ a1 = (setTimeCreated_impl (javaCast object_ :: TimeCreatedView)) a1

setTimeCreated_impl :: TimeCreatedView -> TimeCreated.TimeCreated -> IO (())
setTimeCreated_impl this timeCreated = do
        jset (this).timeCreated (timeCreated)
        pure ()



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
-- package org.allbinary.graphics.j2me.workarea.tools.event
module MyGraphicItemEvent (module MyGraphicItemEvent, module EventObject) where

import EventObject hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getSource, getSource_super, getSource_impl, toString, toString_super, toString_impl, getCommand, getCommand_super, getCommand_impl, getTreeNode, getTreeNode_super, getTreeNode_impl, getAngle, getAngle_super, getAngle_impl)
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
import qualified MyGraphicItemEventSource -- same package or java.lang
import qualified MutableTreeNode -- javax.swing.tree.MutableTreeNode
import qualified EventObject -- java.util.EventObject

default (Int, Int64, Double)

data MyGraphicItemEvent = MyGraphicItemEvent
    { header_ :: JavaHeader
    , base :: EventObject.EventObject
    }

instance JavaNull MyGraphicItemEvent where
    javaNull = javaNullRecord "MyGraphicItemEvent"

instance JavaEquals MyGraphicItemEvent where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MyGraphicItemEvent where
    (==) = jrecordEquals

instance JavaObjectClass MyGraphicItemEvent where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (EventObject.EventObject) a => JavaFieldOf.JFieldOf n MyGraphicItemEvent a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO MyGraphicItemEvent
newRecord_ = do
    base <- EventObject.newRecord_
    let header_ = base.header_
    let this = MyGraphicItemEvent header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "getSource" (\() -> getSource_impl this)
    jregisterMethod header_ "toString" (\() -> toString_impl this)
    jregisterMethod header_ "getCommand" (\() -> getCommand_impl this)
    jregisterMethod header_ "getTreeNode" (\() -> getTreeNode_impl this)
    jregisterMethod header_ "getAngle" (\() -> getAngle_impl this)
    pure this

initFields_ :: MyGraphicItemEvent -> IO ()
initFields_ this = do
    pure ()

new_1 :: (JavaObjectClass o1) => o1 -> IO MyGraphicItemEvent
new_1 sourceObject_ = do
    this <- newRecord_
    init_1 this sourceObject_
    pure this

init_1 :: (JavaObjectClass o1) => MyGraphicItemEvent -> o1 -> IO ()
init_1 this sourceObject_ = do
        let source = jtoObject sourceObject_
        EventObject.init_1 this.base (source)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


getSource :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getSource object_ = jmethod object_ "getSource" (\() -> (getSource_impl (javaCast object_ :: MyGraphicItemEvent))) ()

getSource_super :: (JavaObjectClass this_) => this_ -> IO (Any.Any)
getSource_super object_ = (getSource_impl (javaCast object_ :: MyGraphicItemEvent))

getSource_impl :: MyGraphicItemEvent -> IO (Any.Any)
getSource_impl this = do
        (fmap jtoObject (EventObject.getSource_super this.base))


toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> (toString_impl (javaCast object_ :: MyGraphicItemEvent))) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = (toString_impl (javaCast object_ :: MyGraphicItemEvent))

toString_impl :: MyGraphicItemEvent -> IO (String)
toString_impl this = do
        (EventObject.toString_super this.base)


getCommand :: (JavaObjectClass this_) => this_ -> IO (String)
getCommand object_ = jmethod object_ "getCommand" (\() -> (getCommand_impl (javaCast object_ :: MyGraphicItemEvent))) ()

getCommand_super :: (JavaObjectClass this_) => this_ -> IO (String)
getCommand_super object_ = (getCommand_impl (javaCast object_ :: MyGraphicItemEvent))

getCommand_impl :: MyGraphicItemEvent -> IO (String)
getCommand_impl this = do
        myEventSource <- jpure ((javaCast (jio (MyGraphicItemEvent.getSource this)) :: MyGraphicItemEventSource.MyGraphicItemEventSource))
        (MyGraphicItemEventSource.getCommand myEventSource)


getTreeNode :: (JavaObjectClass this_) => this_ -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode object_ = jmethod object_ "getTreeNode" (\() -> (getTreeNode_impl (javaCast object_ :: MyGraphicItemEvent))) ()

getTreeNode_super :: (JavaObjectClass this_) => this_ -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode_super object_ = (getTreeNode_impl (javaCast object_ :: MyGraphicItemEvent))

getTreeNode_impl :: MyGraphicItemEvent -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode_impl this = do
        myEventSource <- jpure ((javaCast (jio (MyGraphicItemEvent.getSource this)) :: MyGraphicItemEventSource.MyGraphicItemEventSource))
        (MyGraphicItemEventSource.getTreeNode myEventSource)


getAngle :: (JavaObjectClass this_) => this_ -> IO (Double)
getAngle object_ = jmethod object_ "getAngle" (\() -> (getAngle_impl (javaCast object_ :: MyGraphicItemEvent))) ()

getAngle_super :: (JavaObjectClass this_) => this_ -> IO (Double)
getAngle_super object_ = (getAngle_impl (javaCast object_ :: MyGraphicItemEvent))

getAngle_impl :: MyGraphicItemEvent -> IO (Double)
getAngle_impl this = do
        myEventSource <- jpure ((javaCast (jio (MyGraphicItemEvent.getSource this)) :: MyGraphicItemEventSource.MyGraphicItemEventSource))
        (MyGraphicItemEventSource.getAngle myEventSource)



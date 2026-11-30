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
-- package org.allbinary.graphics.j2me.workarea.canvas.event
module MyCanvasEventSource where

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
import qualified MutableTreeNode -- javax.swing.tree.MutableTreeNode

default (Int, Int64, Double)

data MyCanvasEventSource = MyCanvasEventSource
    { header_ :: JavaHeader
    , command :: IORef (String)
    , treeNode :: IORef (MutableTreeNode.MutableTreeNode)
    , angle :: IORef (Double)
    }

instance JavaNull MyCanvasEventSource where
    javaNull = javaNullRecord "MyCanvasEventSource"

instance JavaEquals MyCanvasEventSource where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MyCanvasEventSource where
    (==) = jrecordEquals

instance JavaObjectClass MyCanvasEventSource where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "command" MyCanvasEventSource a where
    jfieldOf object = object.command

instance (a ~ (MutableTreeNode.MutableTreeNode)) => JavaFieldOf.JFieldOf "treeNode" MyCanvasEventSource a where
    jfieldOf object = object.treeNode

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "angle" MyCanvasEventSource a where
    jfieldOf object = object.angle

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MyCanvasEventSource
newRecord_ = do
    header_ <- newJavaHeader
    command <- newIORef ""
    treeNode <- newIORef javaNull
    angle <- newIORef 0.0
    let this = MyCanvasEventSource header_ command treeNode angle
    jregisterLevel header_ this
    jregisterMethod header_ "getCommand" (\() -> getCommand_impl this)
    jregisterMethod header_ "getTreeNode" (\() -> getTreeNode_impl this)
    jregisterMethod header_ "getAngle" (\() -> getAngle_impl this)
    jregisterMethod header_ "setAngle" (\() -> setAngle_impl this)
    pure this

initFields_ :: MyCanvasEventSource -> IO ()
initFields_ this = do
    jset this.angle (0.0)
    pure ()

new_2 :: String -> MutableTreeNode.MutableTreeNode -> IO MyCanvasEventSource
new_2 command treeNode = do
    this <- newRecord_
    init_2 this command treeNode
    pure this

init_2 :: MyCanvasEventSource -> String -> MutableTreeNode.MutableTreeNode -> IO ()
init_2 this command treeNode = do
        initFields_ this
        jset (this).command (command)
        jset (this).treeNode (treeNode)
        pure ()

new_3 :: String -> Double -> MutableTreeNode.MutableTreeNode -> IO MyCanvasEventSource
new_3 command angle treeNode = do
    this <- newRecord_
    init_3 this command angle treeNode
    pure this

init_3 :: MyCanvasEventSource -> String -> Double -> MutableTreeNode.MutableTreeNode -> IO ()
init_3 this command angle treeNode = do
        initFields_ this
        jset (this).command (command)
        jset (this).treeNode (treeNode)
        Control.Monad.void (MyCanvasEventSource.setAngle this (angle))
        pure ()


getCommand :: (JavaObjectClass this_) => this_ -> IO (String)
getCommand object_ = jmethod object_ "getCommand" (\() -> (getCommand_impl (javaCast object_ :: MyCanvasEventSource))) ()

getCommand_super :: (JavaObjectClass this_) => this_ -> IO (String)
getCommand_super object_ = (getCommand_impl (javaCast object_ :: MyCanvasEventSource))

getCommand_impl :: MyCanvasEventSource -> IO (String)
getCommand_impl this = do
        jpure ((jget (this).command))


getTreeNode :: (JavaObjectClass this_) => this_ -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode object_ = jmethod object_ "getTreeNode" (\() -> (getTreeNode_impl (javaCast object_ :: MyCanvasEventSource))) ()

getTreeNode_super :: (JavaObjectClass this_) => this_ -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode_super object_ = (getTreeNode_impl (javaCast object_ :: MyCanvasEventSource))

getTreeNode_impl :: MyCanvasEventSource -> IO (MutableTreeNode.MutableTreeNode)
getTreeNode_impl this = do
        jpure ((jget (this).treeNode))


getAngle :: (JavaObjectClass this_) => this_ -> IO (Double)
getAngle object_ = jmethod object_ "getAngle" (\() -> (getAngle_impl (javaCast object_ :: MyCanvasEventSource))) ()

getAngle_super :: (JavaObjectClass this_) => this_ -> IO (Double)
getAngle_super object_ = (getAngle_impl (javaCast object_ :: MyCanvasEventSource))

getAngle_impl :: MyCanvasEventSource -> IO (Double)
getAngle_impl this = do
        jpure ((jget (this).angle))


setAngle :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setAngle object_ a1 = jmethod object_ "setAngle" (\() -> (setAngle_impl (javaCast object_ :: MyCanvasEventSource))) () a1

setAngle_super :: (JavaObjectClass this_) => this_ -> Double -> IO (())
setAngle_super object_ a1 = (setAngle_impl (javaCast object_ :: MyCanvasEventSource)) a1

setAngle_impl :: MyCanvasEventSource -> Double -> IO (())
setAngle_impl this angle = do
        jset (this).angle (angle)
        pure ()



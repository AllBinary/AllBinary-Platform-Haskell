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
-- package org.allbinary.input.automation.actions.script
module ProfileActionScriptNodeInterface (module ProfileActionScriptNodeInterface, module DomNodeInterface, module MutableTreeNode) where

import DomNodeInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addCondition, addCondition_super, addCondition_impl, removeCondition, removeCondition_super, removeCondition_impl, toString)
import MutableTreeNode hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addCondition, addCondition_super, addCondition_impl, removeCondition, removeCondition_super, removeCondition_impl, toString)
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
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data ProfileActionScriptNodeInterface = ProfileActionScriptNodeInterface
    { header_ :: JavaHeader
    }

instance JavaNull ProfileActionScriptNodeInterface where
    javaNull = javaNullRecord "ProfileActionScriptNodeInterface"

instance JavaEquals ProfileActionScriptNodeInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ProfileActionScriptNodeInterface where
    (==) = jrecordEquals

instance JavaObjectClass ProfileActionScriptNodeInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface"

fromHeader_ :: JavaHeader -> ProfileActionScriptNodeInterface
fromHeader_ header = ProfileActionScriptNodeInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (ProfileActionScriptNodeInterface header)
    DomNodeInterface.registerInterface_ header
    MutableTreeNode.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


addCondition :: (JavaObjectClass this_) => this_ -> ProfileActionScriptNodeInterface -> IO (())
addCondition object_ a1 = jmethod object_ "addCondition" (\() -> (addCondition_impl (javaCast object_ :: ProfileActionScriptNodeInterface))) () a1

addCondition_super :: (JavaObjectClass this_) => this_ -> ProfileActionScriptNodeInterface -> IO (())
addCondition_super object_ a1 = (addCondition_impl (javaCast object_ :: ProfileActionScriptNodeInterface)) a1

addCondition_impl :: ProfileActionScriptNodeInterface -> ProfileActionScriptNodeInterface -> IO (())
addCondition_impl this profileActionConditionInterface = javaAbstractMethod "addCondition"


removeCondition :: (JavaObjectClass this_) => this_ -> ProfileActionScriptNodeInterface -> IO (())
removeCondition object_ a1 = jmethod object_ "removeCondition" (\() -> (removeCondition_impl (javaCast object_ :: ProfileActionScriptNodeInterface))) () a1

removeCondition_super :: (JavaObjectClass this_) => this_ -> ProfileActionScriptNodeInterface -> IO (())
removeCondition_super object_ a1 = (removeCondition_impl (javaCast object_ :: ProfileActionScriptNodeInterface)) a1

removeCondition_impl :: ProfileActionScriptNodeInterface -> ProfileActionScriptNodeInterface -> IO (())
removeCondition_impl this profileActionConditionInterface = javaAbstractMethod "removeCondition"



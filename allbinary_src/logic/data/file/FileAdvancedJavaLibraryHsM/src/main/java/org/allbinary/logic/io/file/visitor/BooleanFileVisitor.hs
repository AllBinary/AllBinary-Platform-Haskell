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
-- package org.allbinary.logic.io.file.visitor
module BooleanFileVisitor where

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
import qualified PreLogUtil -- org.allbinary.logic.communication.log.PreLogUtil
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified VisitorInterface -- org.allbinary.logic.util.visitor.VisitorInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

-- implements VisitorInterface
data BooleanFileVisitor = BooleanFileVisitor
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , filterStringBasicArrayList :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull BooleanFileVisitor where
    javaNull = javaNullRecord "BooleanFileVisitor"

instance JavaEquals BooleanFileVisitor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BooleanFileVisitor where
    (==) = jrecordEquals

instance JavaObjectClass BooleanFileVisitor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.visitor.BooleanFileVisitor"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" BooleanFileVisitor a where
    jfieldOf object = object.commonStrings

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "filterStringBasicArrayList" BooleanFileVisitor a where
    jfieldOf object = object.filterStringBasicArrayList

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO BooleanFileVisitor
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    filterStringBasicArrayList <- newIORef javaNull
    let this = BooleanFileVisitor header_ commonStrings filterStringBasicArrayList
    jregisterLevel header_ this
    VisitorInterface.registerInterface_ header_
    jregisterMethod header_ "visit_overload1" (\() -> visit_j1_overload1_impl this)
    jregisterMethod header_ "visit_overload2" (\() -> visit_j1_overload2_impl this)
    jregisterMethod header_ "getFilterStringBasicArrayList" (\() -> getFilterStringBasicArrayList_impl this)
    jregisterMethod header_ "setFilterStringBasicArrayList" (\() -> setFilterStringBasicArrayList_impl this)
    jregisterMethod header_ "visit_2" (\() -> visit_j2_impl this)
    pure this

initFields_ :: BooleanFileVisitor -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: BasicArrayList.BasicArrayList -> IO BooleanFileVisitor
new_1 filterStringBasicArrayList = do
    this <- newRecord_
    init_1 this filterStringBasicArrayList
    pure this

init_1 :: BooleanFileVisitor -> BasicArrayList.BasicArrayList -> IO ()
init_1 this filterStringBasicArrayList = do
        initFields_ this
        Control.Monad.void (BooleanFileVisitor.setFilterStringBasicArrayList this filterStringBasicArrayList)
        Control.Monad.void (PreLogUtil.put ("Filter BasicArrayList: " ++ (jio (BasicArrayList.toString ((jio (BooleanFileVisitor.getFilterStringBasicArrayList this)))))) this (jget ((jget (this).commonStrings)).cONSTRUCTOR))
        pure ()


-- Java overloads of visit: calls the overload for the types of the arguments
visit_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (JavaObject)
visit_j1 this a1
    | jisInstanceOf a1 (javaNull :: AbFile.AbFile) = fmap jtoObject (visit_j1_overload2 this (javaCast a1 :: AbFile.AbFile))
    | otherwise = fmap jtoObject (visit_j1_overload1 this a1)

visit_j1_overload1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit_j1_overload1 object_ a1 = jmethod object_ "visit_overload1" (\() -> (visit_j1_overload1_impl (javaCast object_ :: BooleanFileVisitor))) () (jtoObject a1)

visit_j1_overload1_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Any.Any)
visit_j1_overload1_super object_ a1 = (visit_j1_overload1_impl (javaCast object_ :: BooleanFileVisitor)) (jtoObject a1)

visit_j1_overload1_impl :: BooleanFileVisitor -> JavaObject -> IO (Any.Any)
visit_j1_overload1_impl this anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        jpure ((jtoObject (javaCast (jio (BooleanFileVisitor.visit_j1 this (javaCast anyType :: AbFile.AbFile))) :: Any.Any)))


visit_j1_overload2 :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> IO (Bool)
visit_j1_overload2 object_ a1 = jmethod object_ "visit_overload2" (\() -> (visit_j1_overload2_impl (javaCast object_ :: BooleanFileVisitor))) () a1

visit_j1_overload2_super :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> IO (Bool)
visit_j1_overload2_super object_ a1 = (visit_j1_overload2_impl (javaCast object_ :: BooleanFileVisitor)) a1

visit_j1_overload2_impl :: BooleanFileVisitor -> AbFile.AbFile -> IO (Bool)
visit_j1_overload2_impl this file = do
    javaCatchReturn $ do
        list <- (BooleanFileVisitor.getFilterStringBasicArrayList this)
        size <- (BasicArrayList.size list)
        nextFileFilterString <- newIORef =<< jpure ("")
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            jset nextFileFilterString ((javaCast (jio (BasicArrayList.get list index)) :: String))
            when (jio (Any.booleanValue ((jio (BooleanFileVisitor.visit_j2 this file (jget nextFileFilterString)))))) $ do
                javaReturn (True)
        jpure (False)


getFilterStringBasicArrayList :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getFilterStringBasicArrayList object_ = jmethod object_ "getFilterStringBasicArrayList" (\() -> (getFilterStringBasicArrayList_impl (javaCast object_ :: BooleanFileVisitor))) ()

getFilterStringBasicArrayList_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getFilterStringBasicArrayList_super object_ = (getFilterStringBasicArrayList_impl (javaCast object_ :: BooleanFileVisitor))

getFilterStringBasicArrayList_impl :: BooleanFileVisitor -> IO (BasicArrayList.BasicArrayList)
getFilterStringBasicArrayList_impl this = do
        jpure ((jget (this).filterStringBasicArrayList))


setFilterStringBasicArrayList :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setFilterStringBasicArrayList object_ a1 = jmethod object_ "setFilterStringBasicArrayList" (\() -> (setFilterStringBasicArrayList_impl (javaCast object_ :: BooleanFileVisitor))) () a1

setFilterStringBasicArrayList_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
setFilterStringBasicArrayList_super object_ a1 = (setFilterStringBasicArrayList_impl (javaCast object_ :: BooleanFileVisitor)) a1

setFilterStringBasicArrayList_impl :: BooleanFileVisitor -> BasicArrayList.BasicArrayList -> IO (())
setFilterStringBasicArrayList_impl this filterStringBasicArrayList = do
        jset (this).filterStringBasicArrayList (filterStringBasicArrayList)
        pure ()


visit_j2 :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (Bool)
visit_j2 object_ a1 a2 = jmethod object_ "visit_2" (\() -> (visit_j2_impl (javaCast object_ :: BooleanFileVisitor))) () a1 a2

visit_j2_super :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (Bool)
visit_j2_super object_ a1 a2 = (visit_j2_impl (javaCast object_ :: BooleanFileVisitor)) a1 a2

visit_j2_impl :: BooleanFileVisitor -> AbFile.AbFile -> String -> IO (Bool)
visit_j2_impl this file fileNameString = do
        jpure (False)

-- The Java overloads of visit by their parameter count
class JArity_BooleanFileVisitor_visit f_ where
    visit :: f_
instance (JavaObjectClass this_, JavaObjectClass o1, r_ ~ (JavaObject)) => JArity_BooleanFileVisitor_visit (this_ -> o1 -> IO r_) where
    visit = visit_j1
instance (JavaObjectClass this_, a1 ~ (AbFile.AbFile), a2 ~ (String), r_ ~ (Bool)) => JArity_BooleanFileVisitor_visit (this_ -> a1 -> a2 -> IO r_) where
    visit = visit_j2



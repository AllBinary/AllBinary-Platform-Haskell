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
module IncludeFileExtensionsBooleanFileVisitor (module IncludeFileExtensionsBooleanFileVisitor, module BooleanFileVisitor) where

import BooleanFileVisitor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, visit_j1, visit_j1_super, visit_j1_impl, visit, visit_j2, visit_j2_super, visit_j2_impl, visit)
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
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BooleanFileVisitor

default (Int, Int64, Double)

data IncludeFileExtensionsBooleanFileVisitor = IncludeFileExtensionsBooleanFileVisitor
    { header_ :: JavaHeader
    , base :: BooleanFileVisitor.BooleanFileVisitor
    }

instance JavaNull IncludeFileExtensionsBooleanFileVisitor where
    javaNull = javaNullRecord "IncludeFileExtensionsBooleanFileVisitor"

instance JavaEquals IncludeFileExtensionsBooleanFileVisitor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq IncludeFileExtensionsBooleanFileVisitor where
    (==) = jrecordEquals

instance JavaObjectClass IncludeFileExtensionsBooleanFileVisitor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BooleanFileVisitor.BooleanFileVisitor) a => JavaFieldOf.JFieldOf n IncludeFileExtensionsBooleanFileVisitor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO IncludeFileExtensionsBooleanFileVisitor
newRecord_ = do
    base <- BooleanFileVisitor.newRecord_
    let header_ = base.header_
    let this = IncludeFileExtensionsBooleanFileVisitor header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "visit" (\() -> visit_j1_impl this)
    jregisterMethod header_ "visit_2" (\() -> visit_j2_impl this)
    pure this

initFields_ :: IncludeFileExtensionsBooleanFileVisitor -> IO ()
initFields_ this = do
    pure ()

new_1 :: BasicArrayList.BasicArrayList -> IO IncludeFileExtensionsBooleanFileVisitor
new_1 filterStringBasicArrayList = do
    this <- newRecord_
    init_1 this filterStringBasicArrayList
    pure this

init_1 :: IncludeFileExtensionsBooleanFileVisitor -> BasicArrayList.BasicArrayList -> IO ()
init_1 this filterStringBasicArrayList = do
        BooleanFileVisitor.init_1 this.base (filterStringBasicArrayList)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


visit_j1 :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> IO (Bool)
visit_j1 object_ a1 = jmethod object_ "visit" (\() -> (visit_j1_impl (javaCast object_ :: IncludeFileExtensionsBooleanFileVisitor))) () a1

visit_j1_super :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> IO (Bool)
visit_j1_super object_ a1 = (visit_j1_impl (javaCast object_ :: IncludeFileExtensionsBooleanFileVisitor)) a1

visit_j1_impl :: IncludeFileExtensionsBooleanFileVisitor -> AbFile.AbFile -> IO (Bool)
visit_j1_impl this file = do
    javaCatchReturn $ do
        when ((jio (BasicArrayList.size ((jio (BooleanFileVisitor.getFilterStringBasicArrayList this))))) == 0) $ do
            javaReturn (False)
        (BooleanFileVisitor.visit_j1_overload2_super this.base file)


visit_j2 :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (Bool)
visit_j2 object_ a1 a2 = jmethod object_ "visit_2" (\() -> (visit_j2_impl (javaCast object_ :: IncludeFileExtensionsBooleanFileVisitor))) () a1 a2

visit_j2_super :: (JavaObjectClass this_) => this_ -> AbFile.AbFile -> String -> IO (Bool)
visit_j2_super object_ a1 a2 = (visit_j2_impl (javaCast object_ :: IncludeFileExtensionsBooleanFileVisitor)) a1 a2

visit_j2_impl :: IncludeFileExtensionsBooleanFileVisitor -> AbFile.AbFile -> String -> IO (Bool)
visit_j2_impl this file fileNameString = do
    javaCatchReturn $ do
        fileNameAndExtension <- (AbFile.getPath file)
        when ((Prelude.length fileNameAndExtension) > (Prelude.length fileNameString)) $ do
            startIndex <- jpure (((Prelude.length fileNameAndExtension) - (Prelude.length fileNameString)))
            fileName <- jpure ((Prelude.drop startIndex fileNameAndExtension))
            when ((Prelude.fromEnum (Prelude.compare fileName fileNameString) - 1) == 0) $ do
                javaReturn (True)
        jpure (False)

-- The Java overloads of visit by their parameter count
class JArity_IncludeFileExtensionsBooleanFileVisitor_visit f_ where
    visit :: f_
instance (JavaObjectClass this_, a1 ~ (AbFile.AbFile), r_ ~ (Bool)) => JArity_IncludeFileExtensionsBooleanFileVisitor_visit (this_ -> a1 -> IO r_) where
    visit = visit_j1
instance (JavaObjectClass this_, a1 ~ (AbFile.AbFile), a2 ~ (String), r_ ~ (Bool)) => JArity_IncludeFileExtensionsBooleanFileVisitor_visit (this_ -> a1 -> a2 -> IO r_) where
    visit = visit_j2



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
-- package org.allbinary.game.input
module MotionLaptopGameInputMapping (module MotionLaptopGameInputMapping, module PCGameInputMapping) where

import PCGameInputMapping hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getDefault, getDefault_super, getDefault_impl)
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
import qualified MotionLaptopDefaultGameInputMapping -- same package or java.lang
import qualified InputToGameKeyMapping -- org.allbinary.game.input.mapping.InputToGameKeyMapping
import qualified PCGameInputMapping

default (Int, Int64, Double)

data MotionLaptopGameInputMapping = MotionLaptopGameInputMapping
    { header_ :: JavaHeader
    , base :: PCGameInputMapping.PCGameInputMapping
    }

instance JavaNull MotionLaptopGameInputMapping where
    javaNull = javaNullRecord "MotionLaptopGameInputMapping"

instance JavaEquals MotionLaptopGameInputMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MotionLaptopGameInputMapping where
    (==) = jrecordEquals

instance JavaObjectClass MotionLaptopGameInputMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.MotionLaptopGameInputMapping"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PCGameInputMapping.PCGameInputMapping) a => JavaFieldOf.JFieldOf n MotionLaptopGameInputMapping a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO MotionLaptopGameInputMapping
newRecord_ = do
    base <- PCGameInputMapping.newRecord_
    let header_ = base.header_
    let this = MotionLaptopGameInputMapping header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "getDefault" (\() -> getDefault_impl this)
    pure this

initFields_ :: MotionLaptopGameInputMapping -> IO ()
initFields_ this = do
    pure ()

new_ :: IO MotionLaptopGameInputMapping
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MotionLaptopGameInputMapping -> IO ()
init_ this = do
    PCGameInputMapping.init_ this.base
    initFields_ this


getDefault :: (JavaObjectClass this_) => this_ -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getDefault object_ = jmethod object_ "getDefault" (\() -> (getDefault_impl (javaCast object_ :: MotionLaptopGameInputMapping))) ()

getDefault_super :: (JavaObjectClass this_) => this_ -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getDefault_super object_ = (getDefault_impl (javaCast object_ :: MotionLaptopGameInputMapping))

getDefault_impl :: MotionLaptopGameInputMapping -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getDefault_impl this = do
        (MotionLaptopDefaultGameInputMapping.getInputMapping ((jio (MotionLaptopDefaultGameInputMapping.new_))))



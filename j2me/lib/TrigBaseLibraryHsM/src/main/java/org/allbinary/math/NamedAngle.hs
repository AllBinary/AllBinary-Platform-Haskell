{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.math
module NamedAngle (module NamedAngle, module Angle) where

import Angle hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, name)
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
import qualified JsType -- jsinterop.annotations.JsType
import qualified JsProperty -- jsinterop.annotations.JsProperty
import qualified JsConstructor -- jsinterop.annotations.JsConstructor
import qualified Angle

default (Int, Int64, Double)

data NamedAngle = NamedAngle
    { header_ :: JavaHeader
    , base :: Angle.Angle
    , name :: IORef (String)
    }

instance JavaNull NamedAngle where
    javaNull = javaNullRecord "NamedAngle"

instance JavaEquals NamedAngle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NamedAngle where
    (==) = jrecordEquals

instance JavaObjectClass NamedAngle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.math.NamedAngle"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Angle.Angle) a => JavaFieldOf.JFieldOf n NamedAngle a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "name" NamedAngle a where
    jfieldOf object = object.name

newRecord_ :: IO NamedAngle
newRecord_ = do
    base <- Angle.newRecord_
    let header_ = base.header_
    name <- newIORef ""
    let this = NamedAngle header_ base name
    jregisterLevel header_ this
    pure this

initFields_ :: NamedAngle -> IO ()
initFields_ this = do
    pure ()

new_2 :: Int16 -> String -> IO NamedAngle
new_2 angle name = do
    this <- newRecord_
    init_2 this angle name
    pure this

init_2 :: NamedAngle -> Int16 -> String -> IO ()
init_2 this angle name = do
        Angle.init_1 this.base (angle)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).name (name)
        pure ()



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
-- package org.allbinary.logic.visual.dhtml.html.name
module HtmlNameMathData where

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

default (Int, Int64, Double)

data HtmlNameMathData = HtmlNameMathData
    { header_ :: JavaHeader
    , eQUALS :: IORef (String)
    , pLUS :: IORef (String)
    , mINUS :: IORef (String)
    , dIVIDE :: IORef (String)
    , mULTIPLY :: IORef (String)
    }

instance JavaNull HtmlNameMathData where
    javaNull = javaNullRecord "HtmlNameMathData"

instance JavaEquals HtmlNameMathData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HtmlNameMathData where
    (==) = jrecordEquals

instance JavaObjectClass HtmlNameMathData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eQUALS" HtmlNameMathData a where
    jfieldOf object = object.eQUALS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLUS" HtmlNameMathData a where
    jfieldOf object = object.pLUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mINUS" HtmlNameMathData a where
    jfieldOf object = object.mINUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dIVIDE" HtmlNameMathData a where
    jfieldOf object = object.dIVIDE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mULTIPLY" HtmlNameMathData a where
    jfieldOf object = object.mULTIPLY

instance_ :: HtmlNameMathData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO HtmlNameMathData
newRecord_ = do
    header_ <- newJavaHeader
    eQUALS <- newIORef ""
    pLUS <- newIORef ""
    mINUS <- newIORef ""
    dIVIDE <- newIORef ""
    mULTIPLY <- newIORef ""
    let this = HtmlNameMathData header_ eQUALS pLUS mINUS dIVIDE mULTIPLY
    jregisterLevel header_ this
    pure this

initFields_ :: HtmlNameMathData -> IO ()
initFields_ this = do
    jset this.eQUALS ("_EQUALS_")
    jset this.pLUS ("_PLUS_")
    jset this.mINUS ("_MINUS_")
    jset this.dIVIDE ("_DIVIDE_")
    jset this.mULTIPLY ("_MULTIPLY_")
    pure ()


getInstance :: IO (HtmlNameMathData)
getInstance = do
        jpure (HtmlNameMathData.instance_)

new_ :: IO HtmlNameMathData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: HtmlNameMathData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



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
-- package org.allbinary.logic.visual.transform.template
module XslData where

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

data XslData = XslData
    { header_ :: JavaHeader
    , nAME :: IORef (String)
    , rOOT_IMPORT_URI :: IORef (String)
    }

instance JavaNull XslData where
    javaNull = javaNullRecord "XslData"

instance JavaEquals XslData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq XslData where
    (==) = jrecordEquals

instance JavaObjectClass XslData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.template.XslData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" XslData a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rOOT_IMPORT_URI" XslData a where
    jfieldOf object = object.rOOT_IMPORT_URI

instance_ :: XslData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO XslData
newRecord_ = do
    header_ <- newJavaHeader
    nAME <- newIORef ""
    rOOT_IMPORT_URI <- newIORef ""
    let this = XslData header_ nAME rOOT_IMPORT_URI
    jregisterLevel header_ this
    pure this

initFields_ :: XslData -> IO ()
initFields_ this = do
    jset this.nAME ("XSL_NAME")
    jset this.rOOT_IMPORT_URI ("ROOT_IMPORT_URI")
    pure ()


getInstance :: IO (XslData)
getInstance = do
        jpure (XslData.instance_)

new_ :: IO XslData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: XslData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



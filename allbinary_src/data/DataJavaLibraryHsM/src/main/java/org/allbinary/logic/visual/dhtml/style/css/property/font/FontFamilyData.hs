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
-- package org.allbinary.logic.visual.dhtml.style.css.property.font
module FontFamilyData where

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

data FontFamilyData = FontFamilyData
    { header_ :: JavaHeader
    , nAME :: IORef (String)
    , vALUE :: IORef (String)
    }

instance JavaNull FontFamilyData where
    javaNull = javaNullRecord "FontFamilyData"

instance JavaEquals FontFamilyData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq FontFamilyData where
    (==) = jrecordEquals

instance JavaObjectClass FontFamilyData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" FontFamilyData a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALUE" FontFamilyData a where
    jfieldOf object = object.vALUE

instance_ :: FontFamilyData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO FontFamilyData
newRecord_ = do
    header_ <- newJavaHeader
    nAME <- newIORef ""
    vALUE <- newIORef ""
    let this = FontFamilyData header_ nAME vALUE
    jregisterLevel header_ this
    pure this

initFields_ :: FontFamilyData -> IO ()
initFields_ this = do
    jset this.nAME ("FONT_FAMILY_NAME")
    jset this.vALUE ("font-family")
    pure ()


getInstance :: IO (FontFamilyData)
getInstance = do
        jpure (FontFamilyData.instance_)

new_ :: IO FontFamilyData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: FontFamilyData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



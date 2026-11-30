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
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.title
module TitleData where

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

data TitleData = TitleData
    { header_ :: JavaHeader
    , nAME :: IORef (String)
    , tEXT :: IORef (String)
    , vIEWNAMEKEY :: IORef (String)
    , mAXLEN :: IORef (Int)
    }

instance JavaNull TitleData where
    javaNull = javaNullRecord "TitleData"

instance JavaEquals TitleData where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TitleData where
    (==) = jrecordEquals

instance JavaObjectClass TitleData where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" TitleData a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tEXT" TitleData a where
    jfieldOf object = object.tEXT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIEWNAMEKEY" TitleData a where
    jfieldOf object = object.vIEWNAMEKEY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "mAXLEN" TitleData a where
    jfieldOf object = object.mAXLEN

instance_ :: TitleData
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TitleData
newRecord_ = do
    header_ <- newJavaHeader
    nAME <- newIORef ""
    tEXT <- newIORef ""
    vIEWNAMEKEY <- newIORef ""
    mAXLEN <- newIORef 0
    let this = TitleData header_ nAME tEXT vIEWNAMEKEY mAXLEN
    jregisterLevel header_ this
    pure this

initFields_ :: TitleData -> IO ()
initFields_ this = do
    jset this.nAME ("TITLE_NAME")
    jset this.tEXT ("TITLE_TEXT")
    jset this.vIEWNAMEKEY ("Title")
    jset this.mAXLEN (255)
    pure ()


getInstance :: IO (TitleData)
getInstance = do
        jpure (TitleData.instance_)

new_ :: IO TitleData
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TitleData -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()



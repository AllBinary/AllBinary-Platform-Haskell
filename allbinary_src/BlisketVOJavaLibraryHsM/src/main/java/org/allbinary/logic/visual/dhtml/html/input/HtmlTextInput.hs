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
-- package org.allbinary.logic.visual.dhtml.html.input
module HtmlTextInput (module HtmlTextInput, module HtmlLengthInput) where

import HtmlLengthInput hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified HtmlInputData -- same package or java.lang
import qualified HtmlLengthInput

default (Int, Int64, Double)

data HtmlTextInput = HtmlTextInput
    { header_ :: JavaHeader
    , base :: HtmlLengthInput.HtmlLengthInput
    }

instance JavaNull HtmlTextInput where
    javaNull = javaNullRecord "HtmlTextInput"

instance JavaEquals HtmlTextInput where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HtmlTextInput where
    (==) = jrecordEquals

instance JavaObjectClass HtmlTextInput where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.dhtml.html.input.HtmlTextInput"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HtmlLengthInput.HtmlLengthInput) a => JavaFieldOf.JFieldOf n HtmlTextInput a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO HtmlTextInput
newRecord_ = do
    base <- HtmlLengthInput.newRecord_
    let header_ = base.header_
    let this = HtmlTextInput header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: HtmlTextInput -> IO ()
initFields_ this = do
    pure ()

new_4 :: String -> String -> String -> String -> IO HtmlTextInput
new_4 before name value after = do
    this <- newRecord_
    init_4 this before name value after
    pure this

init_4 :: HtmlTextInput -> String -> String -> String -> String -> IO ()
init_4 this before name value after = do
        HtmlLengthInput.init_5 this.base (before) (jget ((jio (HtmlInputData.getInstance))).tEXT) (name) (value) (after)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (HtmlLengthInput.setSize this (Prelude.fromIntegral (19) :: Int))
        Control.Monad.void (HtmlLengthInput.setMaxLength this (Prelude.fromIntegral (60) :: Int))
        pure ()



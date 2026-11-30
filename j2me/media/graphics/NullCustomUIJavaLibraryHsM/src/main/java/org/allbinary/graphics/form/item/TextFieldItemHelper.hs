{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.form.item
module TextFieldItemHelper where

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

data TextFieldItemHelper = TextFieldItemHelper
    { header_ :: JavaHeader
    }

instance JavaNull TextFieldItemHelper where
    javaNull = javaNullRecord "TextFieldItemHelper"

instance JavaEquals TextFieldItemHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TextFieldItemHelper where
    (==) = jrecordEquals

instance JavaObjectClass TextFieldItemHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.form.item.TextFieldItemHelper"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TextFieldItemHelper
newRecord_ = do
    header_ <- newJavaHeader
    let this = TextFieldItemHelper header_
    jregisterLevel header_ this
    pure this

initFields_ :: TextFieldItemHelper -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TextFieldItemHelper
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TextFieldItemHelper -> IO ()
init_ this = do
    initFields_ this



{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package java.lang
module Deprecated where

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

data Deprecated = Deprecated
    { header_ :: JavaHeader
    }

instance JavaNull Deprecated where
    javaNull = javaNullRecord "Deprecated"

instance JavaEquals Deprecated where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Deprecated where
    (==) = jrecordEquals

instance JavaObjectClass Deprecated where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "java.lang.Deprecated"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO Deprecated
newRecord_ = do
    header_ <- newJavaHeader
    let this = Deprecated header_
    jregisterLevel header_ this
    pure this

initFields_ :: Deprecated -> IO ()
initFields_ this = do
    pure ()

new_ :: IO Deprecated
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: Deprecated -> IO ()
init_ this = do
    initFields_ this



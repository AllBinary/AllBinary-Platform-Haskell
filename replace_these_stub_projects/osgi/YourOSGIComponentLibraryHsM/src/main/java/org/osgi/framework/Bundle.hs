{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.osgi.framework
module Bundle where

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

-- Java interface: the classes that implement it have these functions
data Bundle = Bundle
    { header_ :: JavaHeader
    }

instance JavaNull Bundle where
    javaNull = javaNullRecord "Bundle"

instance JavaEquals Bundle where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq Bundle where
    (==) = jrecordEquals

instance JavaObjectClass Bundle where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.osgi.framework.Bundle"

fromHeader_ :: JavaHeader -> Bundle
fromHeader_ header = Bundle header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (Bundle header)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


getSymbolicName :: (JavaObjectClass this_) => this_ -> IO (String)
getSymbolicName object_ = jmethod object_ "getSymbolicName" (\() -> (getSymbolicName_impl (javaCast object_ :: Bundle))) ()

getSymbolicName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getSymbolicName_super object_ = (getSymbolicName_impl (javaCast object_ :: Bundle))

getSymbolicName_impl :: Bundle -> IO (String)
getSymbolicName_impl this = javaAbstractMethod "getSymbolicName"


-- throws BundleException
start_j0 :: (JavaObjectClass this_) => this_ -> IO (())
start_j0 object_ = jmethod object_ "start" (\() -> (start_j0_impl (javaCast object_ :: Bundle))) ()

start_j0_super :: (JavaObjectClass this_) => this_ -> IO (())
start_j0_super object_ = (start_j0_impl (javaCast object_ :: Bundle))

start_j0_impl :: Bundle -> IO (())
start_j0_impl this = javaAbstractMethod "start"


-- throws BundleException
start_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
start_j1 object_ a1 = jmethod object_ "start_1" (\() -> (start_j1_impl (javaCast object_ :: Bundle))) () a1

start_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
start_j1_super object_ a1 = (start_j1_impl (javaCast object_ :: Bundle)) a1

start_j1_impl :: Bundle -> Int -> IO (())
start_j1_impl this options = javaAbstractMethod "start"

-- The Java overloads of start by their parameter count
class JArity_Bundle_start f_ where
    start :: f_
instance (JavaObjectClass this_, r_ ~ (())) => JArity_Bundle_start (this_ -> IO r_) where
    start = start_j0
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) => JArity_Bundle_start (this_ -> a1 -> IO r_) where
    start = start_j1



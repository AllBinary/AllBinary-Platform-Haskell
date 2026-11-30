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
-- package org.allbinary.logic.io
module NullReader (module NullReader, module Reader) where

import Reader hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, read_j0, read_j0_super, read_j0_impl, read, read_j3, read_j3_super, read_j3_impl, read, ready, ready_super, ready_impl, skip, skip_super, skip_impl, close, close_super, close_impl, nULL_READER)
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
import qualified IOException -- java.io.IOException
import qualified Reader -- java.io.Reader

default (Int, Int64, Double)

data NullReader = NullReader
    { header_ :: JavaHeader
    , base :: Reader.Reader
    }

instance JavaNull NullReader where
    javaNull = javaNullRecord "NullReader"

instance JavaEquals NullReader where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullReader where
    (==) = jrecordEquals

instance JavaObjectClass NullReader where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.NullReader"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (Reader.Reader) a => JavaFieldOf.JFieldOf n NullReader a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

nULL_READER :: NullReader
{-# NOINLINE nULL_READER #-}
nULL_READER = unsafePerformIO ((new_))

newRecord_ :: IO NullReader
newRecord_ = do
    base <- Reader.newRecord_
    let header_ = base.header_
    let this = NullReader header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "read" (\() -> read_j0_impl this)
    jregisterMethod header_ "read_3" (\() -> read_j3_impl this)
    jregisterMethod header_ "ready" (\() -> ready_impl this)
    jregisterMethod header_ "skip" (\() -> skip_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    pure this

initFields_ :: NullReader -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NullReader
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullReader -> IO ()
init_ this = do
    Reader.init_ this.base
    initFields_ this


-- throws IOException
read_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
read_j0 object_ = jmethod object_ "read" (\() -> (read_j0_impl (javaCast object_ :: NullReader))) ()

read_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
read_j0_super object_ = (read_j0_impl (javaCast object_ :: NullReader))

read_j0_impl :: NullReader -> IO (Int)
read_j0_impl this = do
        jpure ((Prelude.negate 1))


-- throws IOException
read_j3 :: (JavaObjectClass this_) => this_ -> JavaArray (Char) -> Int -> Int -> IO (Int)
read_j3 object_ a1 a2 a3 = jmethod object_ "read_3" (\() -> (read_j3_impl (javaCast object_ :: NullReader))) () a1 a2 a3

read_j3_super :: (JavaObjectClass this_) => this_ -> JavaArray (Char) -> Int -> Int -> IO (Int)
read_j3_super object_ a1 a2 a3 = (read_j3_impl (javaCast object_ :: NullReader)) a1 a2 a3

read_j3_impl :: NullReader -> JavaArray (Char) -> Int -> Int -> IO (Int)
read_j3_impl this cbuf off len = do
        jpure ((Prelude.negate 1))

-- The Java overloads of read by their parameter count
class JArity_NullReader_read f_ where
    read :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_NullReader_read (this_ -> IO r_) where
    read = read_j0
instance (JavaObjectClass this_, a1 ~ (JavaArray (Char)), a2 ~ (Int), a3 ~ (Int), r_ ~ (Int)) => JArity_NullReader_read (this_ -> a1 -> a2 -> a3 -> IO r_) where
    read = read_j3


-- throws IOException
ready :: (JavaObjectClass this_) => this_ -> IO (Bool)
ready object_ = jmethod object_ "ready" (\() -> (ready_impl (javaCast object_ :: NullReader))) ()

ready_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
ready_super object_ = (ready_impl (javaCast object_ :: NullReader))

ready_impl :: NullReader -> IO (Bool)
ready_impl this = do
        jpure (False)


-- throws IOException
skip :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
skip object_ a1 = jmethod object_ "skip" (\() -> (skip_impl (javaCast object_ :: NullReader))) () a1

skip_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
skip_super object_ a1 = (skip_impl (javaCast object_ :: NullReader)) a1

skip_impl :: NullReader -> Int64 -> IO (Int64)
skip_impl this n = do
        jpure (0)


close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: NullReader))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: NullReader))

close_impl :: NullReader -> IO (())
close_impl this = do
        pure ()



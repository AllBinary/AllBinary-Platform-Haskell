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
-- package org.allbinary.logic.io
module AbFileInputStream (module AbFileInputStream, module InputStream) where

import InputStream hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, mark, mark_super, mark_impl, markSupported, markSupported_super, markSupported_impl, reset, reset_super, reset_impl, available, available_super, available_impl, close, close_super, close_impl, getChannel, getChannel_super, getChannel_impl, read_j0, read_j0_super, read_j0_impl, read, read_j1, read_j1_super, read_j1_impl, read, read_j3, read_j3_super, read_j3_impl, read, skip, skip_super, skip_impl, fileInputStream)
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
import qualified FileInputStream -- java.io.FileInputStream
import qualified FileNotFoundException -- java.io.FileNotFoundException
import qualified IOException -- java.io.IOException
import qualified InputStream -- java.io.InputStream
import qualified FileChannel -- java.nio.channels.FileChannel

default (Int, Int64, Double)

data AbFileInputStream = AbFileInputStream
    { header_ :: JavaHeader
    , base :: InputStream.InputStream
    , fileInputStream :: IORef (FileInputStream.FileInputStream)
    }

instance JavaNull AbFileInputStream where
    javaNull = javaNullRecord "AbFileInputStream"

instance JavaEquals AbFileInputStream where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AbFileInputStream where
    (==) = jrecordEquals

instance JavaObjectClass AbFileInputStream where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.AbFileInputStream"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (InputStream.InputStream) a => JavaFieldOf.JFieldOf n AbFileInputStream a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (FileInputStream.FileInputStream)) => JavaFieldOf.JFieldOf "fileInputStream" AbFileInputStream a where
    jfieldOf object = object.fileInputStream

newRecord_ :: IO AbFileInputStream
newRecord_ = do
    base <- InputStream.newRecord_
    let header_ = base.header_
    fileInputStream <- newIORef javaNull
    let this = AbFileInputStream header_ base fileInputStream
    jregisterLevel header_ this
    jregisterMethod header_ "mark" (\() -> mark_impl this)
    jregisterMethod header_ "markSupported" (\() -> markSupported_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "available" (\() -> available_impl this)
    jregisterMethod header_ "close" (\() -> close_impl this)
    jregisterMethod header_ "getChannel" (\() -> getChannel_impl this)
    jregisterMethod header_ "read" (\() -> read_j0_impl this)
    jregisterMethod header_ "read_1" (\() -> read_j1_impl this)
    jregisterMethod header_ "read_3" (\() -> read_j3_impl this)
    jregisterMethod header_ "skip" (\() -> skip_impl this)
    pure this

initFields_ :: AbFileInputStream -> IO ()
initFields_ this = do
    pure ()

new_1 :: FileInputStream.FileInputStream -> IO AbFileInputStream
new_1 fileInputStream = do
    this <- newRecord_
    init_1 this fileInputStream
    pure this

init_1 :: AbFileInputStream -> FileInputStream.FileInputStream -> IO ()
init_1 this fileInputStream = do
        InputStream.init_ this.base
        initFields_ this
        jset (this).fileInputStream (fileInputStream)
        pure ()


mark :: (JavaObjectClass this_) => this_ -> Int -> IO (())
mark object_ a1 = jmethod object_ "mark" (\() -> (mark_impl (javaCast object_ :: AbFileInputStream))) () a1

mark_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
mark_super object_ a1 = (mark_impl (javaCast object_ :: AbFileInputStream)) a1

mark_impl :: AbFileInputStream -> Int -> IO (())
mark_impl this readlimit = do
        Control.Monad.void (FileInputStream.mark ((jget (this).fileInputStream)) readlimit)
        pure ()


markSupported :: (JavaObjectClass this_) => this_ -> IO (Bool)
markSupported object_ = jmethod object_ "markSupported" (\() -> (markSupported_impl (javaCast object_ :: AbFileInputStream))) ()

markSupported_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
markSupported_super object_ = (markSupported_impl (javaCast object_ :: AbFileInputStream))

markSupported_impl :: AbFileInputStream -> IO (Bool)
markSupported_impl this = do
        (FileInputStream.markSupported ((jget (this).fileInputStream)))


-- throws IOException
reset :: (JavaObjectClass this_) => this_ -> IO (())
reset object_ = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: AbFileInputStream))) ()

reset_super :: (JavaObjectClass this_) => this_ -> IO (())
reset_super object_ = (reset_impl (javaCast object_ :: AbFileInputStream))

reset_impl :: AbFileInputStream -> IO (())
reset_impl this = do
        Control.Monad.void (FileInputStream.reset ((jget (this).fileInputStream)))
        pure ()


-- throws IOException
available :: (JavaObjectClass this_) => this_ -> IO (Int)
available object_ = jmethod object_ "available" (\() -> (available_impl (javaCast object_ :: AbFileInputStream))) ()

available_super :: (JavaObjectClass this_) => this_ -> IO (Int)
available_super object_ = (available_impl (javaCast object_ :: AbFileInputStream))

available_impl :: AbFileInputStream -> IO (Int)
available_impl this = do
        (FileInputStream.available ((jget (this).fileInputStream)))


-- throws IOException
close :: (JavaObjectClass this_) => this_ -> IO (())
close object_ = jmethod object_ "close" (\() -> (close_impl (javaCast object_ :: AbFileInputStream))) ()

close_super :: (JavaObjectClass this_) => this_ -> IO (())
close_super object_ = (close_impl (javaCast object_ :: AbFileInputStream))

close_impl :: AbFileInputStream -> IO (())
close_impl this = do
        Control.Monad.void (FileInputStream.close ((jget (this).fileInputStream)))
        pure ()


getChannel :: (JavaObjectClass this_) => this_ -> IO (FileChannel.FileChannel)
getChannel object_ = jmethod object_ "getChannel" (\() -> (getChannel_impl (javaCast object_ :: AbFileInputStream))) ()

getChannel_super :: (JavaObjectClass this_) => this_ -> IO (FileChannel.FileChannel)
getChannel_super object_ = (getChannel_impl (javaCast object_ :: AbFileInputStream))

getChannel_impl :: AbFileInputStream -> IO (FileChannel.FileChannel)
getChannel_impl this = do
        (FileInputStream.getChannel ((jget (this).fileInputStream)))


-- throws IOException
read_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
read_j0 object_ = jmethod object_ "read" (\() -> (read_j0_impl (javaCast object_ :: AbFileInputStream))) ()

read_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
read_j0_super object_ = (read_j0_impl (javaCast object_ :: AbFileInputStream))

read_j0_impl :: AbFileInputStream -> IO (Int)
read_j0_impl this = do
        (FileInputStream.read ((jget (this).fileInputStream)))


-- throws IOException
read_j1 :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (Int)
read_j1 object_ a1 = jmethod object_ "read_1" (\() -> (read_j1_impl (javaCast object_ :: AbFileInputStream))) () a1

read_j1_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> IO (Int)
read_j1_super object_ a1 = (read_j1_impl (javaCast object_ :: AbFileInputStream)) a1

read_j1_impl :: AbFileInputStream -> JavaArray (Int8) -> IO (Int)
read_j1_impl this b = do
        (FileInputStream.read ((jget (this).fileInputStream)) b)


-- throws IOException
read_j3 :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> Int -> Int -> IO (Int)
read_j3 object_ a1 a2 a3 = jmethod object_ "read_3" (\() -> (read_j3_impl (javaCast object_ :: AbFileInputStream))) () a1 a2 a3

read_j3_super :: (JavaObjectClass this_) => this_ -> JavaArray (Int8) -> Int -> Int -> IO (Int)
read_j3_super object_ a1 a2 a3 = (read_j3_impl (javaCast object_ :: AbFileInputStream)) a1 a2 a3

read_j3_impl :: AbFileInputStream -> JavaArray (Int8) -> Int -> Int -> IO (Int)
read_j3_impl this buffer offset count = do
        (FileInputStream.read ((jget (this).fileInputStream)) buffer offset count)

-- The Java overloads of read by their parameter count
class JArity_AbFileInputStream_read f_ where
    read :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_AbFileInputStream_read (this_ -> IO r_) where
    read = read_j0
instance (JavaObjectClass this_, a1 ~ (JavaArray (Int8)), r_ ~ (Int)) => JArity_AbFileInputStream_read (this_ -> a1 -> IO r_) where
    read = read_j1
instance (JavaObjectClass this_, a1 ~ (JavaArray (Int8)), a2 ~ (Int), a3 ~ (Int), r_ ~ (Int)) => JArity_AbFileInputStream_read (this_ -> a1 -> a2 -> a3 -> IO r_) where
    read = read_j3


-- throws IOException
skip :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
skip object_ a1 = jmethod object_ "skip" (\() -> (skip_impl (javaCast object_ :: AbFileInputStream))) () a1

skip_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Int64)
skip_super object_ a1 = (skip_impl (javaCast object_ :: AbFileInputStream)) a1

skip_impl :: AbFileInputStream -> Int64 -> IO (Int64)
skip_impl this n = do
        (fmap Prelude.fromIntegral (FileInputStream.skip ((jget (this).fileInputStream)) n))



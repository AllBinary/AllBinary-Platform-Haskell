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
-- package org.allbinary.logic.math
module PrimitiveLongSingleton where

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
import qualified StringMaker -- org.allbinary.logic.string.StringMaker

default (Int, Int64, Double)

data PrimitiveLongSingleton = PrimitiveLongSingleton
    { header_ :: JavaHeader
    , uNK :: IORef (JavaArray (Char))
    , nUMBER_ARRAY :: IORef (JavaArray (Int8))
    , nUMBER_CHAR_ARRAY :: IORef (JavaArray (Char))
    , nUMBER_CHAR_ARRAYS :: IORef (JavaArray (JavaArray (Char)))
    , zERO :: IORef (JavaArray (Char))
    }

instance JavaNull PrimitiveLongSingleton where
    javaNull = javaNullRecord "PrimitiveLongSingleton"

instance JavaEquals PrimitiveLongSingleton where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PrimitiveLongSingleton where
    (==) = jrecordEquals

instance JavaObjectClass PrimitiveLongSingleton where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.math.PrimitiveLongSingleton"

instance (a ~ (JavaArray (Char))) => JavaFieldOf.JFieldOf "uNK" PrimitiveLongSingleton a where
    jfieldOf object = object.uNK

instance (a ~ (JavaArray (Int8))) => JavaFieldOf.JFieldOf "nUMBER_ARRAY" PrimitiveLongSingleton a where
    jfieldOf object = object.nUMBER_ARRAY

instance (a ~ (JavaArray (Char))) => JavaFieldOf.JFieldOf "nUMBER_CHAR_ARRAY" PrimitiveLongSingleton a where
    jfieldOf object = object.nUMBER_CHAR_ARRAY

instance (a ~ (JavaArray (JavaArray (Char)))) => JavaFieldOf.JFieldOf "nUMBER_CHAR_ARRAYS" PrimitiveLongSingleton a where
    jfieldOf object = object.nUMBER_CHAR_ARRAYS

instance (a ~ (JavaArray (Char))) => JavaFieldOf.JFieldOf "zERO" PrimitiveLongSingleton a where
    jfieldOf object = object.zERO

instance_ :: PrimitiveLongSingleton
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PrimitiveLongSingleton
newRecord_ = do
    header_ <- newJavaHeader
    uNK <- newIORef javaNull
    nUMBER_ARRAY <- newIORef javaNull
    nUMBER_CHAR_ARRAY <- newIORef javaNull
    nUMBER_CHAR_ARRAYS <- newIORef javaNull
    zERO <- newIORef javaNull
    let this = PrimitiveLongSingleton header_ uNK nUMBER_ARRAY nUMBER_CHAR_ARRAY nUMBER_CHAR_ARRAYS zERO
    jregisterLevel header_ this
    jregisterMethod header_ "getNumberFromChar" (\() -> getNumberFromChar_impl this)
    pure this

initFields_ :: PrimitiveLongSingleton -> IO ()
initFields_ this = do
    jset this.uNK ((jarrayFromList ['U', 'n', 'k'] :: JavaArray Char))
    jset this.nUMBER_ARRAY ((jarrayFromList [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] :: JavaArray Int8))
    jset this.nUMBER_CHAR_ARRAY ((jarrayFromList ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'] :: JavaArray Char))
    jset this.nUMBER_CHAR_ARRAYS ((jarrayFromList [(jarrayFromList ['0'] :: JavaArray Char), (jarrayFromList ['1'] :: JavaArray Char), (jarrayFromList ['2'] :: JavaArray Char), (jarrayFromList ['3'] :: JavaArray Char), (jarrayFromList ['4'] :: JavaArray Char), (jarrayFromList ['5'] :: JavaArray Char), (jarrayFromList ['6'] :: JavaArray Char), (jarrayFromList ['7'] :: JavaArray Char), (jarrayFromList ['8'] :: JavaArray Char), (jarrayFromList ['9'] :: JavaArray Char)] :: JavaArray (JavaArray Char)))
    jset this.zERO ((jarrayFromList [(jindex ((jget (this).nUMBER_CHAR_ARRAY)) (0))] :: JavaArray Char))
    pure ()

new_ :: IO PrimitiveLongSingleton
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PrimitiveLongSingleton -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (PrimitiveLongSingleton)
getInstance = do
        jpure (PrimitiveLongSingleton.instance_)


-- throws Exception
getNumberFromChar :: (JavaObjectClass this_) => this_ -> Char -> IO (Int8)
getNumberFromChar object_ a1 = jmethod object_ "getNumberFromChar" (\() -> (getNumberFromChar_impl (javaCast object_ :: PrimitiveLongSingleton))) () a1

getNumberFromChar_super :: (JavaObjectClass this_) => this_ -> Char -> IO (Int8)
getNumberFromChar_super object_ a1 = (getNumberFromChar_impl (javaCast object_ :: PrimitiveLongSingleton)) a1

getNumberFromChar_impl :: PrimitiveLongSingleton -> Char -> IO (Int8)
getNumberFromChar_impl this numberAsChar = do
    javaCatchReturn $ do
        size <- jpure ((jlength (jget (this).nUMBER_CHAR_ARRAY)))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            when ((jindex ((jget (this).nUMBER_CHAR_ARRAY)) (index)) == numberAsChar) $ do
                javaReturn ((jindex ((jget (this).nUMBER_ARRAY)) (index)) :: Int8)
        javaThrow ((JavaException "Exception" (jio (StringMaker.toString ((jio (StringMaker.appendchar ((jio (StringMaker.append ((jio (StringMaker.new_))) "numberAsChar was not in array: "))) numberAsChar)))))))



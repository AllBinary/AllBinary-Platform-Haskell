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
-- package org.allbinary.vector
module PointsUtil where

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

data PointsUtil = PointsUtil
    { header_ :: JavaHeader
    }

instance JavaNull PointsUtil where
    javaNull = javaNullRecord "PointsUtil"

instance JavaEquals PointsUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PointsUtil where
    (==) = jrecordEquals

instance JavaObjectClass PointsUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.vector.PointsUtil"

instance_ :: PointsUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PointsUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = PointsUtil header_
    jregisterLevel header_ this
    jregisterMethod header_ "adjustXY" (\() -> adjustXY_impl this)
    jregisterMethod header_ "adjust" (\() -> adjust_j2_impl this)
    jregisterMethod header_ "adjust_3" (\() -> adjust_j3_impl this)
    pure this

initFields_ :: PointsUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO PointsUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PointsUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (PointsUtil)
getInstance = do
        jpure (PointsUtil.instance_)


adjustXY :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
adjustXY object_ a1 a2 a3 = jmethod object_ "adjustXY" (\() -> (adjustXY_impl (javaCast object_ :: PointsUtil))) () a1 a2 a3

adjustXY_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
adjustXY_super object_ a1 a2 a3 = (adjustXY_impl (javaCast object_ :: PointsUtil)) a1 a2 a3

adjustXY_impl :: PointsUtil -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
adjustXY_impl this points x y = do
        size <- jpure ((jlength points))
        newPoints <- jpure ((jnewArray3 (size) (0) (0) 0))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            size2 <- jpure ((jlength (jindex points (index))))
            jsetIndex newPoints (index) ((jnewArray2 (size2) (2) 0))
            forM_ [0 .. size2 - 1] $ \index2 -> javaIteration (pure ()) $ do
                if ((jindex ((jindex ((jindex points (index))) (index2))) (0)) /= 1000) then do
                    jsetIndex ((jindex ((jindex newPoints (index))) (index2))) (0) (((jindex ((jindex ((jindex points (index))) (index2))) (0)) + x))
                    jsetIndex ((jindex ((jindex newPoints (index))) (index2))) (1) (((jindex ((jindex ((jindex points (index))) (index2))) (1)) + y))
                else do
                    jsetIndex ((jindex ((jindex newPoints (index))) (index2))) (0) (1000)
                    jsetIndex ((jindex ((jindex newPoints (index))) (index2))) (1) (1000)
        jpure (newPoints)


adjust_j2 :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (Int)) -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j2 object_ a1 a2 = jmethod object_ "adjust" (\() -> (adjust_j2_impl (javaCast object_ :: PointsUtil))) () a1 a2

adjust_j2_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (Int)) -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j2_super object_ a1 a2 = (adjust_j2_impl (javaCast object_ :: PointsUtil)) a1 a2

adjust_j2_impl :: PointsUtil -> JavaArray (JavaArray (Int)) -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j2_impl this points both = do
        (PointsUtil.adjust_j3 this points both both)


adjust_j3 :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (Int)) -> Int -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j3 object_ a1 a2 a3 = jmethod object_ "adjust_3" (\() -> (adjust_j3_impl (javaCast object_ :: PointsUtil))) () a1 a2 a3

adjust_j3_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (Int)) -> Int -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j3_super object_ a1 a2 a3 = (adjust_j3_impl (javaCast object_ :: PointsUtil)) a1 a2 a3

adjust_j3_impl :: PointsUtil -> JavaArray (JavaArray (Int)) -> Int -> Int -> IO (JavaArray (JavaArray (Int)))
adjust_j3_impl this points x y = do
        newPoints <- jpure ((jnewArray2 ((jlength points)) (2) 0))
        forM_ [0 .. (jlength points) - 1] $ \index2 -> javaIteration (pure ()) $ do
            if ((jindex ((jindex points (index2))) (0)) /= 1000) then do
                jsetIndex ((jindex newPoints (index2))) (0) (((jindex ((jindex points (index2))) (0)) + x))
                jsetIndex ((jindex newPoints (index2))) (1) (((jindex ((jindex points (index2))) (1)) + y))
            else do
                jsetIndex ((jindex newPoints (index2))) (0) (1000)
                jsetIndex ((jindex newPoints (index2))) (1) (1000)
        jpure (newPoints)

-- The Java overloads of adjust by their parameter count
class JArity_PointsUtil_adjust f_ where
    adjust :: f_
instance (JavaObjectClass this_, a1 ~ (JavaArray (JavaArray (Int))), a2 ~ (Int), r_ ~ (JavaArray (JavaArray (Int)))) => JArity_PointsUtil_adjust (this_ -> a1 -> a2 -> IO r_) where
    adjust = adjust_j2
instance (JavaObjectClass this_, a1 ~ (JavaArray (JavaArray (Int))), a2 ~ (Int), a3 ~ (Int), r_ ~ (JavaArray (JavaArray (Int)))) => JArity_PointsUtil_adjust (this_ -> a1 -> a2 -> a3 -> IO r_) where
    adjust = adjust_j3



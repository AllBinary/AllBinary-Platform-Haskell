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
-- package org.allbinary.animation
module AdjustedVectorAnimation (module AdjustedVectorAnimation, module VectorAnimation) where

import VectorAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, paintXY, paintXY_super, paintXY_impl, dx, dy)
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
import qualified AnimationBehavior -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified VectorAnimation

default (Int, Int64, Double)

data AdjustedVectorAnimation = AdjustedVectorAnimation
    { header_ :: JavaHeader
    , base :: VectorAnimation.VectorAnimation
    , dx :: IORef (Int)
    , dy :: IORef (Int)
    }

instance JavaNull AdjustedVectorAnimation where
    javaNull = javaNullRecord "AdjustedVectorAnimation"

instance JavaEquals AdjustedVectorAnimation where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdjustedVectorAnimation where
    (==) = jrecordEquals

instance JavaObjectClass AdjustedVectorAnimation where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.AdjustedVectorAnimation"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (VectorAnimation.VectorAnimation) a => JavaFieldOf.JFieldOf n AdjustedVectorAnimation a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dx" AdjustedVectorAnimation a where
    jfieldOf object = object.dx

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dy" AdjustedVectorAnimation a where
    jfieldOf object = object.dy

newRecord_ :: IO AdjustedVectorAnimation
newRecord_ = do
    base <- VectorAnimation.newRecord_
    let header_ = base.header_
    dx <- newIORef 0
    dy <- newIORef 0
    let this = AdjustedVectorAnimation header_ base dx dy
    jregisterLevel header_ this
    jregisterMethod header_ "paintXY" (\() -> paintXY_impl this)
    pure this

initFields_ :: AdjustedVectorAnimation -> IO ()
initFields_ this = do
    pure ()

new_5 :: JavaArray (JavaArray (JavaArray (Int))) -> BasicColor.BasicColor -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO AdjustedVectorAnimation
new_5 currentPoints basicColor dx dy animationBehavior = do
    this <- newRecord_
    init_5 this currentPoints basicColor dx dy animationBehavior
    pure this

init_5 :: AdjustedVectorAnimation -> JavaArray (JavaArray (JavaArray (Int))) -> BasicColor.BasicColor -> Int -> Int -> AnimationBehavior.AnimationBehavior -> IO ()
init_5 this currentPoints basicColor dx dy animationBehavior = do
        VectorAnimation.init_3 this.base (currentPoints) (basicColor) (animationBehavior)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).dx (dx)
        jset (this).dy (dy)
        pure ()


paintXY :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY object_ a1 a2 a3 = jmethod object_ "paintXY" (\() -> (paintXY_impl (javaCast object_ :: AdjustedVectorAnimation))) () a1 a2 a3

paintXY_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_super object_ a1 a2 a3 = (paintXY_impl (javaCast object_ :: AdjustedVectorAnimation)) a1 a2 a3

paintXY_impl :: AdjustedVectorAnimation -> Graphics.Graphics -> Int -> Int -> IO (())
paintXY_impl this graphics x y = do
        Control.Monad.void (VectorAnimation.paintXY_super this.base graphics (x + (jget (this).dx)) (y + (jget (this).dy)))
        pure ()



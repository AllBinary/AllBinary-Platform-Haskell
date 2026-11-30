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
-- package org.allbinary.animation.image
module AllBinaryPlatformImageRotationAnimationFactory (module AllBinaryPlatformImageRotationAnimationFactory, module AllBinaryAndroidImageRotationAnimationFactory) where

import AllBinaryAndroidImageRotationAnimationFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified BaseImageAnimationFactory -- same package or java.lang
import qualified Image -- javax.microedition.lcdui.Image
import qualified AnimationBehaviorFactory -- org.allbinary.animation.AnimationBehaviorFactory
import qualified AllBinaryAndroidImageRotationAnimationFactory

default (Int, Int64, Double)

data AllBinaryPlatformImageRotationAnimationFactory = AllBinaryPlatformImageRotationAnimationFactory
    { header_ :: JavaHeader
    , base :: AllBinaryAndroidImageRotationAnimationFactory.AllBinaryAndroidImageRotationAnimationFactory
    }

instance JavaNull AllBinaryPlatformImageRotationAnimationFactory where
    javaNull = javaNullRecord "AllBinaryPlatformImageRotationAnimationFactory"

instance JavaEquals AllBinaryPlatformImageRotationAnimationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AllBinaryPlatformImageRotationAnimationFactory where
    (==) = jrecordEquals

instance JavaObjectClass AllBinaryPlatformImageRotationAnimationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinaryAndroidImageRotationAnimationFactory.AllBinaryAndroidImageRotationAnimationFactory) a => JavaFieldOf.JFieldOf n AllBinaryPlatformImageRotationAnimationFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO AllBinaryPlatformImageRotationAnimationFactory
newRecord_ = do
    base <- AllBinaryAndroidImageRotationAnimationFactory.newRecord_
    let header_ = base.header_
    let this = AllBinaryPlatformImageRotationAnimationFactory header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: AllBinaryPlatformImageRotationAnimationFactory -> IO ()
initFields_ this = do
    pure ()

new_6 :: Image.Image -> Int -> Int -> Int16 -> AnimationBehaviorFactory.AnimationBehaviorFactory -> Bool -> IO AllBinaryPlatformImageRotationAnimationFactory
new_6 image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation = do
    this <- newRecord_
    init_6 this image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation
    pure this

init_6 :: AllBinaryPlatformImageRotationAnimationFactory -> Image.Image -> Int -> Int -> Int16 -> AnimationBehaviorFactory.AnimationBehaviorFactory -> Bool -> IO ()
init_6 this image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation = do
        AllBinaryAndroidImageRotationAnimationFactory.init_6 this.base (image) (width) (height) (angleIncrement) (animationBehaviorFactory) (resizeCanvasForRotation)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()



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
module NullRotationAnimationFactory where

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
import qualified RotationAnimation -- same package or java.lang
import qualified NullRotationAnimation2 -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified ScaleProperties -- org.allbinary.media.ScaleProperties
import qualified AnimationInterfaceFactoryInterface
import qualified ProceduralAnimationInterfaceFactoryInterface

default (Int, Int64, Double)

-- implements AnimationInterfaceFactoryInterface
-- implements ProceduralAnimationInterfaceFactoryInterface
data NullRotationAnimationFactory = NullRotationAnimationFactory
    { header_ :: JavaHeader
    , nULL_ROTATION_ANIMATION_ARRAY :: IORef (JavaArray (RotationAnimation.RotationAnimation))
    , nULL_ANIMATION :: IORef (Animation.Animation)
    }

instance JavaNull NullRotationAnimationFactory where
    javaNull = javaNullRecord "NullRotationAnimationFactory"

instance JavaEquals NullRotationAnimationFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullRotationAnimationFactory where
    (==) = jrecordEquals

instance JavaObjectClass NullRotationAnimationFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.NullRotationAnimationFactory"

instance (a ~ (JavaArray (RotationAnimation.RotationAnimation))) => JavaFieldOf.JFieldOf "nULL_ROTATION_ANIMATION_ARRAY" NullRotationAnimationFactory a where
    jfieldOf object = object.nULL_ROTATION_ANIMATION_ARRAY

instance (a ~ (Animation.Animation)) => JavaFieldOf.JFieldOf "nULL_ANIMATION" NullRotationAnimationFactory a where
    jfieldOf object = object.nULL_ANIMATION

nULL_ROTATION_ANIMATION_FACTORY :: IORef (NullRotationAnimationFactory)
{-# NOINLINE nULL_ROTATION_ANIMATION_FACTORY #-}
nULL_ROTATION_ANIMATION_FACTORY = unsafePerformIO ((new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NullRotationAnimationFactory
newRecord_ = do
    header_ <- newJavaHeader
    nULL_ROTATION_ANIMATION_ARRAY <- newIORef javaNull
    nULL_ANIMATION <- newIORef javaNull
    let this = NullRotationAnimationFactory header_ nULL_ROTATION_ANIMATION_ARRAY nULL_ANIMATION
    jregisterLevel header_ this
    AnimationInterfaceFactoryInterface.registerInterface_ header_
    ProceduralAnimationInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    jregisterMethod header_ "getInstanceAnimation" (\() -> getInstanceAnimation_impl this)
    jregisterMethod header_ "setInitialScale" (\() -> setInitialScale_impl this)
    pure this

initFields_ :: NullRotationAnimationFactory -> IO ()
initFields_ this = do
    jset this.nULL_ROTATION_ANIMATION_ARRAY ((jnewArray (0) javaNull))
    jset this.nULL_ANIMATION =<< (fmap (\value_ -> javaCast value_ :: Animation.Animation) (NullRotationAnimation2.new_))
    pure ()

new_ :: IO NullRotationAnimationFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullRotationAnimationFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getFactoryInstance :: IO (NullRotationAnimationFactory)
getFactoryInstance = do
        jpure ((jget NullRotationAnimationFactory.nULL_ROTATION_ANIMATION_FACTORY))


getInstance :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance object_ a1 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: NullRotationAnimationFactory))) () a1

getInstance_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Animation.Animation)
getInstance_super object_ a1 = (getInstance_impl (javaCast object_ :: NullRotationAnimationFactory)) a1

getInstance_impl :: NullRotationAnimationFactory -> Int -> IO (Animation.Animation)
getInstance_impl this instanceId = do
        jpure ((jget (this).nULL_ANIMATION))


-- throws Exception
getInstanceAnimation :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation object_ a1 = jmethod object_ "getInstanceAnimation" (\() -> (getInstanceAnimation_impl (javaCast object_ :: NullRotationAnimationFactory))) () a1

getInstanceAnimation_super :: (JavaObjectClass this_) => this_ -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_super object_ a1 = (getInstanceAnimation_impl (javaCast object_ :: NullRotationAnimationFactory)) a1

getInstanceAnimation_impl :: NullRotationAnimationFactory -> Animation.Animation -> IO (Animation.Animation)
getInstanceAnimation_impl this animationInterface = do
        jpure ((jget (this).nULL_ANIMATION))


setInitialScale :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale object_ a1 = jmethod object_ "setInitialScale" (\() -> (setInitialScale_impl (javaCast object_ :: NullRotationAnimationFactory))) () a1

setInitialScale_super :: (JavaObjectClass this_) => this_ -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_super object_ a1 = (setInitialScale_impl (javaCast object_ :: NullRotationAnimationFactory)) a1

setInitialScale_impl :: NullRotationAnimationFactory -> ScaleProperties.ScaleProperties -> IO (())
setInitialScale_impl this scaleProperties = do
        pure ()



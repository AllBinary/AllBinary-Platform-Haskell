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
-- package org.allbinary.graphics.opengles.shader
module UniformCameraPositionOpenGLProcessor (module UniformCameraPositionOpenGLProcessor, module OpenGLObject3dProcessor) where

import OpenGLObject3dProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, process, process_super, process_impl)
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
import qualified ShaderComposite -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified OpenGLObject3dProcessor

default (Int, Int64, Double)

data UniformCameraPositionOpenGLProcessor = UniformCameraPositionOpenGLProcessor
    { header_ :: JavaHeader
    , base :: OpenGLObject3dProcessor.OpenGLObject3dProcessor
    }

instance JavaNull UniformCameraPositionOpenGLProcessor where
    javaNull = javaNullRecord "UniformCameraPositionOpenGLProcessor"

instance JavaEquals UniformCameraPositionOpenGLProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UniformCameraPositionOpenGLProcessor where
    (==) = jrecordEquals

instance JavaObjectClass UniformCameraPositionOpenGLProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.shader.UniformCameraPositionOpenGLProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (OpenGLObject3dProcessor.OpenGLObject3dProcessor) a => JavaFieldOf.JFieldOf n UniformCameraPositionOpenGLProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO UniformCameraPositionOpenGLProcessor
newRecord_ = do
    base <- OpenGLObject3dProcessor.newRecord_
    let header_ = base.header_
    let this = UniformCameraPositionOpenGLProcessor header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: UniformCameraPositionOpenGLProcessor -> IO ()
initFields_ this = do
    pure ()

new_2 :: ShaderComposite.ShaderComposite -> Int -> IO UniformCameraPositionOpenGLProcessor
new_2 shaderComposite handleIndex = do
    this <- newRecord_
    init_2 this shaderComposite handleIndex
    pure this

init_2 :: UniformCameraPositionOpenGLProcessor -> ShaderComposite.ShaderComposite -> Int -> IO ()
init_2 this shaderComposite handleIndex = do
        OpenGLObject3dProcessor.init_ this.base
        initFields_ this
        pure ()
        pure ()


process :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: UniformCameraPositionOpenGLProcessor))) () a1 (jtoObject a2)

process_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: UniformCameraPositionOpenGLProcessor)) a1 (jtoObject a2)

process_impl :: UniformCameraPositionOpenGLProcessor -> GL10.GL10 -> JavaObject -> IO (())
process_impl this gl anyTypeObject_ = do
        let anyType = jtoObject anyTypeObject_
        pure ()



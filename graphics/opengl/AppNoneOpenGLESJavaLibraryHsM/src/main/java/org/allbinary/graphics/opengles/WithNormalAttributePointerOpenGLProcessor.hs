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
-- package org.allbinary.graphics.opengles
module WithNormalAttributePointerOpenGLProcessor (module WithNormalAttributePointerOpenGLProcessor, module ObjectThreedOpenGLProcessor) where

import ObjectThreedOpenGLProcessor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, process, process_super, process_impl, instance_)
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
import qualified Any -- same package or java.lang
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified ObjectThreedOpenGLProcessor -- org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor

default (Int, Int64, Double)

data WithNormalAttributePointerOpenGLProcessor = WithNormalAttributePointerOpenGLProcessor
    { header_ :: JavaHeader
    , base :: ObjectThreedOpenGLProcessor.ObjectThreedOpenGLProcessor
    }

instance JavaNull WithNormalAttributePointerOpenGLProcessor where
    javaNull = javaNullRecord "WithNormalAttributePointerOpenGLProcessor"

instance JavaEquals WithNormalAttributePointerOpenGLProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq WithNormalAttributePointerOpenGLProcessor where
    (==) = jrecordEquals

instance JavaObjectClass WithNormalAttributePointerOpenGLProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ObjectThreedOpenGLProcessor.ObjectThreedOpenGLProcessor) a => JavaFieldOf.JFieldOf n WithNormalAttributePointerOpenGLProcessor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: WithNormalAttributePointerOpenGLProcessor
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO WithNormalAttributePointerOpenGLProcessor
newRecord_ = do
    base <- ObjectThreedOpenGLProcessor.newRecord_
    let header_ = base.header_
    let this = WithNormalAttributePointerOpenGLProcessor header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_impl this)
    pure this

initFields_ :: WithNormalAttributePointerOpenGLProcessor -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (WithNormalAttributePointerOpenGLProcessor)
getInstance = do
        jpure (WithNormalAttributePointerOpenGLProcessor.instance_)

new_ :: IO WithNormalAttributePointerOpenGLProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: WithNormalAttributePointerOpenGLProcessor -> IO ()
init_ this = do
        ObjectThreedOpenGLProcessor.init_ this.base
        initFields_ this
        pure ()
        pure ()


process :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process object_ a1 a2 = jmethod object_ "process" (\() -> (process_impl (javaCast object_ :: WithNormalAttributePointerOpenGLProcessor))) () a1 (jtoObject a2)

process_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process_super object_ a1 a2 = (process_impl (javaCast object_ :: WithNormalAttributePointerOpenGLProcessor)) a1 (jtoObject a2)

process_impl :: WithNormalAttributePointerOpenGLProcessor -> GL10.GL10 -> JavaObject -> IO (())
process_impl this gl aObject3dObject_ = do
        let aObject3d = jtoObject aObject3dObject_
        javaThrow ((JavaException "RuntimeException" ""))
        pure ()



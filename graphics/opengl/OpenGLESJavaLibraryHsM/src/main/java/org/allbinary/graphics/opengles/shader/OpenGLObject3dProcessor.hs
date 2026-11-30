{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles.shader
module OpenGLObject3dProcessor where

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
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data OpenGLObject3dProcessor = OpenGLObject3dProcessor
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull OpenGLObject3dProcessor where
    javaNull = javaNullRecord "OpenGLObject3dProcessor"

instance JavaEquals OpenGLObject3dProcessor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLObject3dProcessor where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLObject3dProcessor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.shader.OpenGLObject3dProcessor"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" OpenGLObject3dProcessor a where
    jfieldOf object = object.commonStrings

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO OpenGLObject3dProcessor
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    let this = OpenGLObject3dProcessor header_ commonStrings
    jregisterLevel header_ this
    jregisterMethod header_ "process" (\() -> process_j2_impl this)
    jregisterMethod header_ "process_3" (\() -> process_j3_impl this)
    pure this

initFields_ :: OpenGLObject3dProcessor -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO OpenGLObject3dProcessor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OpenGLObject3dProcessor -> IO ()
init_ this = do
    initFields_ this


process_j2 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process_j2 object_ a1 a2 = jmethod object_ "process" (\() -> (process_j2_impl (javaCast object_ :: OpenGLObject3dProcessor))) () a1 (jtoObject a2)

process_j2_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> IO (())
process_j2_super object_ a1 a2 = (process_j2_impl (javaCast object_ :: OpenGLObject3dProcessor)) a1 (jtoObject a2)

process_j2_impl :: OpenGLObject3dProcessor -> GL10.GL10 -> JavaObject -> IO (())
process_j2_impl this gl object3dObject_ = do
        let object3d = jtoObject object3dObject_
        pure ()


process_j3 :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> Int -> IO (())
process_j3 object_ a1 a2 a3 = jmethod object_ "process_3" (\() -> (process_j3_impl (javaCast object_ :: OpenGLObject3dProcessor))) () a1 (jtoObject a2) a3

process_j3_super :: (JavaObjectClass this_, JavaObjectClass o2) => this_ -> GL10.GL10 -> o2 -> Int -> IO (())
process_j3_super object_ a1 a2 a3 = (process_j3_impl (javaCast object_ :: OpenGLObject3dProcessor)) a1 (jtoObject a2) a3

process_j3_impl :: OpenGLObject3dProcessor -> GL10.GL10 -> JavaObject -> Int -> IO (())
process_j3_impl this gl object3dObject_ index = do
        let object3d = jtoObject object3dObject_
        pure ()

-- The Java overloads of process by their parameter count
class JArity_OpenGLObject3dProcessor_process f_ where
    process :: f_
instance (JavaObjectClass this_, a1 ~ (GL10.GL10), JavaObjectClass o2, r_ ~ (())) => JArity_OpenGLObject3dProcessor_process (this_ -> a1 -> o2 -> IO r_) where
    process = process_j2
instance (JavaObjectClass this_, a1 ~ (GL10.GL10), JavaObjectClass o2, a3 ~ (Int), r_ ~ (())) => JArity_OpenGLObject3dProcessor_process (this_ -> a1 -> o2 -> a3 -> IO r_) where
    process = process_j3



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
-- package org.allbinary.opengles
module JOGL11 (module JOGL11, module JOGL10) where

import JOGL10 hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, glBindBuffer, glBindBuffer_super, glBindBuffer_impl, glBufferData, glBufferData_super, glBufferData_impl, glBufferSubData, glBufferSubData_super, glBufferSubData_impl, glClipPlanef_j3, glClipPlanef_j3_super, glClipPlanef_j3_impl, glClipPlanef, glClipPlanef_j2, glClipPlanef_j2_super, glClipPlanef_j2_impl, glClipPlanef, glColor4ub, glColor4ub_super, glColor4ub_impl, glColorPointer, glColorPointer_super, glColorPointer_impl, glDeleteBuffers_j3, glDeleteBuffers_j3_super, glDeleteBuffers_j3_impl, glDeleteBuffers, glDeleteBuffers_j2, glDeleteBuffers_j2_super, glDeleteBuffers_j2_impl, glDeleteBuffers, glDrawElements, glDrawElements_super, glDrawElements_impl, glGenBuffers_j3, glGenBuffers_j3_super, glGenBuffers_j3_impl, glGenBuffers, glGenBuffers_j2, glGenBuffers_j2_super, glGenBuffers_j2_impl, glGenBuffers, glGetBufferParameteriv_j4, glGetBufferParameteriv_j4_super, glGetBufferParameteriv_j4_impl, glGetBufferParameteriv, glGetBufferParameteriv_j3, glGetBufferParameteriv_j3_super, glGetBufferParameteriv_j3_impl, glGetBufferParameteriv, glGetClipPlanef_j3, glGetClipPlanef_j3_super, glGetClipPlanef_j3_impl, glGetClipPlanef, glGetClipPlanef_j2, glGetClipPlanef_j2_super, glGetClipPlanef_j2_impl, glGetClipPlanef, glGetFloatv_j3, glGetFloatv_j3_super, glGetFloatv_j3_impl, glGetFloatv, glGetFloatv_j2, glGetFloatv_j2_super, glGetFloatv_j2_impl, glGetFloatv, glGetLightfv_j4, glGetLightfv_j4_super, glGetLightfv_j4_impl, glGetLightfv, glGetLightfv_j3, glGetLightfv_j3_super, glGetLightfv_j3_impl, glGetLightfv, glGetMaterialfv_j4, glGetMaterialfv_j4_super, glGetMaterialfv_j4_impl, glGetMaterialfv, glGetMaterialfv_j3, glGetMaterialfv_j3_super, glGetMaterialfv_j3_impl, glGetMaterialfv, glGetTexEnviv_j4, glGetTexEnviv_j4_super, glGetTexEnviv_j4_impl, glGetTexEnviv, glGetTexEnviv_j3, glGetTexEnviv_j3_super, glGetTexEnviv_j3_impl, glGetTexEnviv, glGetTexParameterfv_j4, glGetTexParameterfv_j4_super, glGetTexParameterfv_j4_impl, glGetTexParameterfv, glGetTexParameterfv_j3, glGetTexParameterfv_j3_super, glGetTexParameterfv_j3_impl, glGetTexParameterfv, glGetTexParameteriv_j4, glGetTexParameteriv_j4_super, glGetTexParameteriv_j4_impl, glGetTexParameteriv, glGetTexParameteriv_j3, glGetTexParameteriv_j3_super, glGetTexParameteriv_j3_impl, glGetTexParameteriv, glIsBuffer, glIsBuffer_super, glIsBuffer_impl, glIsEnabled, glIsEnabled_super, glIsEnabled_impl, glIsTexture, glIsTexture_super, glIsTexture_impl, glNormalPointer, glNormalPointer_super, glNormalPointer_impl, glPointParameterf, glPointParameterf_super, glPointParameterf_impl, glPointParameterfv_j3, glPointParameterfv_j3_super, glPointParameterfv_j3_impl, glPointParameterfv, glPointParameterfv_j2, glPointParameterfv_j2_super, glPointParameterfv_j2_impl, glPointParameterfv, glTexCoordPointer, glTexCoordPointer_super, glTexCoordPointer_impl, glTexEnvi, glTexEnvi_super, glTexEnvi_impl, glTexEnviv_j4, glTexEnviv_j4_super, glTexEnviv_j4_impl, glTexEnviv, glTexEnviv_j3, glTexEnviv_j3_super, glTexEnviv_j3_impl, glTexEnviv, glTexParameterfv_j4, glTexParameterfv_j4_super, glTexParameterfv_j4_impl, glTexParameterfv, glTexParameterfv_j3, glTexParameterfv_j3_super, glTexParameterfv_j3_impl, glTexParameterfv, glTexParameteri, glTexParameteri_super, glTexParameteri_impl, glTexParameteriv_j4, glTexParameteriv_j4_super, glTexParameteriv_j4_impl, glTexParameteriv, glTexParameteriv_j3, glTexParameteriv_j3_super, glTexParameteriv_j3_impl, glTexParameteriv, glTexParameterxv, glTexParameterxv_super, glTexParameterxv_impl, glVertexPointer, glVertexPointer_super, glVertexPointer_impl, gl11)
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
import qualified GL -- com.jogamp.opengl.GL
import qualified GL2 -- com.jogamp.opengl.GL2
import qualified Buffer -- java.nio.Buffer
import qualified FloatBuffer -- java.nio.FloatBuffer
import qualified IntBuffer -- java.nio.IntBuffer
import qualified GL11 -- javax.microedition.khronos.opengles.GL11
import qualified JOGL10

default (Int, Int64, Double)

-- implements GL11
data JOGL11 = JOGL11
    { header_ :: JavaHeader
    , base :: JOGL10.JOGL10
    , gl11 :: IORef (GL2.GL2)
    }

instance JavaNull JOGL11 where
    javaNull = javaNullRecord "JOGL11"

instance JavaEquals JOGL11 where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq JOGL11 where
    (==) = jrecordEquals

instance JavaObjectClass JOGL11 where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.opengles.JOGL11"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (JOGL10.JOGL10) a => JavaFieldOf.JFieldOf n JOGL11 a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GL2.GL2)) => JavaFieldOf.JFieldOf "gl11" JOGL11 a where
    jfieldOf object = object.gl11

newRecord_ :: IO JOGL11
newRecord_ = do
    base <- JOGL10.newRecord_
    let header_ = base.header_
    gl11 <- newIORef javaNull
    let this = JOGL11 header_ base gl11
    jregisterLevel header_ this
    GL11.registerInterface_ header_
    jregisterMethod header_ "glBindBuffer" (\() -> glBindBuffer_impl this)
    jregisterMethod header_ "glBufferData" (\() -> glBufferData_impl this)
    jregisterMethod header_ "glBufferSubData" (\() -> glBufferSubData_impl this)
    jregisterMethod header_ "glClipPlanef" (\() -> glClipPlanef_j3_impl this)
    jregisterMethod header_ "glClipPlanef_2" (\() -> glClipPlanef_j2_impl this)
    jregisterMethod header_ "glColor4ub" (\() -> glColor4ub_impl this)
    jregisterMethod header_ "glColorPointer" (\() -> glColorPointer_impl this)
    jregisterMethod header_ "glDeleteBuffers" (\() -> glDeleteBuffers_j3_impl this)
    jregisterMethod header_ "glDeleteBuffers_2" (\() -> glDeleteBuffers_j2_impl this)
    jregisterMethod header_ "glDrawElements" (\() -> glDrawElements_impl this)
    jregisterMethod header_ "glGenBuffers" (\() -> glGenBuffers_j3_impl this)
    jregisterMethod header_ "glGenBuffers_2" (\() -> glGenBuffers_j2_impl this)
    jregisterMethod header_ "glGetBufferParameteriv" (\() -> glGetBufferParameteriv_j4_impl this)
    jregisterMethod header_ "glGetBufferParameteriv_3" (\() -> glGetBufferParameteriv_j3_impl this)
    jregisterMethod header_ "glGetClipPlanef" (\() -> glGetClipPlanef_j3_impl this)
    jregisterMethod header_ "glGetClipPlanef_2" (\() -> glGetClipPlanef_j2_impl this)
    jregisterMethod header_ "glGetFloatv" (\() -> glGetFloatv_j3_impl this)
    jregisterMethod header_ "glGetFloatv_2" (\() -> glGetFloatv_j2_impl this)
    jregisterMethod header_ "glGetLightfv" (\() -> glGetLightfv_j4_impl this)
    jregisterMethod header_ "glGetLightfv_3" (\() -> glGetLightfv_j3_impl this)
    jregisterMethod header_ "glGetMaterialfv" (\() -> glGetMaterialfv_j4_impl this)
    jregisterMethod header_ "glGetMaterialfv_3" (\() -> glGetMaterialfv_j3_impl this)
    jregisterMethod header_ "glGetTexEnviv" (\() -> glGetTexEnviv_j4_impl this)
    jregisterMethod header_ "glGetTexEnviv_3" (\() -> glGetTexEnviv_j3_impl this)
    jregisterMethod header_ "glGetTexParameterfv" (\() -> glGetTexParameterfv_j4_impl this)
    jregisterMethod header_ "glGetTexParameterfv_3" (\() -> glGetTexParameterfv_j3_impl this)
    jregisterMethod header_ "glGetTexParameteriv" (\() -> glGetTexParameteriv_j4_impl this)
    jregisterMethod header_ "glGetTexParameteriv_3" (\() -> glGetTexParameteriv_j3_impl this)
    jregisterMethod header_ "glIsBuffer" (\() -> glIsBuffer_impl this)
    jregisterMethod header_ "glIsEnabled" (\() -> glIsEnabled_impl this)
    jregisterMethod header_ "glIsTexture" (\() -> glIsTexture_impl this)
    jregisterMethod header_ "glNormalPointer" (\() -> glNormalPointer_impl this)
    jregisterMethod header_ "glPointParameterf" (\() -> glPointParameterf_impl this)
    jregisterMethod header_ "glPointParameterfv" (\() -> glPointParameterfv_j3_impl this)
    jregisterMethod header_ "glPointParameterfv_2" (\() -> glPointParameterfv_j2_impl this)
    jregisterMethod header_ "glTexCoordPointer" (\() -> glTexCoordPointer_impl this)
    jregisterMethod header_ "glTexEnvi" (\() -> glTexEnvi_impl this)
    jregisterMethod header_ "glTexEnviv" (\() -> glTexEnviv_j4_impl this)
    jregisterMethod header_ "glTexEnviv_3" (\() -> glTexEnviv_j3_impl this)
    jregisterMethod header_ "glTexParameterfv" (\() -> glTexParameterfv_j4_impl this)
    jregisterMethod header_ "glTexParameterfv_3" (\() -> glTexParameterfv_j3_impl this)
    jregisterMethod header_ "glTexParameteri" (\() -> glTexParameteri_impl this)
    jregisterMethod header_ "glTexParameteriv" (\() -> glTexParameteriv_j4_impl this)
    jregisterMethod header_ "glTexParameteriv_3" (\() -> glTexParameteriv_j3_impl this)
    jregisterMethod header_ "glTexParameterxv" (\() -> glTexParameterxv_impl this)
    jregisterMethod header_ "glVertexPointer" (\() -> glVertexPointer_impl this)
    pure this

initFields_ :: JOGL11 -> IO ()
initFields_ this = do
    pure ()

new_1 :: GL.GL -> IO JOGL11
new_1 gl = do
    this <- newRecord_
    init_1 this gl
    pure this

init_1 :: JOGL11 -> GL.GL -> IO ()
init_1 this gl = do
        init_2 this (gl) (javaCast gl :: GL2.GL2)
        pure () -- this(...) is in the record above
        pure ()

new_2 :: GL.GL -> GL2.GL2 -> IO JOGL11
new_2 gl gl2 = do
    this <- newRecord_
    init_2 this gl gl2
    pure this

init_2 :: JOGL11 -> GL.GL -> GL2.GL2 -> IO ()
init_2 this gl gl2 = do
        JOGL10.init_2 this.base (gl) (gl2)
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (JOGL10.getJOGLGL this)
        jset (this).gl11 (assignedValue)
        pure ()


glBindBuffer :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindBuffer object_ a1 a2 = jmethod object_ "glBindBuffer" (\() -> (glBindBuffer_impl (javaCast object_ :: JOGL11))) () a1 a2

glBindBuffer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindBuffer_super object_ a1 a2 = (glBindBuffer_impl (javaCast object_ :: JOGL11)) a1 a2

glBindBuffer_impl :: JOGL11 -> Int -> Int -> IO (())
glBindBuffer_impl this target buffer = do
        Control.Monad.void (GL2.glBindBuffer ((jget (this).gl11)) target buffer)
        pure ()


glBufferData :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData object_ a1 a2 a3 a4 = jmethod object_ "glBufferData" (\() -> (glBufferData_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glBufferData_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData_super object_ a1 a2 a3 a4 = (glBufferData_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glBufferData_impl :: JOGL11 -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData_impl this target size data_ usage = do
        Control.Monad.void (GL2.glBufferData ((jget (this).gl11)) target size data_ usage)
        pure ()


glBufferSubData :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData object_ a1 a2 a3 a4 = jmethod object_ "glBufferSubData" (\() -> (glBufferSubData_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glBufferSubData_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData_super object_ a1 a2 a3 a4 = (glBufferSubData_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glBufferSubData_impl :: JOGL11 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData_impl this target offset size data_ = do
        Control.Monad.void (GL2.glBufferSubData ((jget (this).gl11)) target offset size data_)
        pure ()


glClipPlanef_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3 object_ a1 a2 a3 = jmethod object_ "glClipPlanef" (\() -> (glClipPlanef_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glClipPlanef_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3_super object_ a1 a2 a3 = (glClipPlanef_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glClipPlanef_j3_impl :: JOGL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3_impl this plane equation offset = do
        Control.Monad.void (GL2.glClipPlanef ((jget (this).gl11)) plane equation offset)
        pure ()


glClipPlanef_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2 object_ a1 a2 = jmethod object_ "glClipPlanef_2" (\() -> (glClipPlanef_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glClipPlanef_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2_super object_ a1 a2 = (glClipPlanef_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glClipPlanef_j2_impl :: JOGL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2_impl this plane equation = do
        Control.Monad.void (GL2.glClipPlanef ((jget (this).gl11)) plane equation)
        pure ()

-- The Java overloads of glClipPlanef by their parameter count
class JArity_JOGL11_glClipPlanef f_ where
    glClipPlanef :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glClipPlanef (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glClipPlanef = glClipPlanef_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glClipPlanef (this_ -> a1 -> a2 -> IO r_) where
    glClipPlanef = glClipPlanef_j2


glColor4ub :: (JavaObjectClass this_) => this_ -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub object_ a1 a2 a3 a4 = jmethod object_ "glColor4ub" (\() -> (glColor4ub_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glColor4ub_super :: (JavaObjectClass this_) => this_ -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub_super object_ a1 a2 a3 a4 = (glColor4ub_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glColor4ub_impl :: JOGL11 -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub_impl this red green blue alpha = do
        Control.Monad.void (GL2.glColor4ub ((jget (this).gl11)) red green blue alpha)
        pure ()


glColorPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glColorPointer object_ a1 a2 a3 a4 = jmethod object_ "glColorPointer" (\() -> (glColorPointer_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glColorPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glColorPointer_super object_ a1 a2 a3 a4 = (glColorPointer_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glColorPointer_impl :: JOGL11 -> Int -> Int -> Int -> Int -> IO (())
glColorPointer_impl this size type_ stride offset = do
        Control.Monad.void (GL2.glColorPointer ((jget (this).gl11)) size type_ stride offset)
        pure ()


glDeleteBuffers_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3 object_ a1 a2 a3 = jmethod object_ "glDeleteBuffers" (\() -> (glDeleteBuffers_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glDeleteBuffers_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3_super object_ a1 a2 a3 = (glDeleteBuffers_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glDeleteBuffers_j3_impl :: JOGL11 -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3_impl this n buffers offset = do
        Control.Monad.void (GL2.glDeleteBuffers ((jget (this).gl11)) n buffers offset)
        pure ()


glDeleteBuffers_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2 object_ a1 a2 = jmethod object_ "glDeleteBuffers_2" (\() -> (glDeleteBuffers_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glDeleteBuffers_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2_super object_ a1 a2 = (glDeleteBuffers_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glDeleteBuffers_j2_impl :: JOGL11 -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2_impl this n buffers = do
        Control.Monad.void (GL2.glDeleteBuffers ((jget (this).gl11)) n buffers)
        pure ()

-- The Java overloads of glDeleteBuffers by their parameter count
class JArity_JOGL11_glDeleteBuffers f_ where
    glDeleteBuffers :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glDeleteBuffers (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glDeleteBuffers = glDeleteBuffers_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glDeleteBuffers (this_ -> a1 -> a2 -> IO r_) where
    glDeleteBuffers = glDeleteBuffers_j2


glDrawElements :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glDrawElements object_ a1 a2 a3 a4 = jmethod object_ "glDrawElements" (\() -> (glDrawElements_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glDrawElements_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glDrawElements_super object_ a1 a2 a3 a4 = (glDrawElements_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glDrawElements_impl :: JOGL11 -> Int -> Int -> Int -> Int -> IO (())
glDrawElements_impl this mode count type_ offset = do
        Control.Monad.void (GL2.glDrawElements ((jget (this).gl11)) mode count type_ offset)
        pure ()


glGenBuffers_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3 object_ a1 a2 a3 = jmethod object_ "glGenBuffers" (\() -> (glGenBuffers_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGenBuffers_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3_super object_ a1 a2 a3 = (glGenBuffers_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGenBuffers_j3_impl :: JOGL11 -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3_impl this n buffers offset = do
        Control.Monad.void (GL2.glGenBuffers ((jget (this).gl11)) n buffers offset)
        pure ()


glGenBuffers_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2 object_ a1 a2 = jmethod object_ "glGenBuffers_2" (\() -> (glGenBuffers_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glGenBuffers_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2_super object_ a1 a2 = (glGenBuffers_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glGenBuffers_j2_impl :: JOGL11 -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2_impl this n buffers = do
        Control.Monad.void (GL2.glGenBuffers ((jget (this).gl11)) n buffers)
        pure ()

-- The Java overloads of glGenBuffers by their parameter count
class JArity_JOGL11_glGenBuffers f_ where
    glGenBuffers :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGenBuffers (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGenBuffers = glGenBuffers_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glGenBuffers (this_ -> a1 -> a2 -> IO r_) where
    glGenBuffers = glGenBuffers_j2


glGetBufferParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetBufferParameteriv" (\() -> (glGetBufferParameteriv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetBufferParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4_super object_ a1 a2 a3 a4 = (glGetBufferParameteriv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetBufferParameteriv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glGetBufferParameteriv ((jget (this).gl11)) target pname params offset)
        pure ()


glGetBufferParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glGetBufferParameteriv_3" (\() -> (glGetBufferParameteriv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetBufferParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3_super object_ a1 a2 a3 = (glGetBufferParameteriv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetBufferParameteriv_j3_impl :: JOGL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glGetBufferParameteriv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glGetBufferParameteriv by their parameter count
class JArity_JOGL11_glGetBufferParameteriv f_ where
    glGetBufferParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetBufferParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetBufferParameteriv = glGetBufferParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glGetBufferParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetBufferParameteriv = glGetBufferParameteriv_j3


glGetClipPlanef_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3 object_ a1 a2 a3 = jmethod object_ "glGetClipPlanef" (\() -> (glGetClipPlanef_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetClipPlanef_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3_super object_ a1 a2 a3 = (glGetClipPlanef_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetClipPlanef_j3_impl :: JOGL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3_impl this pname eqn offset = do
        Control.Monad.void (GL2.glGetClipPlanef ((jget (this).gl11)) pname eqn offset)
        pure ()


glGetClipPlanef_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2 object_ a1 a2 = jmethod object_ "glGetClipPlanef_2" (\() -> (glGetClipPlanef_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glGetClipPlanef_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2_super object_ a1 a2 = (glGetClipPlanef_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glGetClipPlanef_j2_impl :: JOGL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2_impl this pname eqn = do
        Control.Monad.void (GL2.glGetClipPlanef ((jget (this).gl11)) pname eqn)
        pure ()

-- The Java overloads of glGetClipPlanef by their parameter count
class JArity_JOGL11_glGetClipPlanef f_ where
    glGetClipPlanef :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetClipPlanef (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetClipPlanef = glGetClipPlanef_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glGetClipPlanef (this_ -> a1 -> a2 -> IO r_) where
    glGetClipPlanef = glGetClipPlanef_j2


glGetFloatv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3 object_ a1 a2 a3 = jmethod object_ "glGetFloatv" (\() -> (glGetFloatv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetFloatv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3_super object_ a1 a2 a3 = (glGetFloatv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetFloatv_j3_impl :: JOGL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3_impl this pname params offset = do
        Control.Monad.void (GL2.glGetFloatv ((jget (this).gl11)) pname params offset)
        pure ()


glGetFloatv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2 object_ a1 a2 = jmethod object_ "glGetFloatv_2" (\() -> (glGetFloatv_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glGetFloatv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2_super object_ a1 a2 = (glGetFloatv_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glGetFloatv_j2_impl :: JOGL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2_impl this pname params = do
        Control.Monad.void (GL2.glGetFloatv ((jget (this).gl11)) pname params)
        pure ()

-- The Java overloads of glGetFloatv by their parameter count
class JArity_JOGL11_glGetFloatv f_ where
    glGetFloatv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetFloatv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetFloatv = glGetFloatv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glGetFloatv (this_ -> a1 -> a2 -> IO r_) where
    glGetFloatv = glGetFloatv_j2


glGetLightfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetLightfv" (\() -> (glGetLightfv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetLightfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4_super object_ a1 a2 a3 a4 = (glGetLightfv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetLightfv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4_impl this light pname params offset = do
        Control.Monad.void (GL2.glGetLightfv ((jget (this).gl11)) light pname params offset)
        pure ()


glGetLightfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetLightfv_3" (\() -> (glGetLightfv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetLightfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3_super object_ a1 a2 a3 = (glGetLightfv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetLightfv_j3_impl :: JOGL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3_impl this light pname params = do
        Control.Monad.void (GL2.glGetLightfv ((jget (this).gl11)) light pname params)
        pure ()

-- The Java overloads of glGetLightfv by their parameter count
class JArity_JOGL11_glGetLightfv f_ where
    glGetLightfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetLightfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetLightfv = glGetLightfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glGetLightfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetLightfv = glGetLightfv_j3


glGetMaterialfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetMaterialfv" (\() -> (glGetMaterialfv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetMaterialfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4_super object_ a1 a2 a3 a4 = (glGetMaterialfv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetMaterialfv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4_impl this face pname params offset = do
        Control.Monad.void (GL2.glGetMaterialfv ((jget (this).gl11)) face pname params offset)
        pure ()


glGetMaterialfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetMaterialfv_3" (\() -> (glGetMaterialfv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetMaterialfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3_super object_ a1 a2 a3 = (glGetMaterialfv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetMaterialfv_j3_impl :: JOGL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3_impl this face pname params = do
        Control.Monad.void (GL2.glGetMaterialfv ((jget (this).gl11)) face pname params)
        pure ()

-- The Java overloads of glGetMaterialfv by their parameter count
class JArity_JOGL11_glGetMaterialfv f_ where
    glGetMaterialfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetMaterialfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetMaterialfv = glGetMaterialfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glGetMaterialfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetMaterialfv = glGetMaterialfv_j3


glGetTexEnviv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexEnviv" (\() -> (glGetTexEnviv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetTexEnviv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4_super object_ a1 a2 a3 a4 = (glGetTexEnviv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetTexEnviv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4_impl this env pname params offset = do
        Control.Monad.void (GL2.glGetTexEnviv ((jget (this).gl11)) env pname params offset)
        pure ()


glGetTexEnviv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexEnviv_3" (\() -> (glGetTexEnviv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetTexEnviv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3_super object_ a1 a2 a3 = (glGetTexEnviv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetTexEnviv_j3_impl :: JOGL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3_impl this env pname params = do
        Control.Monad.void (GL2.glGetTexEnviv ((jget (this).gl11)) env pname params)
        pure ()

-- The Java overloads of glGetTexEnviv by their parameter count
class JArity_JOGL11_glGetTexEnviv f_ where
    glGetTexEnviv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetTexEnviv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexEnviv = glGetTexEnviv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glGetTexEnviv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexEnviv = glGetTexEnviv_j3


glGetTexParameterfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexParameterfv" (\() -> (glGetTexParameterfv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetTexParameterfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4_super object_ a1 a2 a3 a4 = (glGetTexParameterfv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetTexParameterfv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glGetTexParameterfv ((jget (this).gl11)) target pname params offset)
        pure ()


glGetTexParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexParameterfv_3" (\() -> (glGetTexParameterfv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetTexParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3_super object_ a1 a2 a3 = (glGetTexParameterfv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetTexParameterfv_j3_impl :: JOGL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glGetTexParameterfv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glGetTexParameterfv by their parameter count
class JArity_JOGL11_glGetTexParameterfv f_ where
    glGetTexParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetTexParameterfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexParameterfv = glGetTexParameterfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glGetTexParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexParameterfv = glGetTexParameterfv_j3


glGetTexParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexParameteriv" (\() -> (glGetTexParameteriv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glGetTexParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4_super object_ a1 a2 a3 a4 = (glGetTexParameteriv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glGetTexParameteriv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glGetTexParameteriv ((jget (this).gl11)) target pname params offset)
        pure ()


glGetTexParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexParameteriv_3" (\() -> (glGetTexParameteriv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glGetTexParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3_super object_ a1 a2 a3 = (glGetTexParameteriv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glGetTexParameteriv_j3_impl :: JOGL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glGetTexParameteriv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glGetTexParameteriv by their parameter count
class JArity_JOGL11_glGetTexParameteriv f_ where
    glGetTexParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glGetTexParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexParameteriv = glGetTexParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glGetTexParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexParameteriv = glGetTexParameteriv_j3


glIsBuffer :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsBuffer object_ a1 = jmethod object_ "glIsBuffer" (\() -> (glIsBuffer_impl (javaCast object_ :: JOGL11))) () a1

glIsBuffer_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsBuffer_super object_ a1 = (glIsBuffer_impl (javaCast object_ :: JOGL11)) a1

glIsBuffer_impl :: JOGL11 -> Int -> IO (Bool)
glIsBuffer_impl this buffer = do
        (GL2.glIsBuffer ((jget (this).gl11)) buffer)


glIsEnabled :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsEnabled object_ a1 = jmethod object_ "glIsEnabled" (\() -> (glIsEnabled_impl (javaCast object_ :: JOGL11))) () a1

glIsEnabled_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsEnabled_super object_ a1 = (glIsEnabled_impl (javaCast object_ :: JOGL11)) a1

glIsEnabled_impl :: JOGL11 -> Int -> IO (Bool)
glIsEnabled_impl this cap = do
        (GL2.glIsEnabled ((jget (this).gl11)) cap)


glIsTexture :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsTexture object_ a1 = jmethod object_ "glIsTexture" (\() -> (glIsTexture_impl (javaCast object_ :: JOGL11))) () a1

glIsTexture_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsTexture_super object_ a1 = (glIsTexture_impl (javaCast object_ :: JOGL11)) a1

glIsTexture_impl :: JOGL11 -> Int -> IO (Bool)
glIsTexture_impl this texture = do
        (GL2.glIsTexture ((jget (this).gl11)) texture)


glNormalPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glNormalPointer object_ a1 a2 a3 = jmethod object_ "glNormalPointer" (\() -> (glNormalPointer_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glNormalPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glNormalPointer_super object_ a1 a2 a3 = (glNormalPointer_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glNormalPointer_impl :: JOGL11 -> Int -> Int -> Int -> IO (())
glNormalPointer_impl this type_ stride offset = do
        Control.Monad.void (GL2.glNormalPointer ((jget (this).gl11)) type_ stride offset)
        pure ()


glPointParameterf :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glPointParameterf object_ a1 a2 = jmethod object_ "glPointParameterf" (\() -> (glPointParameterf_impl (javaCast object_ :: JOGL11))) () a1 a2

glPointParameterf_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glPointParameterf_super object_ a1 a2 = (glPointParameterf_impl (javaCast object_ :: JOGL11)) a1 a2

glPointParameterf_impl :: JOGL11 -> Int -> Float -> IO (())
glPointParameterf_impl this pname param = do
        Control.Monad.void (GL2.glPointParameterf ((jget (this).gl11)) pname param)
        pure ()


glPointParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glPointParameterfv" (\() -> (glPointParameterfv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glPointParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3_super object_ a1 a2 a3 = (glPointParameterfv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glPointParameterfv_j3_impl :: JOGL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3_impl this pname params offset = do
        Control.Monad.void (GL2.glPointParameterfv ((jget (this).gl11)) pname params offset)
        pure ()


glPointParameterfv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2 object_ a1 a2 = jmethod object_ "glPointParameterfv_2" (\() -> (glPointParameterfv_j2_impl (javaCast object_ :: JOGL11))) () a1 a2

glPointParameterfv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2_super object_ a1 a2 = (glPointParameterfv_j2_impl (javaCast object_ :: JOGL11)) a1 a2

glPointParameterfv_j2_impl :: JOGL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2_impl this pname params = do
        Control.Monad.void (GL2.glPointParameterfv ((jget (this).gl11)) pname params)
        pure ()

-- The Java overloads of glPointParameterfv by their parameter count
class JArity_JOGL11_glPointParameterfv f_ where
    glPointParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_JOGL11_glPointParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glPointParameterfv = glPointParameterfv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glPointParameterfv (this_ -> a1 -> a2 -> IO r_) where
    glPointParameterfv = glPointParameterfv_j2


glTexCoordPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer object_ a1 a2 a3 a4 = jmethod object_ "glTexCoordPointer" (\() -> (glTexCoordPointer_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glTexCoordPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer_super object_ a1 a2 a3 a4 = (glTexCoordPointer_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glTexCoordPointer_impl :: JOGL11 -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer_impl this size type_ stride offset = do
        Control.Monad.void (GL2.glTexCoordPointer ((jget (this).gl11)) size type_ stride offset)
        pure ()


glTexEnvi :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexEnvi object_ a1 a2 a3 = jmethod object_ "glTexEnvi" (\() -> (glTexEnvi_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glTexEnvi_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexEnvi_super object_ a1 a2 a3 = (glTexEnvi_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glTexEnvi_impl :: JOGL11 -> Int -> Int -> Int -> IO (())
glTexEnvi_impl this target pname param = do
        Control.Monad.void (GL2.glTexEnvi ((jget (this).gl11)) target pname param)
        pure ()


glTexEnviv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexEnviv" (\() -> (glTexEnviv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glTexEnviv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4_super object_ a1 a2 a3 a4 = (glTexEnviv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glTexEnviv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glTexEnviv ((jget (this).gl11)) target pname params offset)
        pure ()


glTexEnviv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3 object_ a1 a2 a3 = jmethod object_ "glTexEnviv_3" (\() -> (glTexEnviv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glTexEnviv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3_super object_ a1 a2 a3 = (glTexEnviv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glTexEnviv_j3_impl :: JOGL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glTexEnviv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glTexEnviv by their parameter count
class JArity_JOGL11_glTexEnviv f_ where
    glTexEnviv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glTexEnviv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexEnviv = glTexEnviv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glTexEnviv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexEnviv = glTexEnviv_j3


glTexParameterfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexParameterfv" (\() -> (glTexParameterfv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glTexParameterfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4_super object_ a1 a2 a3 a4 = (glTexParameterfv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glTexParameterfv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glTexParameterfv ((jget (this).gl11)) target pname params offset)
        pure ()


glTexParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glTexParameterfv_3" (\() -> (glTexParameterfv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glTexParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3_super object_ a1 a2 a3 = (glTexParameterfv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glTexParameterfv_j3_impl :: JOGL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glTexParameterfv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glTexParameterfv by their parameter count
class JArity_JOGL11_glTexParameterfv f_ where
    glTexParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glTexParameterfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexParameterfv = glTexParameterfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_JOGL11_glTexParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexParameterfv = glTexParameterfv_j3


glTexParameteri :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri object_ a1 a2 a3 = jmethod object_ "glTexParameteri" (\() -> (glTexParameteri_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glTexParameteri_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri_super object_ a1 a2 a3 = (glTexParameteri_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glTexParameteri_impl :: JOGL11 -> Int -> Int -> Int -> IO (())
glTexParameteri_impl this target pname param = do
        Control.Monad.void (GL2.glTexParameteri ((jget (this).gl11)) target pname param)
        pure ()


glTexParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexParameteriv" (\() -> (glTexParameteriv_j4_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glTexParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4_super object_ a1 a2 a3 a4 = (glTexParameteriv_j4_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glTexParameteriv_j4_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4_impl this target pname params offset = do
        Control.Monad.void (GL2.glTexParameteriv ((jget (this).gl11)) target pname params offset)
        pure ()


glTexParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glTexParameteriv_3" (\() -> (glTexParameteriv_j3_impl (javaCast object_ :: JOGL11))) () a1 a2 a3

glTexParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3_super object_ a1 a2 a3 = (glTexParameteriv_j3_impl (javaCast object_ :: JOGL11)) a1 a2 a3

glTexParameteriv_j3_impl :: JOGL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3_impl this target pname params = do
        Control.Monad.void (GL2.glTexParameteriv ((jget (this).gl11)) target pname params)
        pure ()

-- The Java overloads of glTexParameteriv by their parameter count
class JArity_JOGL11_glTexParameteriv f_ where
    glTexParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_JOGL11_glTexParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexParameteriv = glTexParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_JOGL11_glTexParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexParameteriv = glTexParameteriv_j3


glTexParameterxv :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameterxv object_ a1 a2 a3 a4 = jmethod object_ "glTexParameterxv" (\() -> (glTexParameterxv_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glTexParameterxv_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameterxv_super object_ a1 a2 a3 a4 = (glTexParameterxv_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glTexParameterxv_impl :: JOGL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameterxv_impl this target pname params offset = do
        Control.Monad.void (GL2.glTexParameteriv ((jget (this).gl11)) target pname params offset)
        pure ()


glVertexPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer object_ a1 a2 a3 a4 = jmethod object_ "glVertexPointer" (\() -> (glVertexPointer_impl (javaCast object_ :: JOGL11))) () a1 a2 a3 a4

glVertexPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer_super object_ a1 a2 a3 a4 = (glVertexPointer_impl (javaCast object_ :: JOGL11)) a1 a2 a3 a4

glVertexPointer_impl :: JOGL11 -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer_impl this size type_ stride offset = do
        Control.Monad.void (GL2.glVertexPointer ((jget (this).gl11)) size type_ stride offset)
        pure ()



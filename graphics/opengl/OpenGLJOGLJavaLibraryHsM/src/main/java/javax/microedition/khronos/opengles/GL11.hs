{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package javax.microedition.khronos.opengles
module GL11 (module GL11, module GL10) where

import GL10 hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, glBindBuffer, glBindBuffer_super, glBindBuffer_impl, glBufferData, glBufferData_super, glBufferData_impl, glBufferSubData, glBufferSubData_super, glBufferSubData_impl, glClipPlanef_j3, glClipPlanef_j3_super, glClipPlanef_j3_impl, glClipPlanef, glClipPlanef_j2, glClipPlanef_j2_super, glClipPlanef_j2_impl, glClipPlanef, glColor4ub, glColor4ub_super, glColor4ub_impl, glColorPointer, glColorPointer_super, glColorPointer_impl, glDeleteBuffers_j3, glDeleteBuffers_j3_super, glDeleteBuffers_j3_impl, glDeleteBuffers, glDeleteBuffers_j2, glDeleteBuffers_j2_super, glDeleteBuffers_j2_impl, glDeleteBuffers, glDrawElements, glDrawElements_super, glDrawElements_impl, glGenBuffers_j3, glGenBuffers_j3_super, glGenBuffers_j3_impl, glGenBuffers, glGenBuffers_j2, glGenBuffers_j2_super, glGenBuffers_j2_impl, glGenBuffers, glGetBufferParameteriv_j4, glGetBufferParameteriv_j4_super, glGetBufferParameteriv_j4_impl, glGetBufferParameteriv, glGetBufferParameteriv_j3, glGetBufferParameteriv_j3_super, glGetBufferParameteriv_j3_impl, glGetBufferParameteriv, glGetClipPlanef_j3, glGetClipPlanef_j3_super, glGetClipPlanef_j3_impl, glGetClipPlanef, glGetClipPlanef_j2, glGetClipPlanef_j2_super, glGetClipPlanef_j2_impl, glGetClipPlanef, glGetFloatv_j3, glGetFloatv_j3_super, glGetFloatv_j3_impl, glGetFloatv, glGetFloatv_j2, glGetFloatv_j2_super, glGetFloatv_j2_impl, glGetFloatv, glGetLightfv_j4, glGetLightfv_j4_super, glGetLightfv_j4_impl, glGetLightfv, glGetLightfv_j3, glGetLightfv_j3_super, glGetLightfv_j3_impl, glGetLightfv, glGetMaterialfv_j4, glGetMaterialfv_j4_super, glGetMaterialfv_j4_impl, glGetMaterialfv, glGetMaterialfv_j3, glGetMaterialfv_j3_super, glGetMaterialfv_j3_impl, glGetMaterialfv, glGetTexEnviv_j4, glGetTexEnviv_j4_super, glGetTexEnviv_j4_impl, glGetTexEnviv, glGetTexEnviv_j3, glGetTexEnviv_j3_super, glGetTexEnviv_j3_impl, glGetTexEnviv, glGetTexParameterfv_j4, glGetTexParameterfv_j4_super, glGetTexParameterfv_j4_impl, glGetTexParameterfv, glGetTexParameterfv_j3, glGetTexParameterfv_j3_super, glGetTexParameterfv_j3_impl, glGetTexParameterfv, glGetTexParameteriv_j4, glGetTexParameteriv_j4_super, glGetTexParameteriv_j4_impl, glGetTexParameteriv, glGetTexParameteriv_j3, glGetTexParameteriv_j3_super, glGetTexParameteriv_j3_impl, glGetTexParameteriv, glIsBuffer, glIsBuffer_super, glIsBuffer_impl, glIsEnabled, glIsEnabled_super, glIsEnabled_impl, glIsTexture, glIsTexture_super, glIsTexture_impl, glNormalPointer, glNormalPointer_super, glNormalPointer_impl, glPointParameterf, glPointParameterf_super, glPointParameterf_impl, glPointParameterfv_j3, glPointParameterfv_j3_super, glPointParameterfv_j3_impl, glPointParameterfv, glPointParameterfv_j2, glPointParameterfv_j2_super, glPointParameterfv_j2_impl, glPointParameterfv, glTexCoordPointer, glTexCoordPointer_super, glTexCoordPointer_impl, glTexEnvi, glTexEnvi_super, glTexEnvi_impl, glTexEnviv_j4, glTexEnviv_j4_super, glTexEnviv_j4_impl, glTexEnviv, glTexEnviv_j3, glTexEnviv_j3_super, glTexEnviv_j3_impl, glTexEnviv, glTexParameterfv_j4, glTexParameterfv_j4_super, glTexParameterfv_j4_impl, glTexParameterfv, glTexParameterfv_j3, glTexParameterfv_j3_super, glTexParameterfv_j3_impl, glTexParameterfv, glTexParameteri, glTexParameteri_super, glTexParameteri_impl, glTexParameteriv_j4, glTexParameteriv_j4_super, glTexParameteriv_j4_impl, glTexParameteriv, glTexParameteriv_j3, glTexParameteriv_j3_super, glTexParameteriv_j3_impl, glTexParameteriv, glVertexPointer, glVertexPointer_super, glVertexPointer_impl, gL_ACTIVE_TEXTURE, gL_ADD_SIGNED, gL_ALPHA_SCALE, gL_ALPHA_TEST_FUNC, gL_ALPHA_TEST_REF, gL_ARRAY_BUFFER, gL_ARRAY_BUFFER_BINDING, gL_BLEND_DST, gL_BLEND_SRC, gL_BUFFER_ACCESS, gL_BUFFER_SIZE, gL_BUFFER_USAGE, gL_CLIENT_ACTIVE_TEXTURE, gL_CLIP_PLANE0, gL_CLIP_PLANE1, gL_CLIP_PLANE2, gL_CLIP_PLANE3, gL_CLIP_PLANE4, gL_CLIP_PLANE5, gL_COLOR_ARRAY_BUFFER_BINDING, gL_COLOR_ARRAY_POINTER, gL_COLOR_ARRAY_SIZE, gL_COLOR_ARRAY_STRIDE, gL_COLOR_ARRAY_TYPE, gL_COLOR_CLEAR_VALUE, gL_COLOR_WRITEMASK, gL_COMBINE, gL_COMBINE_ALPHA, gL_COMBINE_RGB, gL_CONSTANT, gL_COORD_REPLACE_OES, gL_CULL_FACE_MODE, gL_CURRENT_COLOR, gL_CURRENT_NORMAL, gL_CURRENT_TEXTURE_COORDS, gL_DEPTH_CLEAR_VALUE, gL_DEPTH_FUNC, gL_DEPTH_RANGE, gL_DEPTH_WRITEMASK, gL_DOT3_RGB, gL_DOT3_RGBA, gL_DYNAMIC_DRAW, gL_ELEMENT_ARRAY_BUFFER, gL_ELEMENT_ARRAY_BUFFER_BINDING, gL_FRONT_FACE, gL_GENERATE_MIPMAP, gL_GENERATE_MIPMAP_HINT, gL_INTERPOLATE, gL_LINE_WIDTH, gL_LOGIC_OP_MODE, gL_MATRIX_MODE, gL_MAX_CLIP_PLANES, gL_MODELVIEW_MATRIX, gL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES, gL_MODELVIEW_STACK_DEPTH, gL_NORMAL_ARRAY_BUFFER_BINDING, gL_NORMAL_ARRAY_POINTER, gL_NORMAL_ARRAY_STRIDE, gL_NORMAL_ARRAY_TYPE, gL_OPERAND0_ALPHA, gL_OPERAND0_RGB, gL_OPERAND1_ALPHA, gL_OPERAND1_RGB, gL_OPERAND2_ALPHA, gL_OPERAND2_RGB, gL_POINT_DISTANCE_ATTENUATION, gL_POINT_FADE_THRESHOLD_SIZE, gL_POINT_SIZE, gL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES, gL_POINT_SIZE_ARRAY_OES, gL_POINT_SIZE_ARRAY_POINTER_OES, gL_POINT_SIZE_ARRAY_STRIDE_OES, gL_POINT_SIZE_ARRAY_TYPE_OES, gL_POINT_SIZE_MAX, gL_POINT_SIZE_MIN, gL_POINT_SPRITE_OES, gL_POLYGON_OFFSET_FACTOR, gL_POLYGON_OFFSET_UNITS, gL_PREVIOUS, gL_PRIMARY_COLOR, gL_PROJECTION_MATRIX, gL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES, gL_PROJECTION_STACK_DEPTH, gL_RGB_SCALE, gL_SAMPLE_BUFFERS, gL_SAMPLE_COVERAGE_INVERT, gL_SAMPLE_COVERAGE_VALUE, gL_SAMPLES, gL_SCISSOR_BOX, gL_SHADE_MODEL, gL_SRC0_ALPHA, gL_SRC0_RGB, gL_SRC1_ALPHA, gL_SRC1_RGB, gL_SRC2_ALPHA, gL_SRC2_RGB, gL_STATIC_DRAW, gL_STENCIL_CLEAR_VALUE, gL_STENCIL_FAIL, gL_STENCIL_FUNC, gL_STENCIL_PASS_DEPTH_FAIL, gL_STENCIL_PASS_DEPTH_PASS, gL_STENCIL_REF, gL_STENCIL_VALUE_MASK, gL_STENCIL_WRITEMASK, gL_SUBTRACT, gL_TEXTURE_BINDING_2D, gL_TEXTURE_COORD_ARRAY_BUFFER_BINDING, gL_TEXTURE_COORD_ARRAY_POINTER, gL_TEXTURE_COORD_ARRAY_SIZE, gL_TEXTURE_COORD_ARRAY_STRIDE, gL_TEXTURE_COORD_ARRAY_TYPE, gL_TEXTURE_MATRIX, gL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES, gL_TEXTURE_STACK_DEPTH, gL_VERTEX_ARRAY_BUFFER_BINDING, gL_VERTEX_ARRAY_POINTER, gL_VERTEX_ARRAY_SIZE, gL_VERTEX_ARRAY_STRIDE, gL_VERTEX_ARRAY_TYPE, gL_VIEWPORT, gL_WRITE_ONLY, toString)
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
import qualified Buffer -- java.nio.Buffer
import qualified FloatBuffer -- java.nio.FloatBuffer
import qualified IntBuffer -- java.nio.IntBuffer
import qualified GL10

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GL11 = GL11
    { header_ :: JavaHeader
    }

instance JavaNull GL11 where
    javaNull = javaNullRecord "GL11"

instance JavaEquals GL11 where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GL11 where
    (==) = jrecordEquals

instance JavaObjectClass GL11 where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "javax.microedition.khronos.opengles.GL11"

gL_ACTIVE_TEXTURE :: Int
gL_ACTIVE_TEXTURE = 34016

gL_ADD_SIGNED :: Int
gL_ADD_SIGNED = 34164

gL_ALPHA_SCALE :: Int
gL_ALPHA_SCALE = 3356

gL_ALPHA_TEST_FUNC :: Int
gL_ALPHA_TEST_FUNC = 3009

gL_ALPHA_TEST_REF :: Int
gL_ALPHA_TEST_REF = 3010

gL_ARRAY_BUFFER :: Int
gL_ARRAY_BUFFER = 34962

gL_ARRAY_BUFFER_BINDING :: Int
gL_ARRAY_BUFFER_BINDING = 34964

gL_BLEND_DST :: Int
gL_BLEND_DST = 3040

gL_BLEND_SRC :: Int
gL_BLEND_SRC = 3041

gL_BUFFER_ACCESS :: Int
gL_BUFFER_ACCESS = 35003

gL_BUFFER_SIZE :: Int
gL_BUFFER_SIZE = 34660

gL_BUFFER_USAGE :: Int
gL_BUFFER_USAGE = 34661

gL_CLIENT_ACTIVE_TEXTURE :: Int
gL_CLIENT_ACTIVE_TEXTURE = 34017

gL_CLIP_PLANE0 :: Int
gL_CLIP_PLANE0 = 12288

gL_CLIP_PLANE1 :: Int
gL_CLIP_PLANE1 = 12289

gL_CLIP_PLANE2 :: Int
gL_CLIP_PLANE2 = 12290

gL_CLIP_PLANE3 :: Int
gL_CLIP_PLANE3 = 12291

gL_CLIP_PLANE4 :: Int
gL_CLIP_PLANE4 = 12292

gL_CLIP_PLANE5 :: Int
gL_CLIP_PLANE5 = 12293

gL_COLOR_ARRAY_BUFFER_BINDING :: Int
gL_COLOR_ARRAY_BUFFER_BINDING = 34968

gL_COLOR_ARRAY_POINTER :: Int
gL_COLOR_ARRAY_POINTER = 32912

gL_COLOR_ARRAY_SIZE :: Int
gL_COLOR_ARRAY_SIZE = 32897

gL_COLOR_ARRAY_STRIDE :: Int
gL_COLOR_ARRAY_STRIDE = 32899

gL_COLOR_ARRAY_TYPE :: Int
gL_COLOR_ARRAY_TYPE = 32898

gL_COLOR_CLEAR_VALUE :: Int
gL_COLOR_CLEAR_VALUE = 3106

gL_COLOR_WRITEMASK :: Int
gL_COLOR_WRITEMASK = 3107

gL_COMBINE :: Int
gL_COMBINE = 34160

gL_COMBINE_ALPHA :: Int
gL_COMBINE_ALPHA = 34162

gL_COMBINE_RGB :: Int
gL_COMBINE_RGB = 34161

gL_CONSTANT :: Int
gL_CONSTANT = 34166

gL_COORD_REPLACE_OES :: Int
gL_COORD_REPLACE_OES = 34914

gL_CULL_FACE_MODE :: Int
gL_CULL_FACE_MODE = 2885

gL_CURRENT_COLOR :: Int
gL_CURRENT_COLOR = 2816

gL_CURRENT_NORMAL :: Int
gL_CURRENT_NORMAL = 2818

gL_CURRENT_TEXTURE_COORDS :: Int
gL_CURRENT_TEXTURE_COORDS = 2819

gL_DEPTH_CLEAR_VALUE :: Int
gL_DEPTH_CLEAR_VALUE = 2931

gL_DEPTH_FUNC :: Int
gL_DEPTH_FUNC = 2932

gL_DEPTH_RANGE :: Int
gL_DEPTH_RANGE = 2928

gL_DEPTH_WRITEMASK :: Int
gL_DEPTH_WRITEMASK = 2930

gL_DOT3_RGB :: Int
gL_DOT3_RGB = 34478

gL_DOT3_RGBA :: Int
gL_DOT3_RGBA = 34479

gL_DYNAMIC_DRAW :: Int
gL_DYNAMIC_DRAW = 35048

gL_ELEMENT_ARRAY_BUFFER :: Int
gL_ELEMENT_ARRAY_BUFFER = 34963

gL_ELEMENT_ARRAY_BUFFER_BINDING :: Int
gL_ELEMENT_ARRAY_BUFFER_BINDING = 34965

gL_FRONT_FACE :: Int
gL_FRONT_FACE = 2886

gL_GENERATE_MIPMAP :: Int
gL_GENERATE_MIPMAP = 33169

gL_GENERATE_MIPMAP_HINT :: Int
gL_GENERATE_MIPMAP_HINT = 33170

gL_INTERPOLATE :: Int
gL_INTERPOLATE = 34165

gL_LINE_WIDTH :: Int
gL_LINE_WIDTH = 2849

gL_LOGIC_OP_MODE :: Int
gL_LOGIC_OP_MODE = 3056

gL_MATRIX_MODE :: Int
gL_MATRIX_MODE = 2976

gL_MAX_CLIP_PLANES :: Int
gL_MAX_CLIP_PLANES = 3378

gL_MODELVIEW_MATRIX :: Int
gL_MODELVIEW_MATRIX = 2982

gL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES :: Int
gL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES = 35213

gL_MODELVIEW_STACK_DEPTH :: Int
gL_MODELVIEW_STACK_DEPTH = 2979

gL_NORMAL_ARRAY_BUFFER_BINDING :: Int
gL_NORMAL_ARRAY_BUFFER_BINDING = 34967

gL_NORMAL_ARRAY_POINTER :: Int
gL_NORMAL_ARRAY_POINTER = 32911

gL_NORMAL_ARRAY_STRIDE :: Int
gL_NORMAL_ARRAY_STRIDE = 32895

gL_NORMAL_ARRAY_TYPE :: Int
gL_NORMAL_ARRAY_TYPE = 32894

gL_OPERAND0_ALPHA :: Int
gL_OPERAND0_ALPHA = 34200

gL_OPERAND0_RGB :: Int
gL_OPERAND0_RGB = 34192

gL_OPERAND1_ALPHA :: Int
gL_OPERAND1_ALPHA = 34201

gL_OPERAND1_RGB :: Int
gL_OPERAND1_RGB = 34193

gL_OPERAND2_ALPHA :: Int
gL_OPERAND2_ALPHA = 34202

gL_OPERAND2_RGB :: Int
gL_OPERAND2_RGB = 34194

gL_POINT_DISTANCE_ATTENUATION :: Int
gL_POINT_DISTANCE_ATTENUATION = 33065

gL_POINT_FADE_THRESHOLD_SIZE :: Int
gL_POINT_FADE_THRESHOLD_SIZE = 33064

gL_POINT_SIZE :: Int
gL_POINT_SIZE = 2833

gL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES :: Int
gL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES = 35743

gL_POINT_SIZE_ARRAY_OES :: Int
gL_POINT_SIZE_ARRAY_OES = 35740

gL_POINT_SIZE_ARRAY_POINTER_OES :: Int
gL_POINT_SIZE_ARRAY_POINTER_OES = 35212

gL_POINT_SIZE_ARRAY_STRIDE_OES :: Int
gL_POINT_SIZE_ARRAY_STRIDE_OES = 35211

gL_POINT_SIZE_ARRAY_TYPE_OES :: Int
gL_POINT_SIZE_ARRAY_TYPE_OES = 35210

gL_POINT_SIZE_MAX :: Int
gL_POINT_SIZE_MAX = 33063

gL_POINT_SIZE_MIN :: Int
gL_POINT_SIZE_MIN = 33062

gL_POINT_SPRITE_OES :: Int
gL_POINT_SPRITE_OES = 34913

gL_POLYGON_OFFSET_FACTOR :: Int
gL_POLYGON_OFFSET_FACTOR = 32824

gL_POLYGON_OFFSET_UNITS :: Int
gL_POLYGON_OFFSET_UNITS = 10752

gL_PREVIOUS :: Int
gL_PREVIOUS = 34168

gL_PRIMARY_COLOR :: Int
gL_PRIMARY_COLOR = 34167

gL_PROJECTION_MATRIX :: Int
gL_PROJECTION_MATRIX = 2983

gL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES :: Int
gL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES = 35214

gL_PROJECTION_STACK_DEPTH :: Int
gL_PROJECTION_STACK_DEPTH = 2980

gL_RGB_SCALE :: Int
gL_RGB_SCALE = 34163

gL_SAMPLE_BUFFERS :: Int
gL_SAMPLE_BUFFERS = 32936

gL_SAMPLE_COVERAGE_INVERT :: Int
gL_SAMPLE_COVERAGE_INVERT = 32939

gL_SAMPLE_COVERAGE_VALUE :: Int
gL_SAMPLE_COVERAGE_VALUE = 32938

gL_SAMPLES :: Int
gL_SAMPLES = 32937

gL_SCISSOR_BOX :: Int
gL_SCISSOR_BOX = 3088

gL_SHADE_MODEL :: Int
gL_SHADE_MODEL = 2900

gL_SRC0_ALPHA :: Int
gL_SRC0_ALPHA = 34184

gL_SRC0_RGB :: Int
gL_SRC0_RGB = 34176

gL_SRC1_ALPHA :: Int
gL_SRC1_ALPHA = 34185

gL_SRC1_RGB :: Int
gL_SRC1_RGB = 34177

gL_SRC2_ALPHA :: Int
gL_SRC2_ALPHA = 34186

gL_SRC2_RGB :: Int
gL_SRC2_RGB = 34178

gL_STATIC_DRAW :: Int
gL_STATIC_DRAW = 35044

gL_STENCIL_CLEAR_VALUE :: Int
gL_STENCIL_CLEAR_VALUE = 2961

gL_STENCIL_FAIL :: Int
gL_STENCIL_FAIL = 2964

gL_STENCIL_FUNC :: Int
gL_STENCIL_FUNC = 2962

gL_STENCIL_PASS_DEPTH_FAIL :: Int
gL_STENCIL_PASS_DEPTH_FAIL = 2965

gL_STENCIL_PASS_DEPTH_PASS :: Int
gL_STENCIL_PASS_DEPTH_PASS = 2966

gL_STENCIL_REF :: Int
gL_STENCIL_REF = 2967

gL_STENCIL_VALUE_MASK :: Int
gL_STENCIL_VALUE_MASK = 2963

gL_STENCIL_WRITEMASK :: Int
gL_STENCIL_WRITEMASK = 2968

gL_SUBTRACT :: Int
gL_SUBTRACT = 34023

gL_TEXTURE_BINDING_2D :: Int
gL_TEXTURE_BINDING_2D = 32873

gL_TEXTURE_COORD_ARRAY_BUFFER_BINDING :: Int
gL_TEXTURE_COORD_ARRAY_BUFFER_BINDING = 34970

gL_TEXTURE_COORD_ARRAY_POINTER :: Int
gL_TEXTURE_COORD_ARRAY_POINTER = 32914

gL_TEXTURE_COORD_ARRAY_SIZE :: Int
gL_TEXTURE_COORD_ARRAY_SIZE = 32904

gL_TEXTURE_COORD_ARRAY_STRIDE :: Int
gL_TEXTURE_COORD_ARRAY_STRIDE = 32906

gL_TEXTURE_COORD_ARRAY_TYPE :: Int
gL_TEXTURE_COORD_ARRAY_TYPE = 32905

gL_TEXTURE_MATRIX :: Int
gL_TEXTURE_MATRIX = 2984

gL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES :: Int
gL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES = 35215

gL_TEXTURE_STACK_DEPTH :: Int
gL_TEXTURE_STACK_DEPTH = 2981

gL_VERTEX_ARRAY_BUFFER_BINDING :: Int
gL_VERTEX_ARRAY_BUFFER_BINDING = 34966

gL_VERTEX_ARRAY_POINTER :: Int
gL_VERTEX_ARRAY_POINTER = 32910

gL_VERTEX_ARRAY_SIZE :: Int
gL_VERTEX_ARRAY_SIZE = 32890

gL_VERTEX_ARRAY_STRIDE :: Int
gL_VERTEX_ARRAY_STRIDE = 32892

gL_VERTEX_ARRAY_TYPE :: Int
gL_VERTEX_ARRAY_TYPE = 32891

gL_VIEWPORT :: Int
gL_VIEWPORT = 2978

gL_WRITE_ONLY :: Int
gL_WRITE_ONLY = 35001

fromHeader_ :: JavaHeader -> GL11
fromHeader_ header = GL11 header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GL11 header)
    GL10.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


glBindBuffer :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindBuffer object_ a1 a2 = jmethod object_ "glBindBuffer" (\() -> (glBindBuffer_impl (javaCast object_ :: GL11))) () a1 a2

glBindBuffer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindBuffer_super object_ a1 a2 = (glBindBuffer_impl (javaCast object_ :: GL11)) a1 a2

glBindBuffer_impl :: GL11 -> Int -> Int -> IO (())
glBindBuffer_impl this target buffer = javaAbstractMethod "glBindBuffer"


glBufferData :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData object_ a1 a2 a3 a4 = jmethod object_ "glBufferData" (\() -> (glBufferData_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glBufferData_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData_super object_ a1 a2 a3 a4 = (glBufferData_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glBufferData_impl :: GL11 -> Int -> Int -> Buffer.Buffer -> Int -> IO (())
glBufferData_impl this target size data_ usage = javaAbstractMethod "glBufferData"


glBufferSubData :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData object_ a1 a2 a3 a4 = jmethod object_ "glBufferSubData" (\() -> (glBufferSubData_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glBufferSubData_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData_super object_ a1 a2 a3 a4 = (glBufferSubData_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glBufferSubData_impl :: GL11 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glBufferSubData_impl this target offset size data_ = javaAbstractMethod "glBufferSubData"


glClipPlanef_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3 object_ a1 a2 a3 = jmethod object_ "glClipPlanef" (\() -> (glClipPlanef_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glClipPlanef_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3_super object_ a1 a2 a3 = (glClipPlanef_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glClipPlanef_j3_impl :: GL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glClipPlanef_j3_impl this plane equation offset = javaAbstractMethod "glClipPlanef"


glClipPlanef_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2 object_ a1 a2 = jmethod object_ "glClipPlanef_2" (\() -> (glClipPlanef_j2_impl (javaCast object_ :: GL11))) () a1 a2

glClipPlanef_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2_super object_ a1 a2 = (glClipPlanef_j2_impl (javaCast object_ :: GL11)) a1 a2

glClipPlanef_j2_impl :: GL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glClipPlanef_j2_impl this plane equation = javaAbstractMethod "glClipPlanef"

-- The Java overloads of glClipPlanef by their parameter count
class JArity_GL11_glClipPlanef f_ where
    glClipPlanef :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glClipPlanef (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glClipPlanef = glClipPlanef_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glClipPlanef (this_ -> a1 -> a2 -> IO r_) where
    glClipPlanef = glClipPlanef_j2


glColor4ub :: (JavaObjectClass this_) => this_ -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub object_ a1 a2 a3 a4 = jmethod object_ "glColor4ub" (\() -> (glColor4ub_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glColor4ub_super :: (JavaObjectClass this_) => this_ -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub_super object_ a1 a2 a3 a4 = (glColor4ub_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glColor4ub_impl :: GL11 -> Int8 -> Int8 -> Int8 -> Int8 -> IO (())
glColor4ub_impl this red green blue alpha = javaAbstractMethod "glColor4ub"


glColorPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glColorPointer object_ a1 a2 a3 a4 = jmethod object_ "glColorPointer" (\() -> (glColorPointer_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glColorPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glColorPointer_super object_ a1 a2 a3 a4 = (glColorPointer_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glColorPointer_impl :: GL11 -> Int -> Int -> Int -> Int -> IO (())
glColorPointer_impl this size type_ stride offset = javaAbstractMethod "glColorPointer"


glDeleteBuffers_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3 object_ a1 a2 a3 = jmethod object_ "glDeleteBuffers" (\() -> (glDeleteBuffers_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glDeleteBuffers_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3_super object_ a1 a2 a3 = (glDeleteBuffers_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glDeleteBuffers_j3_impl :: GL11 -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteBuffers_j3_impl this n buffers offset = javaAbstractMethod "glDeleteBuffers"


glDeleteBuffers_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2 object_ a1 a2 = jmethod object_ "glDeleteBuffers_2" (\() -> (glDeleteBuffers_j2_impl (javaCast object_ :: GL11))) () a1 a2

glDeleteBuffers_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2_super object_ a1 a2 = (glDeleteBuffers_j2_impl (javaCast object_ :: GL11)) a1 a2

glDeleteBuffers_j2_impl :: GL11 -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteBuffers_j2_impl this n buffers = javaAbstractMethod "glDeleteBuffers"

-- The Java overloads of glDeleteBuffers by their parameter count
class JArity_GL11_glDeleteBuffers f_ where
    glDeleteBuffers :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glDeleteBuffers (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glDeleteBuffers = glDeleteBuffers_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glDeleteBuffers (this_ -> a1 -> a2 -> IO r_) where
    glDeleteBuffers = glDeleteBuffers_j2


glDrawElements :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glDrawElements object_ a1 a2 a3 a4 = jmethod object_ "glDrawElements" (\() -> (glDrawElements_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glDrawElements_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glDrawElements_super object_ a1 a2 a3 a4 = (glDrawElements_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glDrawElements_impl :: GL11 -> Int -> Int -> Int -> Int -> IO (())
glDrawElements_impl this mode count type_ offset = javaAbstractMethod "glDrawElements"


glGenBuffers_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3 object_ a1 a2 a3 = jmethod object_ "glGenBuffers" (\() -> (glGenBuffers_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGenBuffers_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3_super object_ a1 a2 a3 = (glGenBuffers_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGenBuffers_j3_impl :: GL11 -> Int -> JavaArray (Int) -> Int -> IO (())
glGenBuffers_j3_impl this n buffers offset = javaAbstractMethod "glGenBuffers"


glGenBuffers_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2 object_ a1 a2 = jmethod object_ "glGenBuffers_2" (\() -> (glGenBuffers_j2_impl (javaCast object_ :: GL11))) () a1 a2

glGenBuffers_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2_super object_ a1 a2 = (glGenBuffers_j2_impl (javaCast object_ :: GL11)) a1 a2

glGenBuffers_j2_impl :: GL11 -> Int -> IntBuffer.IntBuffer -> IO (())
glGenBuffers_j2_impl this n buffers = javaAbstractMethod "glGenBuffers"

-- The Java overloads of glGenBuffers by their parameter count
class JArity_GL11_glGenBuffers f_ where
    glGenBuffers :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glGenBuffers (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGenBuffers = glGenBuffers_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glGenBuffers (this_ -> a1 -> a2 -> IO r_) where
    glGenBuffers = glGenBuffers_j2


glGetBufferParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetBufferParameteriv" (\() -> (glGetBufferParameteriv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetBufferParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4_super object_ a1 a2 a3 a4 = (glGetBufferParameteriv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetBufferParameteriv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetBufferParameteriv_j4_impl this target pname params offset = javaAbstractMethod "glGetBufferParameteriv"


glGetBufferParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glGetBufferParameteriv_3" (\() -> (glGetBufferParameteriv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetBufferParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3_super object_ a1 a2 a3 = (glGetBufferParameteriv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetBufferParameteriv_j3_impl :: GL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetBufferParameteriv_j3_impl this target pname params = javaAbstractMethod "glGetBufferParameteriv"

-- The Java overloads of glGetBufferParameteriv by their parameter count
class JArity_GL11_glGetBufferParameteriv f_ where
    glGetBufferParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetBufferParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetBufferParameteriv = glGetBufferParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glGetBufferParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetBufferParameteriv = glGetBufferParameteriv_j3


glGetClipPlanef_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3 object_ a1 a2 a3 = jmethod object_ "glGetClipPlanef" (\() -> (glGetClipPlanef_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetClipPlanef_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3_super object_ a1 a2 a3 = (glGetClipPlanef_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetClipPlanef_j3_impl :: GL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glGetClipPlanef_j3_impl this pname eqn offset = javaAbstractMethod "glGetClipPlanef"


glGetClipPlanef_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2 object_ a1 a2 = jmethod object_ "glGetClipPlanef_2" (\() -> (glGetClipPlanef_j2_impl (javaCast object_ :: GL11))) () a1 a2

glGetClipPlanef_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2_super object_ a1 a2 = (glGetClipPlanef_j2_impl (javaCast object_ :: GL11)) a1 a2

glGetClipPlanef_j2_impl :: GL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetClipPlanef_j2_impl this pname eqn = javaAbstractMethod "glGetClipPlanef"

-- The Java overloads of glGetClipPlanef by their parameter count
class JArity_GL11_glGetClipPlanef f_ where
    glGetClipPlanef :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glGetClipPlanef (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetClipPlanef = glGetClipPlanef_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glGetClipPlanef (this_ -> a1 -> a2 -> IO r_) where
    glGetClipPlanef = glGetClipPlanef_j2


glGetFloatv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3 object_ a1 a2 a3 = jmethod object_ "glGetFloatv" (\() -> (glGetFloatv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetFloatv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3_super object_ a1 a2 a3 = (glGetFloatv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetFloatv_j3_impl :: GL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glGetFloatv_j3_impl this pname params offset = javaAbstractMethod "glGetFloatv"


glGetFloatv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2 object_ a1 a2 = jmethod object_ "glGetFloatv_2" (\() -> (glGetFloatv_j2_impl (javaCast object_ :: GL11))) () a1 a2

glGetFloatv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2_super object_ a1 a2 = (glGetFloatv_j2_impl (javaCast object_ :: GL11)) a1 a2

glGetFloatv_j2_impl :: GL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetFloatv_j2_impl this pname params = javaAbstractMethod "glGetFloatv"

-- The Java overloads of glGetFloatv by their parameter count
class JArity_GL11_glGetFloatv f_ where
    glGetFloatv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glGetFloatv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetFloatv = glGetFloatv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glGetFloatv (this_ -> a1 -> a2 -> IO r_) where
    glGetFloatv = glGetFloatv_j2


glGetLightfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetLightfv" (\() -> (glGetLightfv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetLightfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4_super object_ a1 a2 a3 a4 = (glGetLightfv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetLightfv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetLightfv_j4_impl this light pname params offset = javaAbstractMethod "glGetLightfv"


glGetLightfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetLightfv_3" (\() -> (glGetLightfv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetLightfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3_super object_ a1 a2 a3 = (glGetLightfv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetLightfv_j3_impl :: GL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetLightfv_j3_impl this light pname params = javaAbstractMethod "glGetLightfv"

-- The Java overloads of glGetLightfv by their parameter count
class JArity_GL11_glGetLightfv f_ where
    glGetLightfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetLightfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetLightfv = glGetLightfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glGetLightfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetLightfv = glGetLightfv_j3


glGetMaterialfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetMaterialfv" (\() -> (glGetMaterialfv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetMaterialfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4_super object_ a1 a2 a3 a4 = (glGetMaterialfv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetMaterialfv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetMaterialfv_j4_impl this face pname params offset = javaAbstractMethod "glGetMaterialfv"


glGetMaterialfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetMaterialfv_3" (\() -> (glGetMaterialfv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetMaterialfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3_super object_ a1 a2 a3 = (glGetMaterialfv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetMaterialfv_j3_impl :: GL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetMaterialfv_j3_impl this face pname params = javaAbstractMethod "glGetMaterialfv"

-- The Java overloads of glGetMaterialfv by their parameter count
class JArity_GL11_glGetMaterialfv f_ where
    glGetMaterialfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetMaterialfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetMaterialfv = glGetMaterialfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glGetMaterialfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetMaterialfv = glGetMaterialfv_j3


glGetTexEnviv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexEnviv" (\() -> (glGetTexEnviv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetTexEnviv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4_super object_ a1 a2 a3 a4 = (glGetTexEnviv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetTexEnviv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexEnviv_j4_impl this env pname params offset = javaAbstractMethod "glGetTexEnviv"


glGetTexEnviv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexEnviv_3" (\() -> (glGetTexEnviv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetTexEnviv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3_super object_ a1 a2 a3 = (glGetTexEnviv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetTexEnviv_j3_impl :: GL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexEnviv_j3_impl this env pname params = javaAbstractMethod "glGetTexEnviv"

-- The Java overloads of glGetTexEnviv by their parameter count
class JArity_GL11_glGetTexEnviv f_ where
    glGetTexEnviv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetTexEnviv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexEnviv = glGetTexEnviv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glGetTexEnviv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexEnviv = glGetTexEnviv_j3


glGetTexParameterfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexParameterfv" (\() -> (glGetTexParameterfv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetTexParameterfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4_super object_ a1 a2 a3 a4 = (glGetTexParameterfv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetTexParameterfv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glGetTexParameterfv_j4_impl this target pname params offset = javaAbstractMethod "glGetTexParameterfv"


glGetTexParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexParameterfv_3" (\() -> (glGetTexParameterfv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetTexParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3_super object_ a1 a2 a3 = (glGetTexParameterfv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetTexParameterfv_j3_impl :: GL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glGetTexParameterfv_j3_impl this target pname params = javaAbstractMethod "glGetTexParameterfv"

-- The Java overloads of glGetTexParameterfv by their parameter count
class JArity_GL11_glGetTexParameterfv f_ where
    glGetTexParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetTexParameterfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexParameterfv = glGetTexParameterfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glGetTexParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexParameterfv = glGetTexParameterfv_j3


glGetTexParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glGetTexParameteriv" (\() -> (glGetTexParameteriv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glGetTexParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4_super object_ a1 a2 a3 a4 = (glGetTexParameteriv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glGetTexParameteriv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glGetTexParameteriv_j4_impl this target pname params offset = javaAbstractMethod "glGetTexParameteriv"


glGetTexParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glGetTexParameteriv_3" (\() -> (glGetTexParameteriv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glGetTexParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3_super object_ a1 a2 a3 = (glGetTexParameteriv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glGetTexParameteriv_j3_impl :: GL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glGetTexParameteriv_j3_impl this target pname params = javaAbstractMethod "glGetTexParameteriv"

-- The Java overloads of glGetTexParameteriv by their parameter count
class JArity_GL11_glGetTexParameteriv f_ where
    glGetTexParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glGetTexParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glGetTexParameteriv = glGetTexParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glGetTexParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetTexParameteriv = glGetTexParameteriv_j3


glIsBuffer :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsBuffer object_ a1 = jmethod object_ "glIsBuffer" (\() -> (glIsBuffer_impl (javaCast object_ :: GL11))) () a1

glIsBuffer_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsBuffer_super object_ a1 = (glIsBuffer_impl (javaCast object_ :: GL11)) a1

glIsBuffer_impl :: GL11 -> Int -> IO (Bool)
glIsBuffer_impl this buffer = javaAbstractMethod "glIsBuffer"


glIsEnabled :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsEnabled object_ a1 = jmethod object_ "glIsEnabled" (\() -> (glIsEnabled_impl (javaCast object_ :: GL11))) () a1

glIsEnabled_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsEnabled_super object_ a1 = (glIsEnabled_impl (javaCast object_ :: GL11)) a1

glIsEnabled_impl :: GL11 -> Int -> IO (Bool)
glIsEnabled_impl this cap = javaAbstractMethod "glIsEnabled"


glIsTexture :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsTexture object_ a1 = jmethod object_ "glIsTexture" (\() -> (glIsTexture_impl (javaCast object_ :: GL11))) () a1

glIsTexture_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Bool)
glIsTexture_super object_ a1 = (glIsTexture_impl (javaCast object_ :: GL11)) a1

glIsTexture_impl :: GL11 -> Int -> IO (Bool)
glIsTexture_impl this texture = javaAbstractMethod "glIsTexture"


glNormalPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glNormalPointer object_ a1 a2 a3 = jmethod object_ "glNormalPointer" (\() -> (glNormalPointer_impl (javaCast object_ :: GL11))) () a1 a2 a3

glNormalPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glNormalPointer_super object_ a1 a2 a3 = (glNormalPointer_impl (javaCast object_ :: GL11)) a1 a2 a3

glNormalPointer_impl :: GL11 -> Int -> Int -> Int -> IO (())
glNormalPointer_impl this type_ stride offset = javaAbstractMethod "glNormalPointer"


glPointParameterf :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glPointParameterf object_ a1 a2 = jmethod object_ "glPointParameterf" (\() -> (glPointParameterf_impl (javaCast object_ :: GL11))) () a1 a2

glPointParameterf_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glPointParameterf_super object_ a1 a2 = (glPointParameterf_impl (javaCast object_ :: GL11)) a1 a2

glPointParameterf_impl :: GL11 -> Int -> Float -> IO (())
glPointParameterf_impl this pname param = javaAbstractMethod "glPointParameterf"


glPointParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glPointParameterfv" (\() -> (glPointParameterfv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glPointParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3_super object_ a1 a2 a3 = (glPointParameterfv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glPointParameterfv_j3_impl :: GL11 -> Int -> JavaArray (Float) -> Int -> IO (())
glPointParameterfv_j3_impl this pname params offset = javaAbstractMethod "glPointParameterfv"


glPointParameterfv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2 object_ a1 a2 = jmethod object_ "glPointParameterfv_2" (\() -> (glPointParameterfv_j2_impl (javaCast object_ :: GL11))) () a1 a2

glPointParameterfv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2_super object_ a1 a2 = (glPointParameterfv_j2_impl (javaCast object_ :: GL11)) a1 a2

glPointParameterfv_j2_impl :: GL11 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glPointParameterfv_j2_impl this pname params = javaAbstractMethod "glPointParameterfv"

-- The Java overloads of glPointParameterfv by their parameter count
class JArity_GL11_glPointParameterfv f_ where
    glPointParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL11_glPointParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glPointParameterfv = glPointParameterfv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glPointParameterfv (this_ -> a1 -> a2 -> IO r_) where
    glPointParameterfv = glPointParameterfv_j2


glTexCoordPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer object_ a1 a2 a3 a4 = jmethod object_ "glTexCoordPointer" (\() -> (glTexCoordPointer_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glTexCoordPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer_super object_ a1 a2 a3 a4 = (glTexCoordPointer_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glTexCoordPointer_impl :: GL11 -> Int -> Int -> Int -> Int -> IO (())
glTexCoordPointer_impl this size type_ stride offset = javaAbstractMethod "glTexCoordPointer"


glTexEnvi :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexEnvi object_ a1 a2 a3 = jmethod object_ "glTexEnvi" (\() -> (glTexEnvi_impl (javaCast object_ :: GL11))) () a1 a2 a3

glTexEnvi_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexEnvi_super object_ a1 a2 a3 = (glTexEnvi_impl (javaCast object_ :: GL11)) a1 a2 a3

glTexEnvi_impl :: GL11 -> Int -> Int -> Int -> IO (())
glTexEnvi_impl this target pname param = javaAbstractMethod "glTexEnvi"


glTexEnviv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexEnviv" (\() -> (glTexEnviv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glTexEnviv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4_super object_ a1 a2 a3 a4 = (glTexEnviv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glTexEnviv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexEnviv_j4_impl this target pname params offset = javaAbstractMethod "glTexEnviv"


glTexEnviv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3 object_ a1 a2 a3 = jmethod object_ "glTexEnviv_3" (\() -> (glTexEnviv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glTexEnviv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3_super object_ a1 a2 a3 = (glTexEnviv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glTexEnviv_j3_impl :: GL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexEnviv_j3_impl this target pname params = javaAbstractMethod "glTexEnviv"

-- The Java overloads of glTexEnviv by their parameter count
class JArity_GL11_glTexEnviv f_ where
    glTexEnviv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glTexEnviv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexEnviv = glTexEnviv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glTexEnviv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexEnviv = glTexEnviv_j3


glTexParameterfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexParameterfv" (\() -> (glTexParameterfv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glTexParameterfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4_super object_ a1 a2 a3 a4 = (glTexParameterfv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glTexParameterfv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexParameterfv_j4_impl this target pname params offset = javaAbstractMethod "glTexParameterfv"


glTexParameterfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3 object_ a1 a2 a3 = jmethod object_ "glTexParameterfv_3" (\() -> (glTexParameterfv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glTexParameterfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3_super object_ a1 a2 a3 = (glTexParameterfv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glTexParameterfv_j3_impl :: GL11 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexParameterfv_j3_impl this target pname params = javaAbstractMethod "glTexParameterfv"

-- The Java overloads of glTexParameterfv by their parameter count
class JArity_GL11_glTexParameterfv f_ where
    glTexParameterfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glTexParameterfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexParameterfv = glTexParameterfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL11_glTexParameterfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexParameterfv = glTexParameterfv_j3


glTexParameteri :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri object_ a1 a2 a3 = jmethod object_ "glTexParameteri" (\() -> (glTexParameteri_impl (javaCast object_ :: GL11))) () a1 a2 a3

glTexParameteri_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri_super object_ a1 a2 a3 = (glTexParameteri_impl (javaCast object_ :: GL11)) a1 a2 a3

glTexParameteri_impl :: GL11 -> Int -> Int -> Int -> IO (())
glTexParameteri_impl this target pname param = javaAbstractMethod "glTexParameteri"


glTexParameteriv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexParameteriv" (\() -> (glTexParameteriv_j4_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glTexParameteriv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4_super object_ a1 a2 a3 a4 = (glTexParameteriv_j4_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glTexParameteriv_j4_impl :: GL11 -> Int -> Int -> JavaArray (Int) -> Int -> IO (())
glTexParameteriv_j4_impl this target pname params offset = javaAbstractMethod "glTexParameteriv"


glTexParameteriv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3 object_ a1 a2 a3 = jmethod object_ "glTexParameteriv_3" (\() -> (glTexParameteriv_j3_impl (javaCast object_ :: GL11))) () a1 a2 a3

glTexParameteriv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3_super object_ a1 a2 a3 = (glTexParameteriv_j3_impl (javaCast object_ :: GL11)) a1 a2 a3

glTexParameteriv_j3_impl :: GL11 -> Int -> Int -> IntBuffer.IntBuffer -> IO (())
glTexParameteriv_j3_impl this target pname params = javaAbstractMethod "glTexParameteriv"

-- The Java overloads of glTexParameteriv by their parameter count
class JArity_GL11_glTexParameteriv f_ where
    glTexParameteriv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Int)), a4 ~ (Int), r_ ~ (())) => JArity_GL11_glTexParameteriv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexParameteriv = glTexParameteriv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL11_glTexParameteriv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexParameteriv = glTexParameteriv_j3


glVertexPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer object_ a1 a2 a3 a4 = jmethod object_ "glVertexPointer" (\() -> (glVertexPointer_impl (javaCast object_ :: GL11))) () a1 a2 a3 a4

glVertexPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer_super object_ a1 a2 a3 a4 = (glVertexPointer_impl (javaCast object_ :: GL11)) a1 a2 a3 a4

glVertexPointer_impl :: GL11 -> Int -> Int -> Int -> Int -> IO (())
glVertexPointer_impl this size type_ stride offset = javaAbstractMethod "glVertexPointer"



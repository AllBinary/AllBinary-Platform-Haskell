{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package javax.microedition.khronos.opengles
module GL10 (module GL10, module GL) where

import GL hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, glActiveTexture, glActiveTexture_super, glActiveTexture_impl, glAlphaFunc, glAlphaFunc_super, glAlphaFunc_impl, glBindTexture, glBindTexture_super, glBindTexture_impl, glBlendFunc, glBlendFunc_super, glBlendFunc_impl, glClear, glClear_super, glClear_impl, glClearColor, glClearColor_super, glClearColor_impl, glClearDepthf, glClearDepthf_super, glClearDepthf_impl, glClearStencil, glClearStencil_super, glClearStencil_impl, glClientActiveTexture, glClientActiveTexture_super, glClientActiveTexture_impl, glColor4f, glColor4f_super, glColor4f_impl, glColorMask, glColorMask_super, glColorMask_impl, glColorPointer, glColorPointer_super, glColorPointer_impl, glCompressedTexImage2D, glCompressedTexImage2D_super, glCompressedTexImage2D_impl, glCompressedTexSubImage2D, glCompressedTexSubImage2D_super, glCompressedTexSubImage2D_impl, glCopyTexImage2D, glCopyTexImage2D_super, glCopyTexImage2D_impl, glCopyTexSubImage2D, glCopyTexSubImage2D_super, glCopyTexSubImage2D_impl, glCullFace, glCullFace_super, glCullFace_impl, glDeleteTextures_j3, glDeleteTextures_j3_super, glDeleteTextures_j3_impl, glDeleteTextures, glDeleteTextures_j2, glDeleteTextures_j2_super, glDeleteTextures_j2_impl, glDeleteTextures, glDepthFunc, glDepthFunc_super, glDepthFunc_impl, glDepthMask, glDepthMask_super, glDepthMask_impl, glDepthRangef, glDepthRangef_super, glDepthRangef_impl, glDisable, glDisable_super, glDisable_impl, glDisableClientState, glDisableClientState_super, glDisableClientState_impl, glDrawArrays, glDrawArrays_super, glDrawArrays_impl, glDrawElements, glDrawElements_super, glDrawElements_impl, glEnable, glEnable_super, glEnable_impl, glEnableClientState, glEnableClientState_super, glEnableClientState_impl, glFinish, glFinish_super, glFinish_impl, glFlush, glFlush_super, glFlush_impl, glFogf, glFogf_super, glFogf_impl, glFogfv_j3, glFogfv_j3_super, glFogfv_j3_impl, glFogfv, glFogfv_j2, glFogfv_j2_super, glFogfv_j2_impl, glFogfv, glFrontFace, glFrontFace_super, glFrontFace_impl, glFrustumf, glFrustumf_super, glFrustumf_impl, glGenTextures_j3, glGenTextures_j3_super, glGenTextures_j3_impl, glGenTextures, glGenTextures_j2, glGenTextures_j2_super, glGenTextures_j2_impl, glGenTextures, glGetError, glGetError_super, glGetError_impl, glGetIntegerv_j3, glGetIntegerv_j3_super, glGetIntegerv_j3_impl, glGetIntegerv, glGetIntegerv_j2, glGetIntegerv_j2_super, glGetIntegerv_j2_impl, glGetIntegerv, glGetString, glGetString_super, glGetString_impl, glHint, glHint_super, glHint_impl, glLightModelf, glLightModelf_super, glLightModelf_impl, glLightModelfv_j3, glLightModelfv_j3_super, glLightModelfv_j3_impl, glLightModelfv, glLightModelfv_j2, glLightModelfv_j2_super, glLightModelfv_j2_impl, glLightModelfv, glLightf, glLightf_super, glLightf_impl, glLightfv_j4, glLightfv_j4_super, glLightfv_j4_impl, glLightfv, glLightfv_j3, glLightfv_j3_super, glLightfv_j3_impl, glLightfv, glLineWidth, glLineWidth_super, glLineWidth_impl, glLoadIdentity, glLoadIdentity_super, glLoadIdentity_impl, glLoadMatrixf_j2, glLoadMatrixf_j2_super, glLoadMatrixf_j2_impl, glLoadMatrixf, glLoadMatrixf_j1, glLoadMatrixf_j1_super, glLoadMatrixf_j1_impl, glLoadMatrixf, glLogicOp, glLogicOp_super, glLogicOp_impl, glMaterialf, glMaterialf_super, glMaterialf_impl, glMaterialfv_j4, glMaterialfv_j4_super, glMaterialfv_j4_impl, glMaterialfv, glMaterialfv_j3, glMaterialfv_j3_super, glMaterialfv_j3_impl, glMaterialfv, glMatrixMode, glMatrixMode_super, glMatrixMode_impl, glMultMatrixf_j2, glMultMatrixf_j2_super, glMultMatrixf_j2_impl, glMultMatrixf, glMultMatrixf_j1, glMultMatrixf_j1_super, glMultMatrixf_j1_impl, glMultMatrixf, glMultiTexCoord4f, glMultiTexCoord4f_super, glMultiTexCoord4f_impl, glNormal3f, glNormal3f_super, glNormal3f_impl, glNormalPointer, glNormalPointer_super, glNormalPointer_impl, glOrthof, glOrthof_super, glOrthof_impl, glPixelStorei, glPixelStorei_super, glPixelStorei_impl, glPointSize, glPointSize_super, glPointSize_impl, glPolygonOffset, glPolygonOffset_super, glPolygonOffset_impl, glPopMatrix, glPopMatrix_super, glPopMatrix_impl, glPushMatrix, glPushMatrix_super, glPushMatrix_impl, glReadPixels, glReadPixels_super, glReadPixels_impl, glRotatef, glRotatef_super, glRotatef_impl, glRotatex, glRotatex_super, glRotatex_impl, glSampleCoverage, glSampleCoverage_super, glSampleCoverage_impl, glScalef, glScalef_super, glScalef_impl, glScalex, glScalex_super, glScalex_impl, glScissor, glScissor_super, glScissor_impl, glShadeModel, glShadeModel_super, glShadeModel_impl, glStencilFunc, glStencilFunc_super, glStencilFunc_impl, glStencilMask, glStencilMask_super, glStencilMask_impl, glStencilOp, glStencilOp_super, glStencilOp_impl, glTexCoordPointer, glTexCoordPointer_super, glTexCoordPointer_impl, glTexEnvf, glTexEnvf_super, glTexEnvf_impl, glTexEnvfv_j4, glTexEnvfv_j4_super, glTexEnvfv_j4_impl, glTexEnvfv, glTexEnvfv_j3, glTexEnvfv_j3_super, glTexEnvfv_j3_impl, glTexEnvfv, glTexImage2D, glTexImage2D_super, glTexImage2D_impl, glTexParameterf, glTexParameterf_super, glTexParameterf_impl, glTexParameteri, glTexParameteri_super, glTexParameteri_impl, glTexSubImage2D, glTexSubImage2D_super, glTexSubImage2D_impl, glTranslatef, glTranslatef_super, glTranslatef_impl, glVertexPointer, glVertexPointer_super, glVertexPointer_impl, glViewport, glViewport_super, glViewport_impl, glBegin, glBegin_super, glBegin_impl, glEnd, glEnd_super, glEnd_impl, glVertex3f, glVertex3f_super, glVertex3f_impl, glPolygonMode, glPolygonMode_super, glPolygonMode_impl, gL_ADD, gL_ALIASED_LINE_WIDTH_RANGE, gL_ALIASED_POINT_SIZE_RANGE, gL_ALPHA, gL_ALPHA_BITS, gL_ALPHA_TEST, gL_ALWAYS, gL_AMBIENT, gL_AMBIENT_AND_DIFFUSE, gL_AND, gL_AND_INVERTED, gL_AND_REVERSE, gL_BACK, gL_BLEND, gL_BLUE_BITS, gL_BYTE, gL_CCW, gL_CLAMP_TO_EDGE, gL_CLEAR, gL_COLOR_ARRAY, gL_COLOR_BUFFER_BIT, gL_COLOR_LOGIC_OP, gL_COLOR_MATERIAL, gL_COMPRESSED_TEXTURE_FORMATS, gL_CONSTANT_ATTENUATION, gL_COPY, gL_COPY_INVERTED, gL_CULL_FACE, gL_CW, gL_DECAL, gL_DECR, gL_DEPTH_BITS, gL_DEPTH_BUFFER_BIT, gL_DEPTH_TEST, gL_DIFFUSE, gL_DITHER, gL_DONT_CARE, gL_DST_ALPHA, gL_DST_COLOR, gL_EMISSION, gL_EQUAL, gL_EQUIV, gL_EXP, gL_EXP2, gL_EXTENSIONS, gL_FALSE, gL_FASTEST, gL_FIXED, gL_FLAT, gL_FLOAT, gL_FOG, gL_FOG_COLOR, gL_FOG_DENSITY, gL_FOG_END, gL_FOG_HINT, gL_FOG_MODE, gL_FOG_START, gL_FRONT, gL_FRONT_AND_BACK, gL_GEQUAL, gL_GREATER, gL_GREEN_BITS, gL_IMPLEMENTATION_COLOR_READ_FORMAT_OES, gL_IMPLEMENTATION_COLOR_READ_TYPE_OES, gL_INCR, gL_INVALID_ENUM, gL_INVALID_OPERATION, gL_INVALID_VALUE, gL_INVERT, gL_KEEP, gL_LEQUAL, gL_LESS, gL_LIGHT_MODEL_AMBIENT, gL_LIGHT_MODEL_TWO_SIDE, gL_LIGHT0, gL_LIGHT1, gL_LIGHT2, gL_LIGHT3, gL_LIGHT4, gL_LIGHT5, gL_LIGHT6, gL_LIGHT7, gL_LIGHTING, gL_LINE_LOOP, gL_LINE_SMOOTH, gL_LINE_SMOOTH_HINT, gL_LINE_STRIP, gL_LINEAR, gL_LINEAR_ATTENUATION, gL_LINEAR_MIPMAP_LINEAR, gL_LINEAR_MIPMAP_NEAREST, gL_LINES, gL_LUMINANCE, gL_LUMINANCE_ALPHA, gL_MAX_ELEMENTS_INDICES, gL_MAX_ELEMENTS_VERTICES, gL_MAX_LIGHTS, gL_MAX_MODELVIEW_STACK_DEPTH, gL_MAX_PROJECTION_STACK_DEPTH, gL_MAX_TEXTURE_SIZE, gL_MAX_TEXTURE_STACK_DEPTH, gL_MAX_TEXTURE_UNITS, gL_MAX_VIEWPORT_DIMS, gL_MODELVIEW, gL_MODULATE, gL_MULTISAMPLE, gL_NAND, gL_NEAREST, gL_NEAREST_MIPMAP_LINEAR, gL_NEAREST_MIPMAP_NEAREST, gL_NEVER, gL_NICEST, gL_NO_ERROR, gL_NOOP, gL_NOR, gL_NORMAL_ARRAY, gL_NORMALIZE, gL_NOTEQUAL, gL_NUM_COMPRESSED_TEXTURE_FORMATS, gL_ONE, gL_ONE_MINUS_DST_ALPHA, gL_ONE_MINUS_DST_COLOR, gL_ONE_MINUS_SRC_ALPHA, gL_ONE_MINUS_SRC_COLOR, gL_OR, gL_OR_INVERTED, gL_OR_REVERSE, gL_OUT_OF_MEMORY, gL_PACK_ALIGNMENT, gL_PALETTE4_R5_G6_B5_OES, gL_PALETTE4_RGB5_A1_OES, gL_PALETTE4_RGB8_OES, gL_PALETTE4_RGBA4_OES, gL_PALETTE4_RGBA8_OES, gL_PALETTE8_R5_G6_B5_OES, gL_PALETTE8_RGB5_A1_OES, gL_PALETTE8_RGB8_OES, gL_PALETTE8_RGBA4_OES, gL_PALETTE8_RGBA8_OES, gL_PERSPECTIVE_CORRECTION_HINT, gL_POINT_SMOOTH, gL_POINT_SMOOTH_HINT, gL_POINTS, gL_POINT_FADE_THRESHOLD_SIZE, gL_POINT_SIZE, gL_POLYGON_OFFSET_FILL, gL_POLYGON_SMOOTH_HINT, gL_POSITION, gL_PROJECTION, gL_QUADRATIC_ATTENUATION, gL_RED_BITS, gL_RENDERER, gL_REPEAT, gL_REPLACE, gL_RESCALE_NORMAL, gL_RGB, gL_RGBA, gL_SAMPLE_ALPHA_TO_COVERAGE, gL_SAMPLE_ALPHA_TO_ONE, gL_SAMPLE_COVERAGE, gL_SCISSOR_TEST, gL_SET, gL_SHININESS, gL_SHORT, gL_SMOOTH, gL_SMOOTH_LINE_WIDTH_RANGE, gL_SMOOTH_POINT_SIZE_RANGE, gL_SPECULAR, gL_SPOT_CUTOFF, gL_SPOT_DIRECTION, gL_SPOT_EXPONENT, gL_SRC_ALPHA, gL_SRC_ALPHA_SATURATE, gL_SRC_COLOR, gL_STACK_OVERFLOW, gL_STACK_UNDERFLOW, gL_STENCIL_BITS, gL_STENCIL_BUFFER_BIT, gL_STENCIL_TEST, gL_SUBPIXEL_BITS, gL_TEXTURE, gL_TEXTURE_2D, gL_TEXTURE_COORD_ARRAY, gL_TEXTURE_ENV, gL_TEXTURE_ENV_COLOR, gL_TEXTURE_ENV_MODE, gL_TEXTURE_MAG_FILTER, gL_TEXTURE_MIN_FILTER, gL_TEXTURE_WRAP_S, gL_TEXTURE_WRAP_T, gL_TEXTURE0, gL_TEXTURE1, gL_TEXTURE2, gL_TEXTURE3, gL_TEXTURE4, gL_TEXTURE5, gL_TEXTURE6, gL_TEXTURE7, gL_TEXTURE8, gL_TEXTURE9, gL_TEXTURE10, gL_TEXTURE11, gL_TEXTURE12, gL_TEXTURE13, gL_TEXTURE14, gL_TEXTURE15, gL_TEXTURE16, gL_TEXTURE17, gL_TEXTURE18, gL_TEXTURE19, gL_TEXTURE20, gL_TEXTURE21, gL_TEXTURE22, gL_TEXTURE23, gL_TEXTURE24, gL_TEXTURE25, gL_TEXTURE26, gL_TEXTURE27, gL_TEXTURE28, gL_TEXTURE29, gL_TEXTURE30, gL_TEXTURE31, gL_TRIANGLE_FAN, gL_TRIANGLE_STRIP, gL_TRIANGLES, gL_TRUE, gL_UNPACK_ALIGNMENT, gL_UNSIGNED_BYTE, gL_UNSIGNED_SHORT, gL_UNSIGNED_SHORT_4_4_4_4, gL_UNSIGNED_SHORT_5_5_5_1, gL_UNSIGNED_SHORT_5_6_5, gL_VENDOR, gL_VERSION, gL_VERTEX_ARRAY, gL_XOR, gL_ZERO, toString)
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
import qualified GL

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data GL10 = GL10
    { header_ :: JavaHeader
    }

instance JavaNull GL10 where
    javaNull = javaNullRecord "GL10"

instance JavaEquals GL10 where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GL10 where
    (==) = jrecordEquals

instance JavaObjectClass GL10 where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "javax.microedition.khronos.opengles.GL10"

gL_ADD :: Int
gL_ADD = 260

gL_ALIASED_LINE_WIDTH_RANGE :: Int
gL_ALIASED_LINE_WIDTH_RANGE = 33902

gL_ALIASED_POINT_SIZE_RANGE :: Int
gL_ALIASED_POINT_SIZE_RANGE = 33901

gL_ALPHA :: Int
gL_ALPHA = 6406

gL_ALPHA_BITS :: Int
gL_ALPHA_BITS = 3413

gL_ALPHA_TEST :: Int
gL_ALPHA_TEST = 3008

gL_ALWAYS :: Int
gL_ALWAYS = 519

gL_AMBIENT :: Int
gL_AMBIENT = 4608

gL_AMBIENT_AND_DIFFUSE :: Int
gL_AMBIENT_AND_DIFFUSE = 5634

gL_AND :: Int
gL_AND = 5377

gL_AND_INVERTED :: Int
gL_AND_INVERTED = 5380

gL_AND_REVERSE :: Int
gL_AND_REVERSE = 5378

gL_BACK :: Int
gL_BACK = 1029

gL_BLEND :: Int
gL_BLEND = 3042

gL_BLUE_BITS :: Int
gL_BLUE_BITS = 3412

gL_BYTE :: Int
gL_BYTE = 5120

gL_CCW :: Int
gL_CCW = 2305

gL_CLAMP_TO_EDGE :: Int
gL_CLAMP_TO_EDGE = 33071

gL_CLEAR :: Int
gL_CLEAR = 5376

gL_COLOR_ARRAY :: Int
gL_COLOR_ARRAY = 32886

gL_COLOR_BUFFER_BIT :: Int
gL_COLOR_BUFFER_BIT = 16384

gL_COLOR_LOGIC_OP :: Int
gL_COLOR_LOGIC_OP = 3058

gL_COLOR_MATERIAL :: Int
gL_COLOR_MATERIAL = 2903

gL_COMPRESSED_TEXTURE_FORMATS :: Int
gL_COMPRESSED_TEXTURE_FORMATS = 34467

gL_CONSTANT_ATTENUATION :: Int
gL_CONSTANT_ATTENUATION = 4615

gL_COPY :: Int
gL_COPY = 5379

gL_COPY_INVERTED :: Int
gL_COPY_INVERTED = 5388

gL_CULL_FACE :: Int
gL_CULL_FACE = 2884

gL_CW :: Int
gL_CW = 2304

gL_DECAL :: Int
gL_DECAL = 8449

gL_DECR :: Int
gL_DECR = 7683

gL_DEPTH_BITS :: Int
gL_DEPTH_BITS = 3414

gL_DEPTH_BUFFER_BIT :: Int
gL_DEPTH_BUFFER_BIT = 256

gL_DEPTH_TEST :: Int
gL_DEPTH_TEST = 2929

gL_DIFFUSE :: Int
gL_DIFFUSE = 4609

gL_DITHER :: Int
gL_DITHER = 3024

gL_DONT_CARE :: Int
gL_DONT_CARE = 4352

gL_DST_ALPHA :: Int
gL_DST_ALPHA = 772

gL_DST_COLOR :: Int
gL_DST_COLOR = 774

gL_EMISSION :: Int
gL_EMISSION = 5632

gL_EQUAL :: Int
gL_EQUAL = 514

gL_EQUIV :: Int
gL_EQUIV = 5385

gL_EXP :: Int
gL_EXP = 2048

gL_EXP2 :: Int
gL_EXP2 = 2049

gL_EXTENSIONS :: Int
gL_EXTENSIONS = 7939

gL_FALSE :: Int
gL_FALSE = 0

gL_FASTEST :: Int
gL_FASTEST = 4353

gL_FIXED :: Int
gL_FIXED = 5132

gL_FLAT :: Int
gL_FLAT = 7424

gL_FLOAT :: Int
gL_FLOAT = 5126

gL_FOG :: Int
gL_FOG = 2912

gL_FOG_COLOR :: Int
gL_FOG_COLOR = 2918

gL_FOG_DENSITY :: Int
gL_FOG_DENSITY = 2914

gL_FOG_END :: Int
gL_FOG_END = 2916

gL_FOG_HINT :: Int
gL_FOG_HINT = 3156

gL_FOG_MODE :: Int
gL_FOG_MODE = 2917

gL_FOG_START :: Int
gL_FOG_START = 2915

gL_FRONT :: Int
gL_FRONT = 1028

gL_FRONT_AND_BACK :: Int
gL_FRONT_AND_BACK = 1032

gL_GEQUAL :: Int
gL_GEQUAL = 518

gL_GREATER :: Int
gL_GREATER = 516

gL_GREEN_BITS :: Int
gL_GREEN_BITS = 3411

gL_IMPLEMENTATION_COLOR_READ_FORMAT_OES :: Int
gL_IMPLEMENTATION_COLOR_READ_FORMAT_OES = 35739

gL_IMPLEMENTATION_COLOR_READ_TYPE_OES :: Int
gL_IMPLEMENTATION_COLOR_READ_TYPE_OES = 35738

gL_INCR :: Int
gL_INCR = 7682

gL_INVALID_ENUM :: Int
gL_INVALID_ENUM = 1280

gL_INVALID_OPERATION :: Int
gL_INVALID_OPERATION = 1282

gL_INVALID_VALUE :: Int
gL_INVALID_VALUE = 1281

gL_INVERT :: Int
gL_INVERT = 5386

gL_KEEP :: Int
gL_KEEP = 7680

gL_LEQUAL :: Int
gL_LEQUAL = 515

gL_LESS :: Int
gL_LESS = 513

gL_LIGHT_MODEL_AMBIENT :: Int
gL_LIGHT_MODEL_AMBIENT = 2899

gL_LIGHT_MODEL_TWO_SIDE :: Int
gL_LIGHT_MODEL_TWO_SIDE = 2898

gL_LIGHT0 :: Int
gL_LIGHT0 = 16384

gL_LIGHT1 :: Int
gL_LIGHT1 = 16385

gL_LIGHT2 :: Int
gL_LIGHT2 = 16386

gL_LIGHT3 :: Int
gL_LIGHT3 = 16387

gL_LIGHT4 :: Int
gL_LIGHT4 = 16388

gL_LIGHT5 :: Int
gL_LIGHT5 = 16389

gL_LIGHT6 :: Int
gL_LIGHT6 = 16390

gL_LIGHT7 :: Int
gL_LIGHT7 = 16391

gL_LIGHTING :: Int
gL_LIGHTING = 2896

gL_LINE_LOOP :: Int
gL_LINE_LOOP = 2

gL_LINE_SMOOTH :: Int
gL_LINE_SMOOTH = 2848

gL_LINE_SMOOTH_HINT :: Int
gL_LINE_SMOOTH_HINT = 3154

gL_LINE_STRIP :: Int
gL_LINE_STRIP = 3

gL_LINEAR :: Int
gL_LINEAR = 9729

gL_LINEAR_ATTENUATION :: Int
gL_LINEAR_ATTENUATION = 4616

gL_LINEAR_MIPMAP_LINEAR :: Int
gL_LINEAR_MIPMAP_LINEAR = 9987

gL_LINEAR_MIPMAP_NEAREST :: Int
gL_LINEAR_MIPMAP_NEAREST = 9985

gL_LINES :: Int
gL_LINES = 1

gL_LUMINANCE :: Int
gL_LUMINANCE = 6409

gL_LUMINANCE_ALPHA :: Int
gL_LUMINANCE_ALPHA = 6410

gL_MAX_ELEMENTS_INDICES :: Int
gL_MAX_ELEMENTS_INDICES = 33001

gL_MAX_ELEMENTS_VERTICES :: Int
gL_MAX_ELEMENTS_VERTICES = 33000

gL_MAX_LIGHTS :: Int
gL_MAX_LIGHTS = 3377

gL_MAX_MODELVIEW_STACK_DEPTH :: Int
gL_MAX_MODELVIEW_STACK_DEPTH = 3382

gL_MAX_PROJECTION_STACK_DEPTH :: Int
gL_MAX_PROJECTION_STACK_DEPTH = 3384

gL_MAX_TEXTURE_SIZE :: Int
gL_MAX_TEXTURE_SIZE = 3379

gL_MAX_TEXTURE_STACK_DEPTH :: Int
gL_MAX_TEXTURE_STACK_DEPTH = 3385

gL_MAX_TEXTURE_UNITS :: Int
gL_MAX_TEXTURE_UNITS = 34018

gL_MAX_VIEWPORT_DIMS :: Int
gL_MAX_VIEWPORT_DIMS = 3386

gL_MODELVIEW :: Int
gL_MODELVIEW = 5888

gL_MODULATE :: Int
gL_MODULATE = 8448

gL_MULTISAMPLE :: Int
gL_MULTISAMPLE = 32925

gL_NAND :: Int
gL_NAND = 5390

gL_NEAREST :: Int
gL_NEAREST = 9728

gL_NEAREST_MIPMAP_LINEAR :: Int
gL_NEAREST_MIPMAP_LINEAR = 9986

gL_NEAREST_MIPMAP_NEAREST :: Int
gL_NEAREST_MIPMAP_NEAREST = 9984

gL_NEVER :: Int
gL_NEVER = 512

gL_NICEST :: Int
gL_NICEST = 4354

gL_NO_ERROR :: Int
gL_NO_ERROR = 0

gL_NOOP :: Int
gL_NOOP = 5381

gL_NOR :: Int
gL_NOR = 5384

gL_NORMAL_ARRAY :: Int
gL_NORMAL_ARRAY = 32885

gL_NORMALIZE :: Int
gL_NORMALIZE = 2977

gL_NOTEQUAL :: Int
gL_NOTEQUAL = 517

gL_NUM_COMPRESSED_TEXTURE_FORMATS :: Int
gL_NUM_COMPRESSED_TEXTURE_FORMATS = 34466

gL_ONE :: Int
gL_ONE = 1

gL_ONE_MINUS_DST_ALPHA :: Int
gL_ONE_MINUS_DST_ALPHA = 773

gL_ONE_MINUS_DST_COLOR :: Int
gL_ONE_MINUS_DST_COLOR = 775

gL_ONE_MINUS_SRC_ALPHA :: Int
gL_ONE_MINUS_SRC_ALPHA = 771

gL_ONE_MINUS_SRC_COLOR :: Int
gL_ONE_MINUS_SRC_COLOR = 769

gL_OR :: Int
gL_OR = 5383

gL_OR_INVERTED :: Int
gL_OR_INVERTED = 5389

gL_OR_REVERSE :: Int
gL_OR_REVERSE = 5387

gL_OUT_OF_MEMORY :: Int
gL_OUT_OF_MEMORY = 1285

gL_PACK_ALIGNMENT :: Int
gL_PACK_ALIGNMENT = 3333

gL_PALETTE4_R5_G6_B5_OES :: Int
gL_PALETTE4_R5_G6_B5_OES = 35730

gL_PALETTE4_RGB5_A1_OES :: Int
gL_PALETTE4_RGB5_A1_OES = 35732

gL_PALETTE4_RGB8_OES :: Int
gL_PALETTE4_RGB8_OES = 35728

gL_PALETTE4_RGBA4_OES :: Int
gL_PALETTE4_RGBA4_OES = 35731

gL_PALETTE4_RGBA8_OES :: Int
gL_PALETTE4_RGBA8_OES = 35729

gL_PALETTE8_R5_G6_B5_OES :: Int
gL_PALETTE8_R5_G6_B5_OES = 35735

gL_PALETTE8_RGB5_A1_OES :: Int
gL_PALETTE8_RGB5_A1_OES = 35737

gL_PALETTE8_RGB8_OES :: Int
gL_PALETTE8_RGB8_OES = 35733

gL_PALETTE8_RGBA4_OES :: Int
gL_PALETTE8_RGBA4_OES = 35736

gL_PALETTE8_RGBA8_OES :: Int
gL_PALETTE8_RGBA8_OES = 35734

gL_PERSPECTIVE_CORRECTION_HINT :: Int
gL_PERSPECTIVE_CORRECTION_HINT = 3152

gL_POINT_SMOOTH :: Int
gL_POINT_SMOOTH = 2832

gL_POINT_SMOOTH_HINT :: Int
gL_POINT_SMOOTH_HINT = 3153

gL_POINTS :: Int
gL_POINTS = 0

gL_POINT_FADE_THRESHOLD_SIZE :: Int
gL_POINT_FADE_THRESHOLD_SIZE = 33064

gL_POINT_SIZE :: Int
gL_POINT_SIZE = 2833

gL_POLYGON_OFFSET_FILL :: Int
gL_POLYGON_OFFSET_FILL = 32823

gL_POLYGON_SMOOTH_HINT :: Int
gL_POLYGON_SMOOTH_HINT = 3155

gL_POSITION :: Int
gL_POSITION = 4611

gL_PROJECTION :: Int
gL_PROJECTION = 5889

gL_QUADRATIC_ATTENUATION :: Int
gL_QUADRATIC_ATTENUATION = 4617

gL_RED_BITS :: Int
gL_RED_BITS = 3410

gL_RENDERER :: Int
gL_RENDERER = 7937

gL_REPEAT :: Int
gL_REPEAT = 10497

gL_REPLACE :: Int
gL_REPLACE = 7681

gL_RESCALE_NORMAL :: Int
gL_RESCALE_NORMAL = 32826

gL_RGB :: Int
gL_RGB = 6407

gL_RGBA :: Int
gL_RGBA = 6408

gL_SAMPLE_ALPHA_TO_COVERAGE :: Int
gL_SAMPLE_ALPHA_TO_COVERAGE = 32926

gL_SAMPLE_ALPHA_TO_ONE :: Int
gL_SAMPLE_ALPHA_TO_ONE = 32927

gL_SAMPLE_COVERAGE :: Int
gL_SAMPLE_COVERAGE = 32928

gL_SCISSOR_TEST :: Int
gL_SCISSOR_TEST = 3089

gL_SET :: Int
gL_SET = 5391

gL_SHININESS :: Int
gL_SHININESS = 5633

gL_SHORT :: Int
gL_SHORT = 5122

gL_SMOOTH :: Int
gL_SMOOTH = 7425

gL_SMOOTH_LINE_WIDTH_RANGE :: Int
gL_SMOOTH_LINE_WIDTH_RANGE = 2850

gL_SMOOTH_POINT_SIZE_RANGE :: Int
gL_SMOOTH_POINT_SIZE_RANGE = 2834

gL_SPECULAR :: Int
gL_SPECULAR = 4610

gL_SPOT_CUTOFF :: Int
gL_SPOT_CUTOFF = 4614

gL_SPOT_DIRECTION :: Int
gL_SPOT_DIRECTION = 4612

gL_SPOT_EXPONENT :: Int
gL_SPOT_EXPONENT = 4613

gL_SRC_ALPHA :: Int
gL_SRC_ALPHA = 770

gL_SRC_ALPHA_SATURATE :: Int
gL_SRC_ALPHA_SATURATE = 776

gL_SRC_COLOR :: Int
gL_SRC_COLOR = 768

gL_STACK_OVERFLOW :: Int
gL_STACK_OVERFLOW = 1283

gL_STACK_UNDERFLOW :: Int
gL_STACK_UNDERFLOW = 1284

gL_STENCIL_BITS :: Int
gL_STENCIL_BITS = 3415

gL_STENCIL_BUFFER_BIT :: Int
gL_STENCIL_BUFFER_BIT = 1024

gL_STENCIL_TEST :: Int
gL_STENCIL_TEST = 2960

gL_SUBPIXEL_BITS :: Int
gL_SUBPIXEL_BITS = 3408

gL_TEXTURE :: Int
gL_TEXTURE = 5890

gL_TEXTURE_2D :: Int
gL_TEXTURE_2D = 3553

gL_TEXTURE_COORD_ARRAY :: Int
gL_TEXTURE_COORD_ARRAY = 32888

gL_TEXTURE_ENV :: Int
gL_TEXTURE_ENV = 8960

gL_TEXTURE_ENV_COLOR :: Int
gL_TEXTURE_ENV_COLOR = 8705

gL_TEXTURE_ENV_MODE :: Int
gL_TEXTURE_ENV_MODE = 8704

gL_TEXTURE_MAG_FILTER :: Int
gL_TEXTURE_MAG_FILTER = 10240

gL_TEXTURE_MIN_FILTER :: Int
gL_TEXTURE_MIN_FILTER = 10241

gL_TEXTURE_WRAP_S :: Int
gL_TEXTURE_WRAP_S = 10242

gL_TEXTURE_WRAP_T :: Int
gL_TEXTURE_WRAP_T = 10243

gL_TEXTURE0 :: Int
gL_TEXTURE0 = 33984

gL_TEXTURE1 :: Int
gL_TEXTURE1 = 33985

gL_TEXTURE2 :: Int
gL_TEXTURE2 = 33986

gL_TEXTURE3 :: Int
gL_TEXTURE3 = 33987

gL_TEXTURE4 :: Int
gL_TEXTURE4 = 33988

gL_TEXTURE5 :: Int
gL_TEXTURE5 = 33989

gL_TEXTURE6 :: Int
gL_TEXTURE6 = 33990

gL_TEXTURE7 :: Int
gL_TEXTURE7 = 33991

gL_TEXTURE8 :: Int
gL_TEXTURE8 = 33992

gL_TEXTURE9 :: Int
gL_TEXTURE9 = 33993

gL_TEXTURE10 :: Int
gL_TEXTURE10 = 33994

gL_TEXTURE11 :: Int
gL_TEXTURE11 = 33995

gL_TEXTURE12 :: Int
gL_TEXTURE12 = 33996

gL_TEXTURE13 :: Int
gL_TEXTURE13 = 33997

gL_TEXTURE14 :: Int
gL_TEXTURE14 = 33998

gL_TEXTURE15 :: Int
gL_TEXTURE15 = 33999

gL_TEXTURE16 :: Int
gL_TEXTURE16 = 34000

gL_TEXTURE17 :: Int
gL_TEXTURE17 = 34001

gL_TEXTURE18 :: Int
gL_TEXTURE18 = 34002

gL_TEXTURE19 :: Int
gL_TEXTURE19 = 34003

gL_TEXTURE20 :: Int
gL_TEXTURE20 = 34004

gL_TEXTURE21 :: Int
gL_TEXTURE21 = 34005

gL_TEXTURE22 :: Int
gL_TEXTURE22 = 34006

gL_TEXTURE23 :: Int
gL_TEXTURE23 = 34007

gL_TEXTURE24 :: Int
gL_TEXTURE24 = 34008

gL_TEXTURE25 :: Int
gL_TEXTURE25 = 34009

gL_TEXTURE26 :: Int
gL_TEXTURE26 = 34010

gL_TEXTURE27 :: Int
gL_TEXTURE27 = 34011

gL_TEXTURE28 :: Int
gL_TEXTURE28 = 34012

gL_TEXTURE29 :: Int
gL_TEXTURE29 = 34013

gL_TEXTURE30 :: Int
gL_TEXTURE30 = 34014

gL_TEXTURE31 :: Int
gL_TEXTURE31 = 34015

gL_TRIANGLE_FAN :: Int
gL_TRIANGLE_FAN = 6

gL_TRIANGLE_STRIP :: Int
gL_TRIANGLE_STRIP = 5

gL_TRIANGLES :: Int
gL_TRIANGLES = 4

gL_TRUE :: Int
gL_TRUE = 1

gL_UNPACK_ALIGNMENT :: Int
gL_UNPACK_ALIGNMENT = 3317

gL_UNSIGNED_BYTE :: Int
gL_UNSIGNED_BYTE = 5121

gL_UNSIGNED_SHORT :: Int
gL_UNSIGNED_SHORT = 5123

gL_UNSIGNED_SHORT_4_4_4_4 :: Int
gL_UNSIGNED_SHORT_4_4_4_4 = 32819

gL_UNSIGNED_SHORT_5_5_5_1 :: Int
gL_UNSIGNED_SHORT_5_5_5_1 = 32820

gL_UNSIGNED_SHORT_5_6_5 :: Int
gL_UNSIGNED_SHORT_5_6_5 = 33635

gL_VENDOR :: Int
gL_VENDOR = 7936

gL_VERSION :: Int
gL_VERSION = 7938

gL_VERTEX_ARRAY :: Int
gL_VERTEX_ARRAY = 32884

gL_XOR :: Int
gL_XOR = 5382

gL_ZERO :: Int
gL_ZERO = 0

fromHeader_ :: JavaHeader -> GL10
fromHeader_ header = GL10 header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (GL10 header)
    GL.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


glActiveTexture :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glActiveTexture object_ a1 = jmethod object_ "glActiveTexture" (\() -> (glActiveTexture_impl (javaCast object_ :: GL10))) () a1

glActiveTexture_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glActiveTexture_super object_ a1 = (glActiveTexture_impl (javaCast object_ :: GL10)) a1

glActiveTexture_impl :: GL10 -> Int -> IO (())
glActiveTexture_impl this texture = javaAbstractMethod "glActiveTexture"


glAlphaFunc :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glAlphaFunc object_ a1 a2 = jmethod object_ "glAlphaFunc" (\() -> (glAlphaFunc_impl (javaCast object_ :: GL10))) () a1 a2

glAlphaFunc_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glAlphaFunc_super object_ a1 a2 = (glAlphaFunc_impl (javaCast object_ :: GL10)) a1 a2

glAlphaFunc_impl :: GL10 -> Int -> Float -> IO (())
glAlphaFunc_impl this func ref = javaAbstractMethod "glAlphaFunc"


glBindTexture :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindTexture object_ a1 a2 = jmethod object_ "glBindTexture" (\() -> (glBindTexture_impl (javaCast object_ :: GL10))) () a1 a2

glBindTexture_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBindTexture_super object_ a1 a2 = (glBindTexture_impl (javaCast object_ :: GL10)) a1 a2

glBindTexture_impl :: GL10 -> Int -> Int -> IO (())
glBindTexture_impl this target texture = javaAbstractMethod "glBindTexture"


glBlendFunc :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBlendFunc object_ a1 a2 = jmethod object_ "glBlendFunc" (\() -> (glBlendFunc_impl (javaCast object_ :: GL10))) () a1 a2

glBlendFunc_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glBlendFunc_super object_ a1 a2 = (glBlendFunc_impl (javaCast object_ :: GL10)) a1 a2

glBlendFunc_impl :: GL10 -> Int -> Int -> IO (())
glBlendFunc_impl this sfactor dfactor = javaAbstractMethod "glBlendFunc"


glClear :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClear object_ a1 = jmethod object_ "glClear" (\() -> (glClear_impl (javaCast object_ :: GL10))) () a1

glClear_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClear_super object_ a1 = (glClear_impl (javaCast object_ :: GL10)) a1

glClear_impl :: GL10 -> Int -> IO (())
glClear_impl this mask = javaAbstractMethod "glClear"


glClearColor :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glClearColor object_ a1 a2 a3 a4 = jmethod object_ "glClearColor" (\() -> (glClearColor_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glClearColor_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glClearColor_super object_ a1 a2 a3 a4 = (glClearColor_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glClearColor_impl :: GL10 -> Float -> Float -> Float -> Float -> IO (())
glClearColor_impl this red green blue alpha = javaAbstractMethod "glClearColor"


glClearDepthf :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glClearDepthf object_ a1 = jmethod object_ "glClearDepthf" (\() -> (glClearDepthf_impl (javaCast object_ :: GL10))) () a1

glClearDepthf_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glClearDepthf_super object_ a1 = (glClearDepthf_impl (javaCast object_ :: GL10)) a1

glClearDepthf_impl :: GL10 -> Float -> IO (())
glClearDepthf_impl this depth = javaAbstractMethod "glClearDepthf"


glClearStencil :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClearStencil object_ a1 = jmethod object_ "glClearStencil" (\() -> (glClearStencil_impl (javaCast object_ :: GL10))) () a1

glClearStencil_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClearStencil_super object_ a1 = (glClearStencil_impl (javaCast object_ :: GL10)) a1

glClearStencil_impl :: GL10 -> Int -> IO (())
glClearStencil_impl this s = javaAbstractMethod "glClearStencil"


glClientActiveTexture :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClientActiveTexture object_ a1 = jmethod object_ "glClientActiveTexture" (\() -> (glClientActiveTexture_impl (javaCast object_ :: GL10))) () a1

glClientActiveTexture_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glClientActiveTexture_super object_ a1 = (glClientActiveTexture_impl (javaCast object_ :: GL10)) a1

glClientActiveTexture_impl :: GL10 -> Int -> IO (())
glClientActiveTexture_impl this texture = javaAbstractMethod "glClientActiveTexture"


glColor4f :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glColor4f object_ a1 a2 a3 a4 = jmethod object_ "glColor4f" (\() -> (glColor4f_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glColor4f_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glColor4f_super object_ a1 a2 a3 a4 = (glColor4f_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glColor4f_impl :: GL10 -> Float -> Float -> Float -> Float -> IO (())
glColor4f_impl this red green blue alpha = javaAbstractMethod "glColor4f"


glColorMask :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Bool -> Bool -> IO (())
glColorMask object_ a1 a2 a3 a4 = jmethod object_ "glColorMask" (\() -> (glColorMask_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glColorMask_super :: (JavaObjectClass this_) => this_ -> Bool -> Bool -> Bool -> Bool -> IO (())
glColorMask_super object_ a1 a2 a3 a4 = (glColorMask_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glColorMask_impl :: GL10 -> Bool -> Bool -> Bool -> Bool -> IO (())
glColorMask_impl this red green blue alpha = javaAbstractMethod "glColorMask"


glColorPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glColorPointer object_ a1 a2 a3 a4 = jmethod object_ "glColorPointer" (\() -> (glColorPointer_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glColorPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glColorPointer_super object_ a1 a2 a3 a4 = (glColorPointer_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glColorPointer_impl :: GL10 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glColorPointer_impl this size type_ stride pointer = javaAbstractMethod "glColorPointer"


glCompressedTexImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "glCompressedTexImage2D" (\() -> (glCompressedTexImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8

glCompressedTexImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (glCompressedTexImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8

glCompressedTexImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexImage2D_impl this target level internalformat width height border imageSize data_ = javaAbstractMethod "glCompressedTexImage2D"


glCompressedTexSubImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexSubImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "glCompressedTexSubImage2D" (\() -> (glCompressedTexSubImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

glCompressedTexSubImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexSubImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (glCompressedTexSubImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8 a9

glCompressedTexSubImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glCompressedTexSubImage2D_impl this target level xoffset yoffset width height format imageSize data_ = javaAbstractMethod "glCompressedTexSubImage2D"


glCopyTexImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "glCopyTexImage2D" (\() -> (glCopyTexImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8

glCopyTexImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (glCopyTexImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8

glCopyTexImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexImage2D_impl this target level internalformat x y width height border = javaAbstractMethod "glCopyTexImage2D"


glCopyTexSubImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexSubImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 = jmethod object_ "glCopyTexSubImage2D" (\() -> (glCopyTexSubImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8

glCopyTexSubImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexSubImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 = (glCopyTexSubImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8

glCopyTexSubImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> IO (())
glCopyTexSubImage2D_impl this target level xoffset yoffset x y width height = javaAbstractMethod "glCopyTexSubImage2D"


glCullFace :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glCullFace object_ a1 = jmethod object_ "glCullFace" (\() -> (glCullFace_impl (javaCast object_ :: GL10))) () a1

glCullFace_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glCullFace_super object_ a1 = (glCullFace_impl (javaCast object_ :: GL10)) a1

glCullFace_impl :: GL10 -> Int -> IO (())
glCullFace_impl this mode = javaAbstractMethod "glCullFace"


glDeleteTextures_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteTextures_j3 object_ a1 a2 a3 = jmethod object_ "glDeleteTextures" (\() -> (glDeleteTextures_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glDeleteTextures_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteTextures_j3_super object_ a1 a2 a3 = (glDeleteTextures_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glDeleteTextures_j3_impl :: GL10 -> Int -> JavaArray (Int) -> Int -> IO (())
glDeleteTextures_j3_impl this n textures offset = javaAbstractMethod "glDeleteTextures"


glDeleteTextures_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteTextures_j2 object_ a1 a2 = jmethod object_ "glDeleteTextures_2" (\() -> (glDeleteTextures_j2_impl (javaCast object_ :: GL10))) () a1 a2

glDeleteTextures_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteTextures_j2_super object_ a1 a2 = (glDeleteTextures_j2_impl (javaCast object_ :: GL10)) a1 a2

glDeleteTextures_j2_impl :: GL10 -> Int -> IntBuffer.IntBuffer -> IO (())
glDeleteTextures_j2_impl this n textures = javaAbstractMethod "glDeleteTextures"

-- The Java overloads of glDeleteTextures by their parameter count
class JArity_GL10_glDeleteTextures f_ where
    glDeleteTextures :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_GL10_glDeleteTextures (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glDeleteTextures = glDeleteTextures_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL10_glDeleteTextures (this_ -> a1 -> a2 -> IO r_) where
    glDeleteTextures = glDeleteTextures_j2


glDepthFunc :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDepthFunc object_ a1 = jmethod object_ "glDepthFunc" (\() -> (glDepthFunc_impl (javaCast object_ :: GL10))) () a1

glDepthFunc_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDepthFunc_super object_ a1 = (glDepthFunc_impl (javaCast object_ :: GL10)) a1

glDepthFunc_impl :: GL10 -> Int -> IO (())
glDepthFunc_impl this func = javaAbstractMethod "glDepthFunc"


glDepthMask :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
glDepthMask object_ a1 = jmethod object_ "glDepthMask" (\() -> (glDepthMask_impl (javaCast object_ :: GL10))) () a1

glDepthMask_super :: (JavaObjectClass this_) => this_ -> Bool -> IO (())
glDepthMask_super object_ a1 = (glDepthMask_impl (javaCast object_ :: GL10)) a1

glDepthMask_impl :: GL10 -> Bool -> IO (())
glDepthMask_impl this flag = javaAbstractMethod "glDepthMask"


glDepthRangef :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
glDepthRangef object_ a1 a2 = jmethod object_ "glDepthRangef" (\() -> (glDepthRangef_impl (javaCast object_ :: GL10))) () a1 a2

glDepthRangef_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
glDepthRangef_super object_ a1 a2 = (glDepthRangef_impl (javaCast object_ :: GL10)) a1 a2

glDepthRangef_impl :: GL10 -> Float -> Float -> IO (())
glDepthRangef_impl this zNear zFar = javaAbstractMethod "glDepthRangef"


glDisable :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDisable object_ a1 = jmethod object_ "glDisable" (\() -> (glDisable_impl (javaCast object_ :: GL10))) () a1

glDisable_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDisable_super object_ a1 = (glDisable_impl (javaCast object_ :: GL10)) a1

glDisable_impl :: GL10 -> Int -> IO (())
glDisable_impl this cap = javaAbstractMethod "glDisable"


glDisableClientState :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDisableClientState object_ a1 = jmethod object_ "glDisableClientState" (\() -> (glDisableClientState_impl (javaCast object_ :: GL10))) () a1

glDisableClientState_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glDisableClientState_super object_ a1 = (glDisableClientState_impl (javaCast object_ :: GL10)) a1

glDisableClientState_impl :: GL10 -> Int -> IO (())
glDisableClientState_impl this array = javaAbstractMethod "glDisableClientState"


glDrawArrays :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glDrawArrays object_ a1 a2 a3 = jmethod object_ "glDrawArrays" (\() -> (glDrawArrays_impl (javaCast object_ :: GL10))) () a1 a2 a3

glDrawArrays_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glDrawArrays_super object_ a1 a2 a3 = (glDrawArrays_impl (javaCast object_ :: GL10)) a1 a2 a3

glDrawArrays_impl :: GL10 -> Int -> Int -> Int -> IO (())
glDrawArrays_impl this mode first count = javaAbstractMethod "glDrawArrays"


glDrawElements :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glDrawElements object_ a1 a2 a3 a4 = jmethod object_ "glDrawElements" (\() -> (glDrawElements_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glDrawElements_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glDrawElements_super object_ a1 a2 a3 a4 = (glDrawElements_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glDrawElements_impl :: GL10 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glDrawElements_impl this mode count type_ indices = javaAbstractMethod "glDrawElements"


glEnable :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glEnable object_ a1 = jmethod object_ "glEnable" (\() -> (glEnable_impl (javaCast object_ :: GL10))) () a1

glEnable_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glEnable_super object_ a1 = (glEnable_impl (javaCast object_ :: GL10)) a1

glEnable_impl :: GL10 -> Int -> IO (())
glEnable_impl this cap = javaAbstractMethod "glEnable"


glEnableClientState :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glEnableClientState object_ a1 = jmethod object_ "glEnableClientState" (\() -> (glEnableClientState_impl (javaCast object_ :: GL10))) () a1

glEnableClientState_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glEnableClientState_super object_ a1 = (glEnableClientState_impl (javaCast object_ :: GL10)) a1

glEnableClientState_impl :: GL10 -> Int -> IO (())
glEnableClientState_impl this array = javaAbstractMethod "glEnableClientState"


glFinish :: (JavaObjectClass this_) => this_ -> IO (())
glFinish object_ = jmethod object_ "glFinish" (\() -> (glFinish_impl (javaCast object_ :: GL10))) ()

glFinish_super :: (JavaObjectClass this_) => this_ -> IO (())
glFinish_super object_ = (glFinish_impl (javaCast object_ :: GL10))

glFinish_impl :: GL10 -> IO (())
glFinish_impl this = javaAbstractMethod "glFinish"


glFlush :: (JavaObjectClass this_) => this_ -> IO (())
glFlush object_ = jmethod object_ "glFlush" (\() -> (glFlush_impl (javaCast object_ :: GL10))) ()

glFlush_super :: (JavaObjectClass this_) => this_ -> IO (())
glFlush_super object_ = (glFlush_impl (javaCast object_ :: GL10))

glFlush_impl :: GL10 -> IO (())
glFlush_impl this = javaAbstractMethod "glFlush"


glFogf :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glFogf object_ a1 a2 = jmethod object_ "glFogf" (\() -> (glFogf_impl (javaCast object_ :: GL10))) () a1 a2

glFogf_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glFogf_super object_ a1 a2 = (glFogf_impl (javaCast object_ :: GL10)) a1 a2

glFogf_impl :: GL10 -> Int -> Float -> IO (())
glFogf_impl this pname param = javaAbstractMethod "glFogf"


glFogfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glFogfv_j3 object_ a1 a2 a3 = jmethod object_ "glFogfv" (\() -> (glFogfv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glFogfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glFogfv_j3_super object_ a1 a2 a3 = (glFogfv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glFogfv_j3_impl :: GL10 -> Int -> JavaArray (Float) -> Int -> IO (())
glFogfv_j3_impl this pname params offset = javaAbstractMethod "glFogfv"


glFogfv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glFogfv_j2 object_ a1 a2 = jmethod object_ "glFogfv_2" (\() -> (glFogfv_j2_impl (javaCast object_ :: GL10))) () a1 a2

glFogfv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glFogfv_j2_super object_ a1 a2 = (glFogfv_j2_impl (javaCast object_ :: GL10)) a1 a2

glFogfv_j2_impl :: GL10 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glFogfv_j2_impl this pname params = javaAbstractMethod "glFogfv"

-- The Java overloads of glFogfv by their parameter count
class JArity_GL10_glFogfv f_ where
    glFogfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL10_glFogfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glFogfv = glFogfv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glFogfv (this_ -> a1 -> a2 -> IO r_) where
    glFogfv = glFogfv_j2


glFrontFace :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glFrontFace object_ a1 = jmethod object_ "glFrontFace" (\() -> (glFrontFace_impl (javaCast object_ :: GL10))) () a1

glFrontFace_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glFrontFace_super object_ a1 = (glFrontFace_impl (javaCast object_ :: GL10)) a1

glFrontFace_impl :: GL10 -> Int -> IO (())
glFrontFace_impl this mode = javaAbstractMethod "glFrontFace"


glFrustumf :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glFrustumf object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "glFrustumf" (\() -> (glFrustumf_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6

glFrustumf_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glFrustumf_super object_ a1 a2 a3 a4 a5 a6 = (glFrustumf_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6

glFrustumf_impl :: GL10 -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glFrustumf_impl this left right bottom top zNear zFar = javaAbstractMethod "glFrustumf"


glGenTextures_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenTextures_j3 object_ a1 a2 a3 = jmethod object_ "glGenTextures" (\() -> (glGenTextures_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glGenTextures_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGenTextures_j3_super object_ a1 a2 a3 = (glGenTextures_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glGenTextures_j3_impl :: GL10 -> Int -> JavaArray (Int) -> Int -> IO (())
glGenTextures_j3_impl this n textures offset = javaAbstractMethod "glGenTextures"


glGenTextures_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenTextures_j2 object_ a1 a2 = jmethod object_ "glGenTextures_2" (\() -> (glGenTextures_j2_impl (javaCast object_ :: GL10))) () a1 a2

glGenTextures_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGenTextures_j2_super object_ a1 a2 = (glGenTextures_j2_impl (javaCast object_ :: GL10)) a1 a2

glGenTextures_j2_impl :: GL10 -> Int -> IntBuffer.IntBuffer -> IO (())
glGenTextures_j2_impl this n textures = javaAbstractMethod "glGenTextures"

-- The Java overloads of glGenTextures by their parameter count
class JArity_GL10_glGenTextures f_ where
    glGenTextures :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_GL10_glGenTextures (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGenTextures = glGenTextures_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL10_glGenTextures (this_ -> a1 -> a2 -> IO r_) where
    glGenTextures = glGenTextures_j2


glGetError :: (JavaObjectClass this_) => this_ -> IO (Int)
glGetError object_ = jmethod object_ "glGetError" (\() -> (glGetError_impl (javaCast object_ :: GL10))) ()

glGetError_super :: (JavaObjectClass this_) => this_ -> IO (Int)
glGetError_super object_ = (glGetError_impl (javaCast object_ :: GL10))

glGetError_impl :: GL10 -> IO (Int)
glGetError_impl this = javaAbstractMethod "glGetError"


glGetIntegerv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGetIntegerv_j3 object_ a1 a2 a3 = jmethod object_ "glGetIntegerv" (\() -> (glGetIntegerv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glGetIntegerv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Int) -> Int -> IO (())
glGetIntegerv_j3_super object_ a1 a2 a3 = (glGetIntegerv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glGetIntegerv_j3_impl :: GL10 -> Int -> JavaArray (Int) -> Int -> IO (())
glGetIntegerv_j3_impl this pname params offset = javaAbstractMethod "glGetIntegerv"


glGetIntegerv_j2 :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGetIntegerv_j2 object_ a1 a2 = jmethod object_ "glGetIntegerv_2" (\() -> (glGetIntegerv_j2_impl (javaCast object_ :: GL10))) () a1 a2

glGetIntegerv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> IntBuffer.IntBuffer -> IO (())
glGetIntegerv_j2_super object_ a1 a2 = (glGetIntegerv_j2_impl (javaCast object_ :: GL10)) a1 a2

glGetIntegerv_j2_impl :: GL10 -> Int -> IntBuffer.IntBuffer -> IO (())
glGetIntegerv_j2_impl this pname params = javaAbstractMethod "glGetIntegerv"

-- The Java overloads of glGetIntegerv by their parameter count
class JArity_GL10_glGetIntegerv f_ where
    glGetIntegerv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Int)), a3 ~ (Int), r_ ~ (())) => JArity_GL10_glGetIntegerv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glGetIntegerv = glGetIntegerv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (IntBuffer.IntBuffer), r_ ~ (())) => JArity_GL10_glGetIntegerv (this_ -> a1 -> a2 -> IO r_) where
    glGetIntegerv = glGetIntegerv_j2


glGetString :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
glGetString object_ a1 = jmethod object_ "glGetString" (\() -> (glGetString_impl (javaCast object_ :: GL10))) () a1

glGetString_super :: (JavaObjectClass this_) => this_ -> Int -> IO (String)
glGetString_super object_ a1 = (glGetString_impl (javaCast object_ :: GL10)) a1

glGetString_impl :: GL10 -> Int -> IO (String)
glGetString_impl this name = javaAbstractMethod "glGetString"


glHint :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glHint object_ a1 a2 = jmethod object_ "glHint" (\() -> (glHint_impl (javaCast object_ :: GL10))) () a1 a2

glHint_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glHint_super object_ a1 a2 = (glHint_impl (javaCast object_ :: GL10)) a1 a2

glHint_impl :: GL10 -> Int -> Int -> IO (())
glHint_impl this target mode = javaAbstractMethod "glHint"


glLightModelf :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glLightModelf object_ a1 a2 = jmethod object_ "glLightModelf" (\() -> (glLightModelf_impl (javaCast object_ :: GL10))) () a1 a2

glLightModelf_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> IO (())
glLightModelf_super object_ a1 a2 = (glLightModelf_impl (javaCast object_ :: GL10)) a1 a2

glLightModelf_impl :: GL10 -> Int -> Float -> IO (())
glLightModelf_impl this pname param = javaAbstractMethod "glLightModelf"


glLightModelfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glLightModelfv_j3 object_ a1 a2 a3 = jmethod object_ "glLightModelfv" (\() -> (glLightModelfv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glLightModelfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> JavaArray (Float) -> Int -> IO (())
glLightModelfv_j3_super object_ a1 a2 a3 = (glLightModelfv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glLightModelfv_j3_impl :: GL10 -> Int -> JavaArray (Float) -> Int -> IO (())
glLightModelfv_j3_impl this pname params offset = javaAbstractMethod "glLightModelfv"


glLightModelfv_j2 :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightModelfv_j2 object_ a1 a2 = jmethod object_ "glLightModelfv_2" (\() -> (glLightModelfv_j2_impl (javaCast object_ :: GL10))) () a1 a2

glLightModelfv_j2_super :: (JavaObjectClass this_) => this_ -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightModelfv_j2_super object_ a1 a2 = (glLightModelfv_j2_impl (javaCast object_ :: GL10)) a1 a2

glLightModelfv_j2_impl :: GL10 -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightModelfv_j2_impl this pname params = javaAbstractMethod "glLightModelfv"

-- The Java overloads of glLightModelfv by their parameter count
class JArity_GL10_glLightModelfv f_ where
    glLightModelfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (JavaArray (Float)), a3 ~ (Int), r_ ~ (())) => JArity_GL10_glLightModelfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glLightModelfv = glLightModelfv_j3
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glLightModelfv (this_ -> a1 -> a2 -> IO r_) where
    glLightModelfv = glLightModelfv_j2


glLightf :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glLightf object_ a1 a2 a3 = jmethod object_ "glLightf" (\() -> (glLightf_impl (javaCast object_ :: GL10))) () a1 a2 a3

glLightf_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glLightf_super object_ a1 a2 a3 = (glLightf_impl (javaCast object_ :: GL10)) a1 a2 a3

glLightf_impl :: GL10 -> Int -> Int -> Float -> IO (())
glLightf_impl this light pname param = javaAbstractMethod "glLightf"


glLightfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glLightfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glLightfv" (\() -> (glLightfv_j4_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glLightfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glLightfv_j4_super object_ a1 a2 a3 a4 = (glLightfv_j4_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glLightfv_j4_impl :: GL10 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glLightfv_j4_impl this light pname params offset = javaAbstractMethod "glLightfv"


glLightfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightfv_j3 object_ a1 a2 a3 = jmethod object_ "glLightfv_3" (\() -> (glLightfv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glLightfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightfv_j3_super object_ a1 a2 a3 = (glLightfv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glLightfv_j3_impl :: GL10 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glLightfv_j3_impl this light pname params = javaAbstractMethod "glLightfv"

-- The Java overloads of glLightfv by their parameter count
class JArity_GL10_glLightfv f_ where
    glLightfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL10_glLightfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glLightfv = glLightfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glLightfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glLightfv = glLightfv_j3


glLineWidth :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glLineWidth object_ a1 = jmethod object_ "glLineWidth" (\() -> (glLineWidth_impl (javaCast object_ :: GL10))) () a1

glLineWidth_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glLineWidth_super object_ a1 = (glLineWidth_impl (javaCast object_ :: GL10)) a1

glLineWidth_impl :: GL10 -> Float -> IO (())
glLineWidth_impl this width = javaAbstractMethod "glLineWidth"


glLoadIdentity :: (JavaObjectClass this_) => this_ -> IO (())
glLoadIdentity object_ = jmethod object_ "glLoadIdentity" (\() -> (glLoadIdentity_impl (javaCast object_ :: GL10))) ()

glLoadIdentity_super :: (JavaObjectClass this_) => this_ -> IO (())
glLoadIdentity_super object_ = (glLoadIdentity_impl (javaCast object_ :: GL10))

glLoadIdentity_impl :: GL10 -> IO (())
glLoadIdentity_impl this = javaAbstractMethod "glLoadIdentity"


glLoadMatrixf_j2 :: (JavaObjectClass this_) => this_ -> JavaArray (Float) -> Int -> IO (())
glLoadMatrixf_j2 object_ a1 a2 = jmethod object_ "glLoadMatrixf" (\() -> (glLoadMatrixf_j2_impl (javaCast object_ :: GL10))) () a1 a2

glLoadMatrixf_j2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Float) -> Int -> IO (())
glLoadMatrixf_j2_super object_ a1 a2 = (glLoadMatrixf_j2_impl (javaCast object_ :: GL10)) a1 a2

glLoadMatrixf_j2_impl :: GL10 -> JavaArray (Float) -> Int -> IO (())
glLoadMatrixf_j2_impl this m offset = javaAbstractMethod "glLoadMatrixf"


glLoadMatrixf_j1 :: (JavaObjectClass this_) => this_ -> FloatBuffer.FloatBuffer -> IO (())
glLoadMatrixf_j1 object_ a1 = jmethod object_ "glLoadMatrixf_1" (\() -> (glLoadMatrixf_j1_impl (javaCast object_ :: GL10))) () a1

glLoadMatrixf_j1_super :: (JavaObjectClass this_) => this_ -> FloatBuffer.FloatBuffer -> IO (())
glLoadMatrixf_j1_super object_ a1 = (glLoadMatrixf_j1_impl (javaCast object_ :: GL10)) a1

glLoadMatrixf_j1_impl :: GL10 -> FloatBuffer.FloatBuffer -> IO (())
glLoadMatrixf_j1_impl this m = javaAbstractMethod "glLoadMatrixf"

-- The Java overloads of glLoadMatrixf by their parameter count
class JArity_GL10_glLoadMatrixf f_ where
    glLoadMatrixf :: f_
instance (JavaObjectClass this_, a1 ~ (JavaArray (Float)), a2 ~ (Int), r_ ~ (())) => JArity_GL10_glLoadMatrixf (this_ -> a1 -> a2 -> IO r_) where
    glLoadMatrixf = glLoadMatrixf_j2
instance (JavaObjectClass this_, a1 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glLoadMatrixf (this_ -> a1 -> IO r_) where
    glLoadMatrixf = glLoadMatrixf_j1


glLogicOp :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glLogicOp object_ a1 = jmethod object_ "glLogicOp" (\() -> (glLogicOp_impl (javaCast object_ :: GL10))) () a1

glLogicOp_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glLogicOp_super object_ a1 = (glLogicOp_impl (javaCast object_ :: GL10)) a1

glLogicOp_impl :: GL10 -> Int -> IO (())
glLogicOp_impl this opcode = javaAbstractMethod "glLogicOp"


glMaterialf :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glMaterialf object_ a1 a2 a3 = jmethod object_ "glMaterialf" (\() -> (glMaterialf_impl (javaCast object_ :: GL10))) () a1 a2 a3

glMaterialf_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glMaterialf_super object_ a1 a2 a3 = (glMaterialf_impl (javaCast object_ :: GL10)) a1 a2 a3

glMaterialf_impl :: GL10 -> Int -> Int -> Float -> IO (())
glMaterialf_impl this face pname param = javaAbstractMethod "glMaterialf"


glMaterialfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glMaterialfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glMaterialfv" (\() -> (glMaterialfv_j4_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glMaterialfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glMaterialfv_j4_super object_ a1 a2 a3 a4 = (glMaterialfv_j4_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glMaterialfv_j4_impl :: GL10 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glMaterialfv_j4_impl this face pname params offset = javaAbstractMethod "glMaterialfv"


glMaterialfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glMaterialfv_j3 object_ a1 a2 a3 = jmethod object_ "glMaterialfv_3" (\() -> (glMaterialfv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glMaterialfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glMaterialfv_j3_super object_ a1 a2 a3 = (glMaterialfv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glMaterialfv_j3_impl :: GL10 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glMaterialfv_j3_impl this face pname params = javaAbstractMethod "glMaterialfv"

-- The Java overloads of glMaterialfv by their parameter count
class JArity_GL10_glMaterialfv f_ where
    glMaterialfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL10_glMaterialfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glMaterialfv = glMaterialfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glMaterialfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glMaterialfv = glMaterialfv_j3


glMatrixMode :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glMatrixMode object_ a1 = jmethod object_ "glMatrixMode" (\() -> (glMatrixMode_impl (javaCast object_ :: GL10))) () a1

glMatrixMode_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glMatrixMode_super object_ a1 = (glMatrixMode_impl (javaCast object_ :: GL10)) a1

glMatrixMode_impl :: GL10 -> Int -> IO (())
glMatrixMode_impl this mode = javaAbstractMethod "glMatrixMode"


glMultMatrixf_j2 :: (JavaObjectClass this_) => this_ -> JavaArray (Float) -> Int -> IO (())
glMultMatrixf_j2 object_ a1 a2 = jmethod object_ "glMultMatrixf" (\() -> (glMultMatrixf_j2_impl (javaCast object_ :: GL10))) () a1 a2

glMultMatrixf_j2_super :: (JavaObjectClass this_) => this_ -> JavaArray (Float) -> Int -> IO (())
glMultMatrixf_j2_super object_ a1 a2 = (glMultMatrixf_j2_impl (javaCast object_ :: GL10)) a1 a2

glMultMatrixf_j2_impl :: GL10 -> JavaArray (Float) -> Int -> IO (())
glMultMatrixf_j2_impl this m offset = javaAbstractMethod "glMultMatrixf"


glMultMatrixf_j1 :: (JavaObjectClass this_) => this_ -> FloatBuffer.FloatBuffer -> IO (())
glMultMatrixf_j1 object_ a1 = jmethod object_ "glMultMatrixf_1" (\() -> (glMultMatrixf_j1_impl (javaCast object_ :: GL10))) () a1

glMultMatrixf_j1_super :: (JavaObjectClass this_) => this_ -> FloatBuffer.FloatBuffer -> IO (())
glMultMatrixf_j1_super object_ a1 = (glMultMatrixf_j1_impl (javaCast object_ :: GL10)) a1

glMultMatrixf_j1_impl :: GL10 -> FloatBuffer.FloatBuffer -> IO (())
glMultMatrixf_j1_impl this m = javaAbstractMethod "glMultMatrixf"

-- The Java overloads of glMultMatrixf by their parameter count
class JArity_GL10_glMultMatrixf f_ where
    glMultMatrixf :: f_
instance (JavaObjectClass this_, a1 ~ (JavaArray (Float)), a2 ~ (Int), r_ ~ (())) => JArity_GL10_glMultMatrixf (this_ -> a1 -> a2 -> IO r_) where
    glMultMatrixf = glMultMatrixf_j2
instance (JavaObjectClass this_, a1 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glMultMatrixf (this_ -> a1 -> IO r_) where
    glMultMatrixf = glMultMatrixf_j1


glMultiTexCoord4f :: (JavaObjectClass this_) => this_ -> Int -> Float -> Float -> Float -> Float -> IO (())
glMultiTexCoord4f object_ a1 a2 a3 a4 a5 = jmethod object_ "glMultiTexCoord4f" (\() -> (glMultiTexCoord4f_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5

glMultiTexCoord4f_super :: (JavaObjectClass this_) => this_ -> Int -> Float -> Float -> Float -> Float -> IO (())
glMultiTexCoord4f_super object_ a1 a2 a3 a4 a5 = (glMultiTexCoord4f_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5

glMultiTexCoord4f_impl :: GL10 -> Int -> Float -> Float -> Float -> Float -> IO (())
glMultiTexCoord4f_impl this target s t r q = javaAbstractMethod "glMultiTexCoord4f"


glNormal3f :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glNormal3f object_ a1 a2 a3 = jmethod object_ "glNormal3f" (\() -> (glNormal3f_impl (javaCast object_ :: GL10))) () a1 a2 a3

glNormal3f_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glNormal3f_super object_ a1 a2 a3 = (glNormal3f_impl (javaCast object_ :: GL10)) a1 a2 a3

glNormal3f_impl :: GL10 -> Float -> Float -> Float -> IO (())
glNormal3f_impl this nx ny nz = javaAbstractMethod "glNormal3f"


glNormalPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> IO (())
glNormalPointer object_ a1 a2 a3 = jmethod object_ "glNormalPointer" (\() -> (glNormalPointer_impl (javaCast object_ :: GL10))) () a1 a2 a3

glNormalPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Buffer.Buffer -> IO (())
glNormalPointer_super object_ a1 a2 a3 = (glNormalPointer_impl (javaCast object_ :: GL10)) a1 a2 a3

glNormalPointer_impl :: GL10 -> Int -> Int -> Buffer.Buffer -> IO (())
glNormalPointer_impl this type_ stride pointer = javaAbstractMethod "glNormalPointer"


glOrthof :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glOrthof object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "glOrthof" (\() -> (glOrthof_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6

glOrthof_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glOrthof_super object_ a1 a2 a3 a4 a5 a6 = (glOrthof_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6

glOrthof_impl :: GL10 -> Float -> Float -> Float -> Float -> Float -> Float -> IO (())
glOrthof_impl this left right bottom top zNear zFar = javaAbstractMethod "glOrthof"


glPixelStorei :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glPixelStorei object_ a1 a2 = jmethod object_ "glPixelStorei" (\() -> (glPixelStorei_impl (javaCast object_ :: GL10))) () a1 a2

glPixelStorei_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glPixelStorei_super object_ a1 a2 = (glPixelStorei_impl (javaCast object_ :: GL10)) a1 a2

glPixelStorei_impl :: GL10 -> Int -> Int -> IO (())
glPixelStorei_impl this pname param = javaAbstractMethod "glPixelStorei"


glPointSize :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glPointSize object_ a1 = jmethod object_ "glPointSize" (\() -> (glPointSize_impl (javaCast object_ :: GL10))) () a1

glPointSize_super :: (JavaObjectClass this_) => this_ -> Float -> IO (())
glPointSize_super object_ a1 = (glPointSize_impl (javaCast object_ :: GL10)) a1

glPointSize_impl :: GL10 -> Float -> IO (())
glPointSize_impl this size = javaAbstractMethod "glPointSize"


glPolygonOffset :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
glPolygonOffset object_ a1 a2 = jmethod object_ "glPolygonOffset" (\() -> (glPolygonOffset_impl (javaCast object_ :: GL10))) () a1 a2

glPolygonOffset_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> IO (())
glPolygonOffset_super object_ a1 a2 = (glPolygonOffset_impl (javaCast object_ :: GL10)) a1 a2

glPolygonOffset_impl :: GL10 -> Float -> Float -> IO (())
glPolygonOffset_impl this factor units = javaAbstractMethod "glPolygonOffset"


glPopMatrix :: (JavaObjectClass this_) => this_ -> IO (())
glPopMatrix object_ = jmethod object_ "glPopMatrix" (\() -> (glPopMatrix_impl (javaCast object_ :: GL10))) ()

glPopMatrix_super :: (JavaObjectClass this_) => this_ -> IO (())
glPopMatrix_super object_ = (glPopMatrix_impl (javaCast object_ :: GL10))

glPopMatrix_impl :: GL10 -> IO (())
glPopMatrix_impl this = javaAbstractMethod "glPopMatrix"


glPushMatrix :: (JavaObjectClass this_) => this_ -> IO (())
glPushMatrix object_ = jmethod object_ "glPushMatrix" (\() -> (glPushMatrix_impl (javaCast object_ :: GL10))) ()

glPushMatrix_super :: (JavaObjectClass this_) => this_ -> IO (())
glPushMatrix_super object_ = (glPushMatrix_impl (javaCast object_ :: GL10))

glPushMatrix_impl :: GL10 -> IO (())
glPushMatrix_impl this = javaAbstractMethod "glPushMatrix"


glReadPixels :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glReadPixels object_ a1 a2 a3 a4 a5 a6 a7 = jmethod object_ "glReadPixels" (\() -> (glReadPixels_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7

glReadPixels_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glReadPixels_super object_ a1 a2 a3 a4 a5 a6 a7 = (glReadPixels_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7

glReadPixels_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glReadPixels_impl this x y width height format type_ pixels = javaAbstractMethod "glReadPixels"


glRotatef :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glRotatef object_ a1 a2 a3 a4 = jmethod object_ "glRotatef" (\() -> (glRotatef_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glRotatef_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> Float -> IO (())
glRotatef_super object_ a1 a2 a3 a4 = (glRotatef_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glRotatef_impl :: GL10 -> Float -> Float -> Float -> Float -> IO (())
glRotatef_impl this angle x y z = javaAbstractMethod "glRotatef"


glRotatex :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glRotatex object_ a1 a2 a3 a4 = jmethod object_ "glRotatex" (\() -> (glRotatex_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glRotatex_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glRotatex_super object_ a1 a2 a3 a4 = (glRotatex_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glRotatex_impl :: GL10 -> Int -> Int -> Int -> Int -> IO (())
glRotatex_impl this angle x y z = javaAbstractMethod "glRotatex"


glSampleCoverage :: (JavaObjectClass this_) => this_ -> Float -> Bool -> IO (())
glSampleCoverage object_ a1 a2 = jmethod object_ "glSampleCoverage" (\() -> (glSampleCoverage_impl (javaCast object_ :: GL10))) () a1 a2

glSampleCoverage_super :: (JavaObjectClass this_) => this_ -> Float -> Bool -> IO (())
glSampleCoverage_super object_ a1 a2 = (glSampleCoverage_impl (javaCast object_ :: GL10)) a1 a2

glSampleCoverage_impl :: GL10 -> Float -> Bool -> IO (())
glSampleCoverage_impl this value invert = javaAbstractMethod "glSampleCoverage"


glScalef :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glScalef object_ a1 a2 a3 = jmethod object_ "glScalef" (\() -> (glScalef_impl (javaCast object_ :: GL10))) () a1 a2 a3

glScalef_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glScalef_super object_ a1 a2 a3 = (glScalef_impl (javaCast object_ :: GL10)) a1 a2 a3

glScalef_impl :: GL10 -> Float -> Float -> Float -> IO (())
glScalef_impl this x y z = javaAbstractMethod "glScalef"


glScalex :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glScalex object_ a1 a2 a3 = jmethod object_ "glScalex" (\() -> (glScalex_impl (javaCast object_ :: GL10))) () a1 a2 a3

glScalex_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glScalex_super object_ a1 a2 a3 = (glScalex_impl (javaCast object_ :: GL10)) a1 a2 a3

glScalex_impl :: GL10 -> Int -> Int -> Int -> IO (())
glScalex_impl this x y z = javaAbstractMethod "glScalex"


glScissor :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glScissor object_ a1 a2 a3 a4 = jmethod object_ "glScissor" (\() -> (glScissor_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glScissor_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glScissor_super object_ a1 a2 a3 a4 = (glScissor_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glScissor_impl :: GL10 -> Int -> Int -> Int -> Int -> IO (())
glScissor_impl this x y width height = javaAbstractMethod "glScissor"


glShadeModel :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glShadeModel object_ a1 = jmethod object_ "glShadeModel" (\() -> (glShadeModel_impl (javaCast object_ :: GL10))) () a1

glShadeModel_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glShadeModel_super object_ a1 = (glShadeModel_impl (javaCast object_ :: GL10)) a1

glShadeModel_impl :: GL10 -> Int -> IO (())
glShadeModel_impl this mode = javaAbstractMethod "glShadeModel"


glStencilFunc :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glStencilFunc object_ a1 a2 a3 = jmethod object_ "glStencilFunc" (\() -> (glStencilFunc_impl (javaCast object_ :: GL10))) () a1 a2 a3

glStencilFunc_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glStencilFunc_super object_ a1 a2 a3 = (glStencilFunc_impl (javaCast object_ :: GL10)) a1 a2 a3

glStencilFunc_impl :: GL10 -> Int -> Int -> Int -> IO (())
glStencilFunc_impl this func ref mask = javaAbstractMethod "glStencilFunc"


glStencilMask :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glStencilMask object_ a1 = jmethod object_ "glStencilMask" (\() -> (glStencilMask_impl (javaCast object_ :: GL10))) () a1

glStencilMask_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glStencilMask_super object_ a1 = (glStencilMask_impl (javaCast object_ :: GL10)) a1

glStencilMask_impl :: GL10 -> Int -> IO (())
glStencilMask_impl this mask = javaAbstractMethod "glStencilMask"


glStencilOp :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glStencilOp object_ a1 a2 a3 = jmethod object_ "glStencilOp" (\() -> (glStencilOp_impl (javaCast object_ :: GL10))) () a1 a2 a3

glStencilOp_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glStencilOp_super object_ a1 a2 a3 = (glStencilOp_impl (javaCast object_ :: GL10)) a1 a2 a3

glStencilOp_impl :: GL10 -> Int -> Int -> Int -> IO (())
glStencilOp_impl this fail zfail zpass = javaAbstractMethod "glStencilOp"


glTexCoordPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexCoordPointer object_ a1 a2 a3 a4 = jmethod object_ "glTexCoordPointer" (\() -> (glTexCoordPointer_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glTexCoordPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexCoordPointer_super object_ a1 a2 a3 a4 = (glTexCoordPointer_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glTexCoordPointer_impl :: GL10 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexCoordPointer_impl this size type_ stride pointer = javaAbstractMethod "glTexCoordPointer"


glTexEnvf :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glTexEnvf object_ a1 a2 a3 = jmethod object_ "glTexEnvf" (\() -> (glTexEnvf_impl (javaCast object_ :: GL10))) () a1 a2 a3

glTexEnvf_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glTexEnvf_super object_ a1 a2 a3 = (glTexEnvf_impl (javaCast object_ :: GL10)) a1 a2 a3

glTexEnvf_impl :: GL10 -> Int -> Int -> Float -> IO (())
glTexEnvf_impl this target pname param = javaAbstractMethod "glTexEnvf"


glTexEnvfv_j4 :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexEnvfv_j4 object_ a1 a2 a3 a4 = jmethod object_ "glTexEnvfv" (\() -> (glTexEnvfv_j4_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glTexEnvfv_j4_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexEnvfv_j4_super object_ a1 a2 a3 a4 = (glTexEnvfv_j4_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glTexEnvfv_j4_impl :: GL10 -> Int -> Int -> JavaArray (Float) -> Int -> IO (())
glTexEnvfv_j4_impl this target pname params offset = javaAbstractMethod "glTexEnvfv"


glTexEnvfv_j3 :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexEnvfv_j3 object_ a1 a2 a3 = jmethod object_ "glTexEnvfv_3" (\() -> (glTexEnvfv_j3_impl (javaCast object_ :: GL10))) () a1 a2 a3

glTexEnvfv_j3_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexEnvfv_j3_super object_ a1 a2 a3 = (glTexEnvfv_j3_impl (javaCast object_ :: GL10)) a1 a2 a3

glTexEnvfv_j3_impl :: GL10 -> Int -> Int -> FloatBuffer.FloatBuffer -> IO (())
glTexEnvfv_j3_impl this target pname params = javaAbstractMethod "glTexEnvfv"

-- The Java overloads of glTexEnvfv by their parameter count
class JArity_GL10_glTexEnvfv f_ where
    glTexEnvfv :: f_
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (JavaArray (Float)), a4 ~ (Int), r_ ~ (())) => JArity_GL10_glTexEnvfv (this_ -> a1 -> a2 -> a3 -> a4 -> IO r_) where
    glTexEnvfv = glTexEnvfv_j4
instance (JavaObjectClass this_, a1 ~ (Int), a2 ~ (Int), a3 ~ (FloatBuffer.FloatBuffer), r_ ~ (())) => JArity_GL10_glTexEnvfv (this_ -> a1 -> a2 -> a3 -> IO r_) where
    glTexEnvfv = glTexEnvfv_j3


glTexImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "glTexImage2D" (\() -> (glTexImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

glTexImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (glTexImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8 a9

glTexImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexImage2D_impl this target level internalformat width height border format type_ pixels = javaAbstractMethod "glTexImage2D"


glTexParameterf :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glTexParameterf object_ a1 a2 a3 = jmethod object_ "glTexParameterf" (\() -> (glTexParameterf_impl (javaCast object_ :: GL10))) () a1 a2 a3

glTexParameterf_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Float -> IO (())
glTexParameterf_super object_ a1 a2 a3 = (glTexParameterf_impl (javaCast object_ :: GL10)) a1 a2 a3

glTexParameterf_impl :: GL10 -> Int -> Int -> Float -> IO (())
glTexParameterf_impl this target pname param = javaAbstractMethod "glTexParameterf"


glTexParameteri :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri object_ a1 a2 a3 = jmethod object_ "glTexParameteri" (\() -> (glTexParameteri_impl (javaCast object_ :: GL10))) () a1 a2 a3

glTexParameteri_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
glTexParameteri_super object_ a1 a2 a3 = (glTexParameteri_impl (javaCast object_ :: GL10)) a1 a2 a3

glTexParameteri_impl :: GL10 -> Int -> Int -> Int -> IO (())
glTexParameteri_impl this target pname param = javaAbstractMethod "glTexParameteri"


glTexSubImage2D :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexSubImage2D object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = jmethod object_ "glTexSubImage2D" (\() -> (glTexSubImage2D_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4 a5 a6 a7 a8 a9

glTexSubImage2D_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexSubImage2D_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 = (glTexSubImage2D_impl (javaCast object_ :: GL10)) a1 a2 a3 a4 a5 a6 a7 a8 a9

glTexSubImage2D_impl :: GL10 -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glTexSubImage2D_impl this target level xoffset yoffset width height format type_ pixels = javaAbstractMethod "glTexSubImage2D"


glTranslatef :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glTranslatef object_ a1 a2 a3 = jmethod object_ "glTranslatef" (\() -> (glTranslatef_impl (javaCast object_ :: GL10))) () a1 a2 a3

glTranslatef_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glTranslatef_super object_ a1 a2 a3 = (glTranslatef_impl (javaCast object_ :: GL10)) a1 a2 a3

glTranslatef_impl :: GL10 -> Float -> Float -> Float -> IO (())
glTranslatef_impl this x y z = javaAbstractMethod "glTranslatef"


glVertexPointer :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glVertexPointer object_ a1 a2 a3 a4 = jmethod object_ "glVertexPointer" (\() -> (glVertexPointer_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glVertexPointer_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glVertexPointer_super object_ a1 a2 a3 a4 = (glVertexPointer_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glVertexPointer_impl :: GL10 -> Int -> Int -> Int -> Buffer.Buffer -> IO (())
glVertexPointer_impl this size type_ stride pointer = javaAbstractMethod "glVertexPointer"


glViewport :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glViewport object_ a1 a2 a3 a4 = jmethod object_ "glViewport" (\() -> (glViewport_impl (javaCast object_ :: GL10))) () a1 a2 a3 a4

glViewport_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> Int -> IO (())
glViewport_super object_ a1 a2 a3 a4 = (glViewport_impl (javaCast object_ :: GL10)) a1 a2 a3 a4

glViewport_impl :: GL10 -> Int -> Int -> Int -> Int -> IO (())
glViewport_impl this x y width height = javaAbstractMethod "glViewport"


glBegin :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glBegin object_ a1 = jmethod object_ "glBegin" (\() -> (glBegin_impl (javaCast object_ :: GL10))) () a1

glBegin_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
glBegin_super object_ a1 = (glBegin_impl (javaCast object_ :: GL10)) a1

glBegin_impl :: GL10 -> Int -> IO (())
glBegin_impl this i = javaAbstractMethod "glBegin"


glEnd :: (JavaObjectClass this_) => this_ -> IO (())
glEnd object_ = jmethod object_ "glEnd" (\() -> (glEnd_impl (javaCast object_ :: GL10))) ()

glEnd_super :: (JavaObjectClass this_) => this_ -> IO (())
glEnd_super object_ = (glEnd_impl (javaCast object_ :: GL10))

glEnd_impl :: GL10 -> IO (())
glEnd_impl this = javaAbstractMethod "glEnd"


glVertex3f :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glVertex3f object_ a1 a2 a3 = jmethod object_ "glVertex3f" (\() -> (glVertex3f_impl (javaCast object_ :: GL10))) () a1 a2 a3

glVertex3f_super :: (JavaObjectClass this_) => this_ -> Float -> Float -> Float -> IO (())
glVertex3f_super object_ a1 a2 a3 = (glVertex3f_impl (javaCast object_ :: GL10)) a1 a2 a3

glVertex3f_impl :: GL10 -> Float -> Float -> Float -> IO (())
glVertex3f_impl this f f2 f3 = javaAbstractMethod "glVertex3f"


glPolygonMode :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glPolygonMode object_ a1 a2 = jmethod object_ "glPolygonMode" (\() -> (glPolygonMode_impl (javaCast object_ :: GL10))) () a1 a2

glPolygonMode_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
glPolygonMode_super object_ a1 a2 = (glPolygonMode_impl (javaCast object_ :: GL10)) a1 a2

glPolygonMode_impl :: GL10 -> Int -> Int -> IO (())
glPolygonMode_impl this i i1 = javaAbstractMethod "glPolygonMode"


